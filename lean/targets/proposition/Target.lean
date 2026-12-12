import Mathlib

def wishpool_target_prop : Prop :=
  let phaseSpace := ℝ × ℝ × ℝ × ℝ
  let levelSpace := ℝ × ℝ
  let remainderStep : ℝ → ℝ → (ℝ × ℝ) → ℝ → (ℝ × ℝ) :=
    fun w z r a => (a - z * r.2, r.1 - w * r.2)
  let momentum : (Fin 5 → ℝ) → phaseSpace → levelSpace :=
    fun a p =>
      let w := p.1
      let z := p.2.1
      let pw := p.2.2.1
      let pz := p.2.2.2
      let r := [a 4, a 3, a 2, a 1, a 0].foldl (remainderStep w z) (1, 0)
      ((2 * pw * pz + w * pz ^ 2) / 2 + r.2,
        (-(pw ^ 2) - 2 * w * pw * pz + (z - w ^ 2) * pz ^ 2) / 2 - r.1)
  let complexRegion : Set phaseSpace :=
    {p | p.1 ^ 2 - 4 * p.2.1 < 0}
  let productMap : ℂ × ℂ → ℂ := fun q => q.1 * q.2
  ∀ (a : Fin 5 → ℝ) (p : phaseSpace),
    p ∈ complexRegion →
    ¬ Function.Surjective (fderiv ℝ (momentum a) p) →
    ∃ (V : Set levelSpace) (hpV : momentum a p ∈ V) (ε : ℝ),
      IsOpen V ∧ 0 < ε ∧
      let disk := Metric.ball (0 : ℂ) ε
      let model : Set (ℂ × ℂ) := {q | productMap q ∈ disk}
      ∃ baseChart : Homeomorph ↥V ↥disk,
        (baseChart ⟨momentum a p, hpV⟩ : ℂ) = 0 ∧
        (∀ x : phaseSpace, momentum a x ∈ V →
          (Function.Surjective (fderiv ℝ (momentum a) x) ↔ x ≠ p)) ∧
        ∀ (region : Set phaseSpace), (region = Set.univ ∨ region = complexRegion) →
          ∃ chart : Homeomorph ↥{x : phaseSpace | momentum a x ∈ V ∧ x ∈ region} ↥model,
            (∀ hpRegion : p ∈ region,
              (chart ⟨p, hpV, hpRegion⟩ : ℂ × ℂ) = (0, 0)) ∧
            ∀ x : {x : phaseSpace // momentum a x ∈ V ∧ x ∈ region},
              productMap (chart x : ℂ × ℂ) =
                (baseChart ⟨momentum a x.1, x.2.1⟩ : ℂ)
