import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

noncomputable section
open Finset
namespace CubeRigidity


namespace Faces

/-- Deletion counts one edge for a hole-hole pair, despite its two incidences. -/
theorem localCost (F E H R N m a h Y T L W : ℝ)
    (size : N=m+h-a)
    (decomp : F ≤ (N-2*h)*R + H+E+W)
    (hole : H ≤ h*(Y-L)) (excess : E ≤ a*(Y-L))
    (shape : R = Y-T) :
    (m-a-h)*T+(a+h)*L-W ≤ m*Y-F := by
  rw [size,shape] at decomp
  linarith only [decomp,hole,excess]

/-- Split the errors when the outside part has a parallel layer. -/
theorem parallelCost (R n Q a c t E E₁ E₂ : ℝ)
    (h : R*(a+c)-E ≤ t)
    (split : E ≤ E₁+E₂+2*n*c) (rest : E₂ ≤ Q*c) :
    R*a-E₁ ≤ t+2*n*c+(Q-R)*c := by
  linarith only [h,split,rest]

/-- A gap bound with a small cut implies a small minority. -/
theorem minority (N s t w : ℝ) (hn : 0 < N) (hs : 0 ≤ s)
    (ht : 0 ≤ t) (h : s+t=N) (bound : s*t ≤ w*N) :
    min s t ≤ 2*w := by
  apply le_of_mul_le_mul_right _ hn
  rcases le_total s t with H | H
  · rw [min_eq_left H,← h]
    rw [← h] at bound
    linarith only [bound,mul_le_mul_of_nonneg_left H hs]
  · rw [min_eq_right H,← h]
    rw [← h] at bound
    linarith only [bound,mul_le_mul_of_nonneg_left H ht]

theorem sameSum (R B k b : ℝ) (h : R+B=b+k) :
    R*B-b*k=(b-R)*(b-B) := by
  have hh := congrArg (fun x : ℝ => b*x) h
  linarith only [hh]

theorem balanceStep (R B : ℝ) :
    (R+1)*(B-1)-R*B=B-R-1 := by ring

/-- Compare the lost and gained incidences in a one-word improvement. -/
theorem improve (old new D a h n : ℝ)
    (room : a+h+n < D)
    (swap : old-(a+n)+(D-h) ≤ new) : old < new := by
  linarith

#print axioms localCost
#print axioms parallelCost
#print axioms minority
#print axioms sameSum
#print axioms balanceStep
#print axioms improve
end Faces
end CubeRigidity
