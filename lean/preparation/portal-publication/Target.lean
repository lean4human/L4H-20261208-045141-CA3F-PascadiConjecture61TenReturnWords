import Mathlib

open scoped Matrix

/-- The matrix `T^x S` from Pascadi's equations (3.18) and (6.1). -/
def pascadiTenReturnStep {c : ℕ} (x : ZMod c) :
    Matrix.SpecialLinearGroup (Fin 2) (ZMod c) :=
  ⟨!![x, -1; 1, 0], by simp [Matrix.det_fin_two]⟩

/-- Multiply the ten letters in order, using the first unit in positions 1, 3, 5, 7, 9. -/
def pascadiTenReturnWord {c : ℕ} (a₁ a₂ : (ZMod c)ˣ) (h : Fin 10 → ℤ) :
    Matrix.SpecialLinearGroup (Fin 2) (ZMod c) :=
  (List.ofFn fun i : Fin 10 =>
    let a : ZMod c := if i.val % 2 = 0 then a₁ else a₂
    pascadiTenReturnStep (a * (h i : ZMod c))).prod

/-- Count the integer tuples in the closed box that return to the identity modulo
the full center of the special linear group. -/
noncomputable def pascadiTenReturnCount {c : ℕ} (a₁ a₂ : (ZMod c)ˣ)
    (H₁ H₂ : ℝ) : ℕ := by
  classical
  let box := Fintype.piFinset fun i : Fin 10 =>
    let H := if i.val % 2 = 0 then H₁ else H₂
    Finset.Icc (-⌊H⌋ : ℤ) ⌊H⌋
  let project := QuotientGroup.mk' (Subgroup.center (Matrix.SpecialLinearGroup (Fin 2) (ZMod c)))
  exact (box.filter fun h => project (pascadiTenReturnWord a₁ a₂ h) = 1).card

/-- The ten-letter case of Conjecture 6.1, arXiv:2511.08445v2, equations (6.1)–(6.2).
The fixed comparison factor `B` expresses `H₂ ≪ c`. -/
def wishpool_target_prop : Prop :=
  ∀ (B ε : ℝ), 1 ≤ B → 0 < ε →
    ∃ C : ℝ, 0 < C ∧
      ∀ (c : ℕ), 0 < c → ∀ (a₁ a₂ : (ZMod c)ˣ) (H₁ H₂ : ℝ),
        1 ≤ H₁ → H₁ ≤ H₂ → H₂ ≤ B * (c : ℝ) →
        (pascadiTenReturnCount a₁ a₂ H₁ H₂ : ℝ) ≤
          C * (c : ℝ) ^ ε * (H₂ ^ 4 + (H₁ * H₂) ^ 5 / (c : ℝ) ^ 3)
