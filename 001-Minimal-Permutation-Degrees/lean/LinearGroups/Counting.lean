import Std
namespace LinearGroups

/-- Lemma 5: Q = q^t, u = size of the trace annihilator, o = orbit size.
The strict index bound excludes coverage of all independent pairs. -/
theorem no_pair_cover (q Q u o : Nat) (hq : 1 ≤ q) (hu : 2 ≤ u)
    (small : q*u < Q) (idx : o*u < q*Q) :
    o*((u-1)*(u-1)) < (Q-1)*(Q-q) := by
  have a : q*(u-1) ≤ Q-q-1 := by
    rw [Nat.mul_sub, Nat.mul_one]
    have := Nat.le_mul_of_pos_right q (by omega : 0 < u)
    omega
  have b : Q*(Q-q-1) ≤ (Q-1)*(Q-q) := by
    rw [Nat.mul_sub Q (Q-q) 1, Nat.sub_mul Q 1, Nat.mul_one, Nat.one_mul]
    omega
  calc
    _ ≤ o*(u*(u-1)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (by omega))
    _ = o*u*(u-1) := (Nat.mul_assoc ..).symm
    _ < q*Q*(u-1) := Nat.mul_lt_mul_of_pos_right idx (by omega)
    _ = Q*(q*(u-1)) := by rw [Nat.mul_comm q Q, Nat.mul_assoc]
    _ ≤ Q*(Q-q-1) := Nat.mul_le_mul_left Q a
    _ ≤ _ := b

/-- Lower bound for one geometric orbit in Theorem 6.
U is the product assigned from I, w the sum assigned from J. -/
theorem geometric_cost (N s U w : Nat)
    (base : U ≤ s) (budget : w < N) (extra : w > 0 → U < s) :
    N*U+w ≤ N*s ∧ (N*U+w = N*s → w = 0) := by
  by_cases h : w = 0
  · subst w
    exact ⟨by simpa using Nat.mul_le_mul_left N base, fun _ => rfl⟩
  have hs := Nat.mul_le_mul_left N (show U+1 ≤ s from extra (by omega))
  rw [Nat.mul_add, Nat.mul_one] at hs
  omega

def product : List Nat → Nat
  | [] => 1
  | x :: xs => x * product xs

/-- The assigned prime powers are at least two. -/
theorem sum_le_product (xs : List Nat) (h : ∀ x ∈ xs, 2 ≤ x) :
    xs.sum ≤ product xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 2 ≤ y := fun y hy => h y (by simp [hy])
    specialize ih ht
    cases xs with
    | nil => simp [product]
    | cons y ys =>
      have hy := ht y (by simp)
      simp only [List.sum_cons, product] at *
      have e := Nat.mul_le_mul (show 1 ≤ x-1 by omega)
        (show 1 ≤ y*product ys-1 by omega)
      rw [Nat.sub_mul, Nat.mul_sub, Nat.mul_one, Nat.one_mul] at e
      omega
end LinearGroups
