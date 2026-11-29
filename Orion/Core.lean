import Mathlib
namespace Orion
structure MonadFrame (X : Type*) where
  membrane : Set X
  source : X
  observer : X
def localCoord (a x : ℝ) := x-a
theorem observer_origin (a : ℝ) : localCoord a a = 0 := by simp [localCoord]
theorem source_origin_iff (a s : ℝ) : localCoord a s = 0 ↔ s = a := by
  unfold localCoord
  exact sub_eq_zero
def inhale (c q x : ℝ) := c+q*(x-c)
def exhale (c q x : ℝ) := c+(x-c)/q
theorem roundtrip (c q x : ℝ) (hq : q ≠ 0) : exhale c q (inhale c q x) = x := by
  unfold exhale inhale
  field_simp
  <;> ring
theorem fixed (c q : ℝ) : inhale c q c = c := by simp [inhale]
theorem residual (c q x : ℝ) : inhale c q x-x = (q-1)*(x-c) := by unfold inhale; ring
def revise (c s η : ℝ) := c+η*(s-c)
theorem correction (c s η : ℝ) : revise c s η-s=(1-η)*(c-s) := by unfold revise; ring
theorem translation_invariant (a x y : ℝ) : localCoord a x-localCoord a y=x-y := by unfold localCoord; ring
theorem false_center (c s q : ℝ) (h : c ≠ s) : inhale c q c=c ∧ c≠s := ⟨fixed c q,h⟩
theorem indistinguishable {W O A : Type*} (observe : W → O) (decision : O → A) (w v : W) (h : observe w = observe v) : decision (observe w)=decision (observe v) := congrArg decision h
def agree (a b tol : ℝ) : Prop := |a-b| ≤ tol
theorem common_bias (bias tol : ℝ) (h : 0 ≤ tol) : agree bias bias tol := by simpa [agree] using h
structure OpenInterfaces (X : Type*) where
  avatarLayer : X → Fin 5
  gps : X → Fin 5
  standing : X → Prop
  jThree : X → Prop
end Orion
