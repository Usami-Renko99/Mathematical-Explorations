import Std
namespace LinearGroups

def primesTo (m : Nat) : List Nat :=
  (List.range (m+1)).filter fun p =>
    p ≥ 2 && (List.range p).all (fun i => i < 2 || p % i != 0)

def valuation (p x : Nat) : Nat :=
  ((List.range (x+1)).filter fun i => x % (p^(i+1)) == 0).length

/-- RHS of Theorem 6. Inputs d = |D| and h = |C| are positive.
Assumes the paper's parameter restrictions. -/
def predictedDegree (n q d h : Nat) : Nat :=
  let N := (q^n-1)/(q-1)
  let costs := (primesTo (q-1)).map fun p =>
    let m := valuation p (q-1)
    let r := valuation p n
    let e := valuation p d
    let c := valuation p h
    if c ≥ min m (r+e) then (0,0)
    else if c < r then (p^(m-c),0)
    else (0,p^(e+r-c))
  N * max 1 (costs.map Prod.fst).sum + (costs.map Prod.snd).sum

set_option maxRecDepth 10000
set_option maxHeartbeats 3000000
theorem examples :
    [predictedDegree 4 17 1 1, predictedDegree 4 17 1 2,
     predictedDegree 4 17 1 4, predictedDegree 4 17 16 4,
     predictedDegree 6 7 6 1] = [83520,41760,5220,5236,98040] := by decide
end LinearGroups
