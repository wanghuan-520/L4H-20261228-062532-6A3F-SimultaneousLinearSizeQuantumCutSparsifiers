import Mathlib

open scoped BigOperators

namespace VertexFactor

/-- An anchor and two disjoint blocks, each of cardinality `p`. -/
abbrev Vertex (p : ℕ) := Unit ⊕ (Fin p ⊕ Fin p)

def anchor (p : ℕ) : Vertex p := .inl ()

def coefficient {p : ℕ} : Vertex p → ℝ
  | .inl _ => 0
  | .inr (.inl _) => 1
  | .inr (.inr _) => -1

noncomputable def crossDistance (p : ℕ) : ℝ := 1 - 1 / (p : ℝ)

noncomputable def withinBlock {p : ℕ} (i j : Fin p) : ℝ :=
  if j = i then 0 else 2

/-- Normalized distances supplied by the two skew-symmetric blocks and the anchor. -/
noncomputable def distance {p : ℕ} : Vertex p → Vertex p → ℝ
  | .inl _, .inl _ => 0
  | .inr (.inl i), .inr (.inl j) => withinBlock i j
  | .inr (.inr i), .inr (.inr j) => withinBlock i j
  | _, _ => crossDistance p

noncomputable def orderedEnergy {p : ℕ} (d : Vertex p → Vertex p → ℝ) : ℝ :=
  ∑ i : Vertex p, ∑ j : Vertex p, coefficient i * coefficient j * d i j

noncomputable def anchoredEnergy {p : ℕ} (d : Vertex p → Vertex p → ℝ) : ℝ :=
  ∑ i : Vertex p, coefficient i ^ 2 * d i (anchor p)

theorem coefficient_sum (p : ℕ) : ∑ i : Vertex p, coefficient i = 0 := by
  simp [Fintype.sum_sum_type, coefficient]

private theorem withinBlock_sum {p : ℕ} (i : Fin p) :
    ∑ j : Fin p, withinBlock i j = 2 * (p : ℝ) - 2 := by
  have h : ∀ j, withinBlock i j = 2 - if j = i then (2 : ℝ) else 0 := by
    intro j
    by_cases hj : j = i <;> simp [withinBlock, hj]
  simp [h, Finset.sum_sub_distrib, mul_comm]

theorem orderedEnergy_formula (p : ℕ) :
    orderedEnergy (distance (p := p)) =
      2 * (p : ℝ) * (2 * (p : ℝ) - 2 - (p : ℝ) * crossDistance p) := by
  unfold orderedEnergy
  simp [Fintype.sum_sum_type, coefficient, distance, withinBlock_sum]
  ring

theorem anchoredEnergy_formula (p : ℕ) :
    anchoredEnergy (distance (p := p)) = 2 * (p : ℝ) * crossDistance p := by
  simp [anchoredEnergy, Fintype.sum_sum_type, coefficient, anchor, distance]
  ring

theorem orderedEnergy_exact {p : ℕ} (hp : 0 < p) :
    orderedEnergy (distance (p := p)) = 2 * (p : ℝ) * ((p : ℝ) - 1) := by
  have h : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  rw [orderedEnergy_formula, crossDistance]
  field_simp
  ring

theorem anchoredEnergy_exact {p : ℕ} (hp : 0 < p) :
    anchoredEnergy (distance (p := p)) = 2 * ((p : ℝ) - 1) := by
  have h : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  rw [anchoredEnergy_formula, crossDistance]
  field_simp

theorem attained_factor {p : ℕ} (hp : 2 ≤ p) :
    orderedEnergy (distance (p := p)) = (p : ℝ) * anchoredEnergy (distance (p := p)) := by
  have hp' : 0 < p := by omega
  rw [orderedEnergy_exact hp', anchoredEnergy_exact hp']
  ring

/-- Any proposed factor valid for this normalized distance table is at least `p`. -/
theorem factor_lower_bound {p : ℕ} (hp : 2 ≤ p) (C : ℝ)
    (h : orderedEnergy (distance (p := p)) ≤ C * anchoredEnergy (distance (p := p))) :
    (p : ℝ) ≤ C := by
  have hp' : 0 < p := by omega
  have htwo : (2 : ℝ) ≤ (p : ℝ) := by exact_mod_cast hp
  have hpositive : 0 < anchoredEnergy (distance (p := p)) := by
    rw [anchoredEnergy_exact hp']
    linarith
  rw [attained_factor hp] at h
  exact le_of_mul_le_mul_right h hpositive

/-- A positive multiple of the normalized table has the same sharp ratio.
This is applicable to raw energies once a state realizes the table. -/
theorem factor_lower_bound_of_realization {p : ℕ} (hp : 2 ≤ p) (C s : ℝ) (hs : 0 < s)
    (d : Vertex p → Vertex p → ℝ)
    (hd : ∀ i j, d i j = s * distance i j)
    (h : orderedEnergy d ≤ C * anchoredEnergy d) :
    (p : ℝ) ≤ C := by
  have hordered : orderedEnergy d = s * orderedEnergy (distance (p := p)) := by
    simp only [orderedEnergy, Finset.mul_sum, hd]
    congr 1
    ext i
    congr 1
    ext j
    ring
  have hanchored : anchoredEnergy d = s * anchoredEnergy (distance (p := p)) := by
    simp only [anchoredEnergy, Finset.mul_sum, hd]
    congr 1
    ext i
    ring
  apply factor_lower_bound hp C
  rw [hordered, hanchored, ← mul_assoc, mul_comm C s, mul_assoc] at h
  exact le_of_mul_le_mul_left h hs

end VertexFactor
