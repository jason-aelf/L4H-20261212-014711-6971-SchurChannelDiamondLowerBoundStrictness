import Mathlib

open scoped BigOperators ComplexOrder Matrix

def wishpool_target_prop : Prop :=
  let traceNorm {ι : Type} [Fintype ι] [DecidableEq ι] (X : Matrix ι ι ℂ) : ℝ :=
    sInf {r : ℝ | ∃ P : Matrix ι ι ℂ,
      P.PosSemidef ∧ P * P = Xᴴ * X ∧ r = (Matrix.trace P).re}
  ∀ d : ℕ, 0 < d →
    let Mat := Matrix (Fin d) (Fin d) ℂ
    let ChannelAction := Mat → Mat
    let schur (Φ : ChannelAction) : Prop :=
      ∃ C : Mat, C.PosSemidef ∧ (∀ i : Fin d, C i i = 1) ∧
        ∀ X : Mat, Φ X = C ⊙ X
    let mixedUnitary (Ψ : ChannelAction) : Prop :=
      ∃ (m : ℕ) (p : Fin m → ℝ) (U : Fin m → Matrix.unitaryGroup (Fin d) ℂ),
        (∀ j : Fin m, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
          ∀ X : Mat, Ψ X = ∑ j, (p j : ℂ) • ((U j : Mat) * X * (U j : Mat)ᴴ)
    let amplify (k : ℕ) (Φ : ChannelAction)
        (X : Matrix (Fin d × Fin k) (Fin d × Fin k) ℂ) :
        Matrix (Fin d × Fin k) (Fin d × Fin k) ℂ :=
      fun i j => (Φ (fun a b => X (a, i.2) (b, j.2))) i.1 j.1
    let diamondDistance (Φ Ψ : ChannelAction) : ℝ :=
      sSup {r : ℝ | ∃ k : ℕ, 0 < k ∧
        ∃ X : Matrix (Fin d × Fin k) (Fin d × Fin k) ℂ,
          traceNorm X ≤ 1 ∧ r = traceNorm (amplify k Φ X - amplify k Ψ X)}
    let distanceTo (Φ : ChannelAction) (A : Set ChannelAction) : ℝ :=
      sInf ((fun Ψ => diamondDistance Φ Ψ) '' A)
    ∀ Φ : ChannelAction, schur Φ →
      (1 / 2 : ℝ) * distanceTo Φ {Ψ | schur Ψ ∧ mixedUnitary Ψ} <
        distanceTo Φ {Ψ | mixedUnitary Ψ}
