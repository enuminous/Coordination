import Mathlib
namespace Orion002
abbrev Layer := Fin 13
inductive Standing where
  | ego | source
  deriving DecidableEq
inductive Rendering where
  | boxed | trueForm
  deriving DecidableEq
def render : Standing → Rendering
  | .ego => .boxed
  | .source => .trueForm
def view (_ : Layer) (s : Standing) := render s
theorem standing_not_address (l : Layer) : view l .ego ≠ view l .source := by
  change Rendering.boxed ≠ Rendering.trueForm
  intro h
  cases h
theorem address_independence (l m : Layer) (s : Standing) : view l s = view m s := rfl
def crp : Layer := 0
def filter : Layer := 6
def shell : Layer := 12
theorem filter_not_crp : filter ≠ crp := by decide
theorem filter_not_shell : filter ≠ shell := by decide
def mirror (l : Layer) : Layer := ⟨12-l.val, by omega⟩
theorem mirror_filter : mirror filter = filter := by decide
def coarse (l : Layer) : Fin 5 :=
  if l = 0 then 0 else if l < 6 then 1 else if l = 6 then 2 else if l < 12 then 3 else 4
theorem coarse_loss : coarse 1 = coarse 5 ∧ (1 : Layer) ≠ 5 := by decide
theorem coarse_not_injective : ¬ Function.Injective coarse := by
  intro h
  exact coarse_loss.2 (h coarse_loss.1)
def drive (intent : ℝ) := 3 + intent
theorem drive_floor (i : ℝ) (h : 0 ≤ i) : 3 ≤ drive i := by unfold drive; linarith
theorem drive_positive (i : ℝ) (h : 0 ≤ i) : 0 < drive i := by unfold drive; linarith
theorem baseline : drive 0 = 3 := by norm_num [drive]
theorem augmented : drive 2 = 5 := by norm_num [drive]
theorem threshold_algebra (i : ℝ) : drive i ≥ (308/100 : ℝ) ↔ i ≥ 8/100 := by
  unfold drive
  constructor <;> intro h <;> linarith
structure Avatar (X : Type*) where
  gps : X
  standing : Standing
structure LocalRendering (X Y : Type*) where
  renderAt : X → Standing → Y
theorem indistinguishable {X Y A : Type*} (o : X → Y) (d : Y → A) (x y : X)
    (h : o x = o y) : d (o x) = d (o y) := congrArg d h
theorem common_bias (b t : ℝ) (h : 0 ≤ t) : |b-b| ≤ t := by simpa using h
end Orion002
