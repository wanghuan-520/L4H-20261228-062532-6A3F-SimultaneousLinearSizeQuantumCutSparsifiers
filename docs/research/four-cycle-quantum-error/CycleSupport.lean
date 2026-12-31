import Mathlib
import Target

open scoped BigOperators

namespace CycleSupport

abbrev Config := Fin 4 → Fin 2

def pattern (i j : Fin 4) : Config := fun k => if k = i ∨ k = j then 1 else 0

def firstAmplitude (x : Config) : ℤ :=
  if x = pattern 0 1 then 1 else 0

def secondDouble (x : Config) : ℤ :=
  (if x = pattern 1 2 ∨ x = pattern 0 3 then 1 else 0) -
  (if x = pattern 0 2 ∨ x = pattern 1 3 then 1 else 0)

def diff (f : Config → ℤ) (i j : Fin 4) (x : Config) : ℤ :=
  f x - f (x ∘ Equiv.swap i j)

def coeffA (i j : Fin 4) : ℤ := ∑ x, (diff firstAmplitude i j x) ^ 2
def coeffB (i j : Fin 4) : ℤ := ∑ x, diff firstAmplitude i j x * diff secondDouble i j x
def coeffC (i j : Fin 4) : ℤ := ∑ x, (diff secondDouble i j x) ^ 2

noncomputable def signedState (t : ℝ) (x : Config) : ℂ :=
  ((firstAmplitude x : ℝ) + (t / 2) * (secondDouble x : ℝ) : ℝ)

noncomputable def edgeEnergy (t : ℝ) (i j : Fin 4) : ℝ :=
  (∑ x, ‖signedState t x - signedState t (x ∘ Equiv.swap i j)‖ ^ 2) / 2

theorem edgeEnergy_formula (t : ℝ) (i j : Fin 4) :
    edgeEnergy t i j =
      (coeffA i j : ℝ) / 2 + t * (coeffB i j : ℝ) / 2 + t ^ 2 * (coeffC i j : ℝ) / 8 := by
  unfold edgeEnergy coeffA coeffB coeffC signedState
  simp only [← Complex.ofReal_sub, Complex.norm_real]
  push_cast
  have term (x : Config) :
      ((firstAmplitude x : ℝ) + t / 2 * (secondDouble x : ℝ) -
        ((firstAmplitude (x ∘ Equiv.swap i j) : ℝ) +
            t / 2 * (secondDouble (x ∘ Equiv.swap i j) : ℝ))) ^ 2 =
      (diff firstAmplitude i j x : ℝ) ^ 2 +
        t * ((diff firstAmplitude i j x : ℝ) * (diff secondDouble i j x : ℝ)) +
        t ^ 2 / 4 * (diff secondDouble i j x : ℝ) ^ 2 := by
    unfold diff
    push_cast
    ring
  simp only [Real.norm_eq_abs, sq_abs]
  simp only [term, Finset.sum_add_distrib, ← Finset.mul_sum]
  ring

theorem coefficient_table :
    (coeffA 0 1, coeffB 0 1, coeffC 0 1) = (0, 0, 16) ∧
    (coeffA 0 2, coeffB 0 2, coeffC 0 2) = (2, -2, 4) ∧
    (coeffA 0 3, coeffB 0 3, coeffC 0 3) = (2, 2, 4) ∧
    (coeffA 1 2, coeffB 1 2, coeffC 1 2) = (2, 2, 4) ∧
    (coeffA 1 3, coeffB 1 3, coeffC 1 3) = (2, -2, 4) ∧
    (coeffA 2 3, coeffB 2 3, coeffC 2 3) = (0, 0, 16) := by decide

