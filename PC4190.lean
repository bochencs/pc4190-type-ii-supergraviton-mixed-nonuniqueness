import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Module

/-! A companion to the mixed residue construction.
The analytic estimates on the seed and the scalar harmonic expansion are inputs.
The comparison and the simultaneous Gram realization are proved here. -/

open Matrix
open scoped MatrixOrder ComplexOrder

namespace MixedResidues

/-- The spin displacement is at most four. The Casimir of a physical
rotation type is bounded in terms of its first weight. -/
theorem shiftedCasimir {j x C : ℝ} (hj : 0 ≤ j) (hs : j ≤ x + 4)
    (hc : C ≤ 4 * j^2 + 16 * j) : C ≤ 8 * x^2 + 272 := by
  have hsq : j^2 ≤ (x + 4)^2 := by
    exact pow_le_pow_left₀ hj hs 2
  nlinarith [sq_nonneg (x - 6)]

/-- The same Gaussian comparison works for every level and physical spin.
Here W is the smaller logarithmic scale, V the larger. -/
theorem gaussian {j x C c q W V : ℝ}
    (hj : 0 ≤ j) (hs : j ≤ x + 4) (hc : C ≤ 4 * j^2 + 16 * j)
    (hW : 1 ≤ W) (hq : 1 ≤ q) (hV : q * W ≤ V) (hcut : 4 ≤ c * q) :
    Real.exp (-(c * x^2 / W)) ≤ Real.exp 136 * Real.exp (-(C / (2 * V))) := by
  have hwp : 0 < W := by linarith
  have hqp : 0 < q := by linarith
  have hqw : 1 ≤ q * W := one_le_mul_of_one_le_of_one_le hq hW
  have hvp : 0 < V := by linarith
  have hcmp : C / (2 * V) ≤ (8 * x^2 + 272) / (2 * (q * W)) :=
    (div_le_div_of_nonneg_right (shiftedCasimir hj hs hc) (by positivity)).trans
      (div_le_div_of_nonneg_left (by positivity) (by positivity) (by linarith))
  have hmain : (8 * x^2 + 272) / (2 * (q * W)) ≤ 136 + c * x^2 / W := by
    rw [div_le_iff₀ (by positivity : (0 : ℝ) < 2 * (q * W))]
    rw [add_mul, show c * x^2 / W * (2 * (q * W)) = 2 * (c * q) * x^2 by
      rw [show 2 * (q * W) = W * (2 * q) by ring, ← mul_assoc,
        div_mul_cancel₀ _ hwp.ne']
      ring]
    nlinarith [mul_le_mul_of_nonneg_right hcut (sq_nonneg x)]
  rw [← Real.exp_add, Real.exp_le_exp]
  linarith

variable {ι : Type} [Fintype ι] [DecidableEq ι]

/-- Given a lower bound on the complete mixed matrix and a norm bound on
the signed term, the changed matrix has a single common factor. -/
theorem factorBlock {A D : Matrix ι ι ℂ} {a d e : ℝ}
    (seed : (A - a • (1 : Matrix ι ι ℂ)).PosSemidef)
    (term : (D + d • (1 : Matrix ι ι ℂ)).PosSemidef)
    (he : 0 ≤ e) (h : e * d ≤ a) :
    ∃ B : Matrix ι ι ℂ, B.IsHermitian ∧ A + e • D = Bᴴ * B := by
  have hpos := (seed.add (term.smul he)).add
    ((Matrix.PosSemidef.one : (1 : Matrix ι ι ℂ).PosSemidef).smul (sub_nonneg.mpr h))
  have hsum : A - a • (1 : Matrix ι ι ℂ) + e • (D + d • (1 : Matrix ι ι ℂ)) +
      (a - e * d) • (1 : Matrix ι ι ℂ) = A + e • D := by module
  rw [hsum] at hpos
  have herm := (CFC.sqrt_nonneg (A + e • D)).posSemidef.isHermitian
  refine ⟨CFC.sqrt (A + e • D), herm, ?_⟩
  rw [herm.eq, ← sq, CFC.sq_sqrt _ hpos.nonneg]

/-- A single positive deformation parameter works simultaneously for
an arbitrary family of mixed blocks of different dimensions. -/
theorem uniformRealization {β : Type} {n : β → ℕ}
    (A D : (i : β) → Matrix (Fin (n i)) (Fin (n i)) ℂ)
    (a d : β → ℝ) (M : ℝ) (hM : 0 < M)
    (seed : ∀ i, (A i - a i • (1 : Matrix (Fin (n i)) (Fin (n i)) ℂ)).PosSemidef)
    (term : ∀ i, (D i + d i • (1 : Matrix (Fin (n i)) (Fin (n i)) ℂ)).PosSemidef)
    (bound : ∀ i, d i ≤ M * a i) :
    ∃ e : ℝ, 0 < e ∧ ∀ i, ∃ B : Matrix (Fin (n i)) (Fin (n i)) ℂ,
      B.IsHermitian ∧ A i + e • D i = Bᴴ * B := by
  refine ⟨M⁻¹, inv_pos.mpr hM, fun i =>
    factorBlock (seed i) (term i) (inv_pos.mpr hM).le ?_⟩
  exact (inv_mul_le_iff₀ hM).mpr (bound i)

omit [DecidableEq ι] in
/-- Preservation of the mixed columns of the cubic map. The matrix E
already includes the size of the subtraction. B is the inverse on the
coupled range, extended by zero. The hypotheses use only the contraction
property of C B and the support of E on the coupled range. -/
theorem preserveCubics {κ : Type} [Fintype κ] [DecidableEq κ]
    (C : Matrix κ ι ℂ) (B : Matrix ι κ ℂ) (E : Matrix ι ι ℂ)
    (hE : E.IsHermitian) (dom : (Cᴴ * C - E).PosSemidef)
    (contract : (1 - Bᴴ * (Cᴴ * C) * B).PosSemidef)
    (support : E * (B * C) = E) :
    ∃ S : Matrix κ κ ℂ, S.PosSemidef ∧
      (S * C)ᴴ * (S * C) = Cᴴ * C - E ∧
      ∀ v : ι → ℂ, E *ᵥ v = 0 → (S * C) *ᵥ v = C *ᵥ v := by
  let H := 1 - Bᴴ * E * B
  have h : H.PosSemidef := by
    have bound := contract.add (dom.conjTranspose_mul_mul_same B)
    rw [Matrix.mul_sub, Matrix.sub_mul, sub_add_sub_cancel] at bound
    exact bound
  let S := CFC.sqrt H
  have ps : S.PosSemidef := (CFC.sqrt_nonneg H).posSemidef
  have ss : S * S = H := CFC.sqrt_mul_sqrt_self _ h.nonneg
  have dual : (B * C)ᴴ * E = E := by
    simpa only [Matrix.conjTranspose_mul, hE.eq] using
      congrArg Matrix.conjTranspose support
  refine ⟨S, ps, ?_, ?_⟩
  · calc
      (S * C)ᴴ * (S * C) = Cᴴ * (S * S) * C := by
        rw [Matrix.conjTranspose_mul, ps.isHermitian.eq]
        simp only [Matrix.mul_assoc]
      _ = Cᴴ * C - (B * C)ᴴ * (E * (B * C)) := by
        rw [ss]
        unfold H
        simp only [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one,
          Matrix.conjTranspose_mul, Matrix.mul_assoc]
      _ = Cᴴ * C - E := by rw [support, dual]
  · intro v hv
    have hw : H *ᵥ (C *ᵥ v) = C *ᵥ v := by
      unfold H
      rw [Matrix.sub_mulVec, Matrix.one_mulVec]
      have cancel : Bᴴ * E * B * C = Bᴴ * E := by
        rw [Matrix.mul_assoc, Matrix.mul_assoc, support]
      rw [Matrix.mulVec_mulVec, cancel, ← Matrix.mulVec_mulVec, hv,
        Matrix.mulVec_zero, sub_zero]
    rw [← Matrix.mulVec_mulVec]
    apply (Matrix.PosDef.one.add_posSemidef ps).mulVec_injective
    rw [Matrix.add_mulVec, Matrix.add_mulVec, Matrix.one_mulVec, Matrix.one_mulVec,
      Matrix.mulVec_mulVec (C *ᵥ v) S S, ss, hw, add_comm]

#print axioms preserveCubics
#print axioms shiftedCasimir
#print axioms gaussian
#print axioms factorBlock
#print axioms uniformRealization

end MixedResidues
