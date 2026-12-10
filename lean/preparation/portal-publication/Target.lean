import Mathlib

open Matrix Filter Topology

noncomputable def WallnerTokenContraction.A (m : ℕ) (v : Fin (m + 1) → ℝ) : Matrix (Fin m) (Fin m) ℝ :=
  fun i j => if i.val % 2 = 0 then
    if i = j then 1 else 0
  else if i = j then v i.castSucc + v i.succ
  else if j.val + 1 = i.val then -2 * v i.succ
  else if i.val + 1 = j.val then -2 * v i.castSucc
  else 0

noncomputable def WallnerTokenContraction.B (m : ℕ) (v : Fin (m + 1) → ℝ) : Matrix (Fin m) (Fin m) ℝ :=
  fun i j => if i.val % 2 = 0 then
    if i = j then -1
    else if j.val + 1 = i.val then 2 * v i.succ / (v i.castSucc + v i.succ)
    else if i.val + 1 = j.val then 2 * v i.castSucc / (v i.castSucc + v i.succ)
    else 0
  else if i = j then -(v i.castSucc + v i.succ) else 0

noncomputable def WallnerTokenContraction.Balpha (m : ℕ) (v : Fin (m + 1) → ℝ) (α : ℝ) :
    Matrix (Fin m) (Fin m) ℝ :=
  fun i j => if i.val = 0 then
    if i = j then (v i.succ * (1 - 2 * α) - α * v i.castSucc) /
      (v i.succ + α * v i.castSucc)
    else if i.val + 1 = j.val then 2 * α * v i.castSucc /
      (v i.succ + α * v i.castSucc)
    else 0
  else WallnerTokenContraction.B m v i j

noncomputable def WallnerTokenContraction.Malpha (m : ℕ) (v : Fin (m + 1) → ℝ) (α : ℝ) :
    Matrix (Fin m) (Fin m) ℝ := (WallnerTokenContraction.A m v)⁻¹ * WallnerTokenContraction.Balpha m v α

def wishpool_target_prop : Prop :=
  ∀ (m : ℕ), 1 ≤ m → ∀ (v : Fin (m + 1) → ℝ),
    (∀ j, 0 < v j) → ∀ α : ℝ, 0 < α → α < 1 →
      (∀ μ ∈ spectrum ℂ ((WallnerTokenContraction.Malpha m v α).map (algebraMap ℝ ℂ)), ‖μ‖ < 1) ∧
      (∀ u : Fin m → ℝ, Tendsto (fun k : ℕ => (WallnerTokenContraction.Malpha m v α ^ k).mulVec u)
        atTop (nhds 0))