theorem baseEnergy_formula (t : ℝ) (v : Fin 4 → Fin 4 → ℝ) :
    qCutEnergy v (signedState t) =
      2 * t ^ 2 * (v 0 1 + v 2 3) +
      (1 - t + t ^ 2 / 2) * (v 0 2 + v 1 3) +
      (1 + t + t ^ 2 / 2) * (v 0 3 + v 1 2) := by
  have ⟨h01, h02, h03, h12, h13, h23⟩ := coefficient_table
  have e01 := edgeEnergy_formula t 0 1
  have e02 := edgeEnergy_formula t 0 2
  have e03 := edgeEnergy_formula t 0 3
  have e12 := edgeEnergy_formula t 1 2
  have e13 := edgeEnergy_formula t 1 3
  have e23 := edgeEnergy_formula t 2 3
  simp only [Prod.mk.injEq] at h01 h02 h03 h12 h13 h23
  obtain ⟨a01,b01,c01⟩ := h01
  obtain ⟨a02,b02,c02⟩ := h02
  obtain ⟨a03,b03,c03⟩ := h03
  obtain ⟨a12,b12,c12⟩ := h12
  obtain ⟨a13,b13,c13⟩ := h13
  obtain ⟨a23,b23,c23⟩ := h23
  simp only [a01,b01,c01] at e01
  simp only [a02,b02,c02] at e02
  simp only [a03,b03,c03] at e03
  simp only [a12,b12,c12] at e12
  simp only [a13,b13,c13] at e13
  simp only [a23,b23,c23] at e23
  change (∑ i : Fin 4, ∑ j : Fin 4, if i < j then v i j * edgeEnergy t i j else 0) = _
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero]
  norm_num [Fin.succ]
  rw [e01,e02,e03,e12,e13,e23]
  ring

/-- Weight two on the matching and weight delta on the four cross edges. -/
noncomputable def originalWeights (δ : ℝ) (i j : Fin 4) : ℝ :=
  if i = j then 0 else if i.val / 2 = j.val / 2 then 2 else δ

theorem originalEnergy (δ s : ℝ) :
    qCutEnergy (originalWeights δ) (signedState s) = 8 * s ^ 2 + 4 * δ + 2 * δ * s ^ 2 := by
  rw [baseEnergy_formula]
  norm_num [originalWeights]
  ring

/-- A comparison on the cycle faces a square-root size error. -/
theorem cycleRelativeError
    (t ε : ℝ) (ht : 0 < t) (ht1 : t ≤ 1)
    (v : Fin 4 → Fin 4 → ℝ) (hd0 : v 0 2 = 0) (hd1 : v 1 3 = 0)
    (compare : ∀ s : ℝ,
      (1 - ε) * qCutEnergy (originalWeights (t ^ 2)) (signedState s) ≤
        qCutEnergy v (signedState s) ∧
      qCutEnergy v (signedState s) ≤
        (1 + ε) * qCutEnergy (originalWeights (t ^ 2)) (signedState s)) :
    2 * t / 9 ≤ ε := by
  have zero := (compare 0).1
  have positive := (compare t).2
  have negative := (compare (-t)).1
  rw [originalEnergy, baseEnergy_formula, hd0, hd1] at zero positive negative
  let T := v 0 3 + v 1 2
  have hT : (1 - ε) * (4 * t ^ 2) ≤ T := by
    dsimp [T]
    linarith only [zero]
  have difference : 2 * t * T ≤ 2 * ε * (12 * t ^ 2 + 2 * t ^ 4) := by
    dsimp [T]
    nlinarith only [positive, negative]
  have combined := (mul_le_mul_of_nonneg_left hT (show 0 ≤ 2 * t by positivity)).trans difference
  have htSq : 0 < 4 * t ^ 2 := by positivity
  have divided : 2 * t * (1 - ε) ≤ ε * (6 + t ^ 2) := by
    apply le_of_mul_le_mul_left _ htSq
    nlinarith only [combined]
  have final : 2 * t ≤ ε * (6 + t ^ 2 + 2 * t) := by nlinarith only [divided]
  have denomPositive : 0 < 6 + t ^ 2 + 2 * t := by positivity
  have nonnegative : 0 ≤ ε := by
    by_contra! h
    exact (not_le_of_gt (show 0 < 2 * t by positivity))
      (final.trans (mul_nonpos_of_nonpos_of_nonneg h.le denomPositive.le))
  have hden : 6 + t ^ 2 + 2 * t ≤ 9 := by
    nlinarith only [ht1, mul_nonneg (sub_nonneg.mpr ht1) ht.le]
  have hb : 2 * t ≤ ε * 9 := final.trans (mul_le_mul_of_nonneg_left hden nonnegative)
  linarith only [hb]

end CycleSupport
