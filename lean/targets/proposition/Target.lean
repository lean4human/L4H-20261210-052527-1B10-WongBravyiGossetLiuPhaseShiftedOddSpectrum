import Mathlib.InformationTheory.Hamming
import Mathlib.Data.List.GetD
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected

open Matrix

/-- The two-qubit interaction on p and q, tensored with identity on the other qubits. -/
noncomputable def PhaseShiftedEPR.hpq {n : ℕ} (p q : Fin n) (z : ℂ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ := fun y x =>
  if ∀ k, k ≠ p → k ≠ q → y k = x k then
    (if x p = 0 ∧ x q = 0 ∧ y p = 0 ∧ y q = 0 then 1 else 0) +
    (if x p = 0 ∧ x q = 0 ∧ y p = 1 ∧ y q = 1 then z else 0) +
    (if x p = 1 ∧ x q = 1 ∧ y p = 0 ∧ y q = 0 then (starRingEnd ℂ) z else 0) +
    (if x p = 1 ∧ x q = 1 ∧ y p = 1 ∧ y q = 1 then ((Complex.normSq z : ℝ) : ℂ) else 0)
  else 0

/-- Equation (77), summing each undirected edge once and using real representatives of the angles. -/
noncomputable def PhaseShiftedEPR.H {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (s : ℝ) (θ : Fin n → Fin n → ℝ) : Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  -∑ p : Fin n, ∑ q : Fin n,
    if p < q ∧ G.Adj p q then
      PhaseShiftedEPR.hpq p q ((s : ℂ) * Complex.exp (((θ p q : ℝ) : ℂ) * Complex.I))
    else 0

/-- Hermitian eigenvalues in increasing order with multiplicity. The other branch is empty. -/
noncomputable def PhaseShiftedEPR.eigAsc {ι : Type} [Fintype ι] [DecidableEq ι]
    (M : Matrix ι ι ℂ) : List ℝ :=
  if h : M.IsHermitian then (Finset.univ.val.map h.eigenvalues).sort (· ≤ ·) else []

/-- The parity equality from Conjecture 2 for every choice of edge phases in equation (77). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∀ G : SimpleGraph (Fin n), ∀ _ : DecidableRel G.Adj, G.Connected →
    ∀ s : ℝ, 0 ≤ s → s < 1 → ∀ θ : Fin n → Fin n → ℝ,
      (PhaseShiftedEPR.eigAsc (PhaseShiftedEPR.H G s θ)).getD 1 0 =
        (PhaseShiftedEPR.eigAsc ((PhaseShiftedEPR.H G s θ).submatrix
          (Subtype.val : {x : (Fin n → Fin 2) // Odd ((Finset.univ.filter fun k => x k = 1).card)} →
            (Fin n → Fin 2)) Subtype.val)).getD 0 0
