import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

noncomputable section
open Finset
namespace CubeRigidity


namespace Motion

/-- Turn the covariance estimate into a charge on the Jensen gain. -/
theorem noise (c n W d X : ℝ) (hc : 0 < c) (hw : 0 ≤ W) (hn : 1 ≤ n) (hd : 0 ≤ d)
    (bound : X^2 ≤ c^2*d*W) :
    X ≤ c*n*W + c*d/4 := by
  have hh : 0 ≤ c*(n-1)*W :=
    mul_nonneg (mul_nonneg hc.le (sub_nonneg.mpr hn)) hw
  have h : X ≤ c*W + c*d/4 := by
    by_contra! h
    have h1 := mul_self_lt_mul_self (show 0 ≤ c*W+c*d/4 by positivity) h
    linarith only [sq_nonneg (c*(W-d/4)),h1,bound]
  linarith only [hh,h]

/-- Drift of the weighted slack, from an entropy increment, a curvature gain
and a covariance bound. -/
theorem drift (u T K V' M L d c n W J X : ℝ)
    (hu : 1/2 ≤ u) (hd : 0 ≤ d) (hc : 0 < c)
    (base : V' = M - u*K + u*J + X)
    (curv : M ≤ u*L - c*n*W)
    (drop : L ≤ T - 4*c*d)
    (info : u*J ≤ c*d/2)
    (cost : X ≤ c*n*W + c*d/4) :
    V' ≤ u*(T-K) - c*d := by
  have h1 := mul_le_mul_of_nonneg_left drop (show 0 ≤ u by linarith)
  have h2 := mul_le_mul_of_nonneg_right hu (mul_nonneg hc.le hd)
  linarith only [base,curv,h1,h2,info,cost,mul_nonneg hc.le hd]

/-- Change in a fixed marginal when an independent position index is exposed.
a is the joint probability. -/
theorem marginalChange (p q a : ℝ) :
    |a-p*q| + |(q-a)-(1-p)*q| = 2*|a-p*q| := by
  rw [show (q-a)-(1-p)*q = -(a-p*q) by ring,abs_neg]
  ring

/-- Finite telescoping bounds, with the stopped state held fixed. -/
theorem accumulate (v d : ℕ → ℝ) (c : ℝ) (k : ℕ)
    (step : ∀ i < k, v (i+1) ≤ v i - c*d i) :
    v k + c*(∑ i ∈ range k, d i) ≤ v 0 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [sum_range_succ]
    linarith only [ih (fun i hi => step i (Nat.lt_succ_of_lt hi)),
      step k (Nat.lt_succ_self k)]

/-- A rare branch can be removed with summable mass. -/
theorem peel (a D E L : ℝ) (ha : 0 ≤ a) (ha' : a < 1)
    (hd : D ≤ 1) (hl : 2 ≤ L)
    (h : (1-a)*E+a*L ≤ D) :
    E ≤ D-a := by
  apply le_of_mul_le_mul_left _ (sub_pos.mpr ha')
  linarith only [h,mul_le_mul_of_nonneg_left hd ha,
    mul_le_mul_of_nonneg_left hl ha,sq_nonneg a]

#print axioms noise
#print axioms drift
#print axioms marginalChange
#print axioms accumulate
#print axioms peel
end Motion
end CubeRigidity
