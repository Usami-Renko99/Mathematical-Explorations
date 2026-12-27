import Std

namespace LinearGroups

/-- Incidence formulation of the intersecting-lines argument in Proposition 2.
P, L and T are projective points, lines and planes. -/
theorem concurrent_or_coplanar {P L T : Type}
    (onLine : P → L → Prop) (inside : L → T → Prop) (F : L → Prop)
    (meet : ∀ a b, F a → F b → ∃ p, onLine p a ∧ onLine p b)
    (spanPlane : ∀ a b, a ≠ b → ∀ p, onLine p a → onLine p b →
      ∃ t, inside a t ∧ inside b t ∧
        (∀ l, F l → ¬ onLine p l → inside l t) ∧
        (∀ l, onLine p l → ¬ inside l t →
          ∀ c, inside c t → ∀ x, onLine x l → onLine x c → x = p))
    (nonempty : ∃ a, F a) :
    (∃ p, ∀ l, F l → onLine p l) ∨ (∃ t, ∀ l, F l → inside l t) := by
  classical
  obtain ⟨a, ha⟩ := nonempty
  by_cases h : ∃ b, F b ∧ a ≠ b
  · obtain ⟨b, hb, hab⟩ := h
    obtain ⟨p, pa, pb⟩ := meet a b ha hb
    obtain ⟨t, _, _, miss, outside⟩ := spanPlane a b hab p pa pb
    by_cases hc : ∃ c, F c ∧ ¬ onLine p c
    · obtain ⟨c, fc, pc⟩ := hc
      refine Or.inr ⟨t, ?_⟩
      intro l fl
      by_cases pl : onLine p l
      · apply Classical.byContradiction
        intro out
        obtain ⟨x, xl, xc⟩ := meet l c fl fc
        have eq := outside l pl out c (miss c fc pc) x xl xc
        exact pc (eq ▸ xc)
      · exact miss l fl pl
    · exact Or.inl ⟨p, fun l fl => Classical.byContradiction
        (fun hl => hc ⟨l, fl, hl⟩)⟩
  · obtain ⟨p, pa, _⟩ := meet a a ha ha
    refine Or.inl ⟨p, ?_⟩
    intro l fl
    have eq : a = l := Classical.byContradiction (fun ne => h ⟨l, fl, ne⟩)
    exact eq ▸ pa

end LinearGroups
