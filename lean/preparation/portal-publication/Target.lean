import Mathlib

open scoped Kronecker MatrixOrder Matrix.Norms.L2Operator ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ (alpha : ℝ), 2 < alpha → alpha < 3 →
    ∀ (n1 n2 : ℕ) (s1 : Fin 2 → Matrix (Fin n1) (Fin n1) ℂ)
      (s2 : Fin 2 → Matrix (Fin n2) (Fin n2) ℂ),
      (∀ x, (s1 x).PosSemidef ∧ Matrix.trace (s1 x) = 1) →
      (∀ x, (s2 x).PosSemidef ∧ Matrix.trace (s2 x) = 1) →
      let entropy (ι : Type) [Fintype ι] [DecidableEq ι]
          (states : Fin 2 → Matrix ι ι ℂ) : ℝ :=
        let marginal := (1 / 2 : ℂ) • (states 0 + states 1)
        let weight : Matrix ι ι ℂ := marginal ^ ((1 - alpha) / (2 * alpha))
        let block (x : Fin 2) := weight * ((1 / 2 : ℂ) • states x) * weight
        (1 / (1 - alpha)) *
          Real.log (RCLike.re (Matrix.trace ((block 0) ^ alpha + (block 1) ^ alpha)))
      let xorStates (z : Fin 2) : Matrix (Fin n1 × Fin n2) (Fin n1 × Fin n2) ℂ :=
        (1 / 2 : ℂ) • ((s1 z ⊗ₖ s2 0) + (s1 (z + 1) ⊗ₖ s2 1))
      let H1 := entropy (Fin n1) s1
      let H2 := entropy (Fin n2) s2
      let Hout := entropy (Fin n1 × Fin n2) xorStates
      let h (p : ℝ) : ℝ := (1 / (1 - alpha)) * Real.log (p ^ alpha + (1 - p) ^ alpha)
      let hinv := Function.invFunOn h (Set.Icc (0 : ℝ) (1 / 2))
      let bconv (p q : ℝ) : ℝ := p * (1 - q) + (1 - p) * q
      let L := Real.log 2
      (H1 + H2 ≤ L → Hout ≤ h (bconv (hinv H1) (hinv H2))) ∧
      (L ≤ H1 + H2 →
        Hout ≤ H1 + H2 - L + h (bconv (hinv (L - H1)) (hinv (L - H2))))
