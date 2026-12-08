import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Fintype.Basic

open scoped BigOperators

/-- The bead positions assigned to a recipient. -/
def FairNecklacesOneColour.bundle {n t : ℕ} (owner : Fin n → Fin t)
    (i : Fin t) : Finset (Fin n) :=
  Finset.univ.filter (fun p => owner p = i)

/-- The total value of the beads in a bundle. -/
noncomputable def FairNecklacesOneColour.total {n : ℕ} (v : Fin n → ℝ)
    (B : Finset (Fin n)) : ℝ :=
  ∑ p ∈ B, v p

/-- The largest bead value in a bundle, with value zero for the empty bundle. -/
noncomputable def FairNecklacesOneColour.maximum {n : ℕ} (v : Fin n → ℝ)
    (B : Finset (Fin n)) : ℝ :=
  if h : B.Nonempty then B.sup' h v else 0

/-- Count changes of recipient between consecutive positions of the open necklace. -/
def FairNecklacesOneColour.cutCount {n t : ℕ} (owner : Fin n → Fin t) : ℕ :=
  (Finset.univ.filter (fun p : Fin n =>
    if h : p.val + 1 < n then owner p ≠ owner ⟨p.val + 1, h⟩ else False)).card

/-- Conjecture 1.2 of Alon, Grabarz, Grytczuk and Więcławska, arXiv:2612.09956v1,
restricted to the remaining one-colour case in Table 1 and §6.1. -/
def wishpool_target_prop : Prop :=
  ∀ t m : ℕ, 5 ≤ t → 1 ≤ m →
    ∀ v : Fin (t * m) → ℝ, (∀ p, 0 ≤ v p) →
      ∃ owner : Fin (t * m) → Fin t,
        (∀ i, (FairNecklacesOneColour.bundle owner i).card = m) ∧
        FairNecklacesOneColour.cutCount owner ≤ 2 * (t - 1) ∧
        ∀ i j : Fin t,
          FairNecklacesOneColour.total v (FairNecklacesOneColour.bundle owner j) -
              FairNecklacesOneColour.maximum v (FairNecklacesOneColour.bundle owner j) ≤
            FairNecklacesOneColour.total v (FairNecklacesOneColour.bundle owner i)
