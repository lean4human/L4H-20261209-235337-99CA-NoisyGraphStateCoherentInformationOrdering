import Mathlib

open scoped BigOperators Matrix ComplexOrder CStarAlgebra

/-- Computational-basis labels of `n` qubits. -/
abbrev noisyGraphBasis (n : ℕ) := Fin n → Bool

/-- The diagonal entry `(-1)^{x_a x_b}` of `CZ` on the edge `e = {a, b}` at the basis state `x`. -/
def noisyGraphCzEdgePhase {n : ℕ} (e : Sym2 (Fin n)) (x : noisyGraphBasis n) : ℂ :=
  Sym2.lift ⟨fun a b => (-1) ^ ((x a).toNat * (x b).toNat), fun a b => by
    dsimp only; rw [Nat.mul_comm]⟩ e

/-- The product state `|+⟩^{⊗n}` in the computational basis. -/
noncomputable def noisyGraphPlusState (n : ℕ) : noisyGraphBasis n → ℂ := fun _ => (((Real.sqrt 2)⁻¹ ^ n : ℝ) : ℂ)

noncomputable def noisyGraphTraceLeft {A B : Type*} [Fintype A]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun b d => ∑ a, joint (a, b) (a, d)

noncomputable def noisyGraphTraceRight {A B : Type*} [Fintype B]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun a c => ∑ b, joint (a, b) (c, b)

/-- Independent dephasing of the state `|+⟩`, with survival probability `P`. -/
noncomputable def noisyGraphQubit (P : ℝ) : Matrix Bool Bool ℂ :=
  let plus : Bool → ℂ := fun b =>
    noisyGraphPlusState 1 (fun _ => b)
  let minus : Bool → ℂ := fun b => (if b then -1 else 1) * plus b
  (P : ℂ) • Matrix.vecMulVec plus (star plus) +
    ((1 - P : ℝ) : ℂ) • Matrix.vecMulVec minus (star minus)

/-- The product of the diagonal controlled-Z entries over every graph edge. -/
noncomputable def noisyGraphCzPhase {nA nB : ℕ} (G : SimpleGraph (Fin nA ⊕ Fin nB))
    [DecidableRel G.Adj] (x : Fin nA ⊕ Fin nB → Bool) : ℂ :=
  ∏ e ∈ G.edgeFinset,
    noisyGraphCzEdgePhase
      (e.map finSumFinEquiv) (x ∘ finSumFinEquiv.symm)

/-- The uniformly dephased graph state, in the product computational basis. -/
noncomputable def noisyGraphState {nA nB : ℕ} (G : SimpleGraph (Fin nA ⊕ Fin nB))
    [DecidableRel G.Adj] (P : ℝ) :
    Matrix ((Fin nA → Bool) × (Fin nB → Bool))
      ((Fin nA → Bool) × (Fin nB → Bool)) ℂ :=
  fun x y => noisyGraphCzPhase G (Sum.elim x.1 x.2) *
    (∏ v, noisyGraphQubit P (Sum.elim x.1 x.2 v) (Sum.elim y.1 y.2 v)) *
    star (noisyGraphCzPhase G (Sum.elim y.1 y.2))

/-- Base-two von Neumann entropy, using the continuous functional calculus logarithm. -/
noncomputable def noisyGraphEntropy {ι : Type*} [Fintype ι] [DecidableEq ι]
    (rho : Matrix ι ι ℂ) : ℝ :=
  -(Matrix.trace (CStarMatrix.ofMatrix rho * CFC.log (CStarMatrix.ofMatrix rho))).re /
    Real.log 2

noncomputable def noisyGraphCoherentInfoA {nA nB : ℕ} (G : SimpleGraph (Fin nA ⊕ Fin nB))
    [DecidableRel G.Adj] (P : ℝ) : ℝ :=
  noisyGraphEntropy (noisyGraphTraceRight (noisyGraphState G P)) - noisyGraphEntropy (noisyGraphState G P)

noncomputable def noisyGraphCoherentInfoB {nA nB : ℕ} (G : SimpleGraph (Fin nA ⊕ Fin nB))
    [DecidableRel G.Adj] (P : ℝ) : ℝ :=
  noisyGraphEntropy (noisyGraphTraceLeft (noisyGraphState G P)) - noisyGraphEntropy (noisyGraphState G P)

/-- The subsystem-size conjecture for every graph and uniform dephasing probability. -/
def wishpool_target_prop : Prop :=
  ∀ (nA nB : ℕ), nB < nA →
    ∀ (G : SimpleGraph (Fin nA ⊕ Fin nB)) [DecidableRel G.Adj] (P : ℝ),
      P ∈ Set.Icc 0 1 → noisyGraphCoherentInfoB G P ≤ noisyGraphCoherentInfoA G P
