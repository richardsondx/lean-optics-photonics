import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-optics-photonics, Tier 1 pilot

This library builds the recorded problem-level depth
layer of optics and photonics in Lean: the recorded
Kerr index shift, the recorded second harmonic
intensity value, the recorded photonic gap midgap
frequency, and the recorded band edge ratio. It
states the photonic gap class, the topological
photonics class, the nonlinear optics class, and the
strong-field optics class as recorded schema forms in
the same file.

The proved layer is elementary real algebra. The Kerr
index shift is recorded as n2 * i, the nonlinear
refractive index shift at intensity i, and this file
proves its positivity, its doubling in the intensity,
and its additivity in the intensity. The second
harmonic intensity value is recorded as i^2, and this
file proves its nonnegativity, its value 4 at
intensity 2, and its factor 4 growth when the
intensity doubles. The gap midgap frequency is
recorded as (a + b) / 2, the midpoint of a photonic
band gap with edges a and b, and this file proves
that it equals the edge at equal edges and that it
sits between the two edges. The band edge ratio is
recorded as b / a, and this file proves its
positivity.

The stated layer is the photonics layer. The
photonic gap class (Commons PC-000380), the
topological photonics class (Commons PC-000407), the
nonlinear optics class, and the strong-field optics
class are stated as recorded schema forms with named
parameters. Each one is labelled a recorded schema
form in its docstring. No gap condition, edge
correspondence, nonlinear response, or harmonic
result of that layer is proved here. That layer is
the GAP step.

Physlib holds an Optics folder with basics: basic
optics, frequency, polarization, and wavelength
files. It holds no photonic, nonlinear optics,
topological photonics, or band gap content. Mathlib
holds none of these topics as optics. Its
polarization hits are the polarization identity of
bilinear forms. The audit is in the expansion run
workspace, file evidence/audit-t3.txt. This library
builds the depth layer only. It does not rebuild the
Physlib basics.

The OpenRSI problem classes this library records:
the optics and photonics Commons field, with
PC-000338 (extreme-event probabilities for randomly
launched light in a nonlinear fiber), PC-000377
(exceptional-point sensing advantage with quantum
noise included), PC-000380 (structural conditions for
complete isotropic photonic gaps in three dimensions),
PC-000405 (minimum optical mode volume of a plasmonic
picocavity), PC-000407 (bulk-edge correspondence in
passive non-Hermitian photonics), PC-000411
(efficient waveform synthesis for keV high harmonics
in gases), and PC-000430 (single-mode stability and
coherence of topological edge lasers) as the named
area ids, and the photonic band gap classes of the
OpenRSI discovery list (D25 and D29) as the named
discovery classes.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the photonics classes. It does not prove them.
GAP.md names each gap.
-/

namespace OpticsPhotonics

/-- The recorded Kerr index shift: n2 * i, with
nonlinear coefficient n2 and intensity i. This is
the intensity-dependent part of the refractive index
in the recorded class. -/
noncomputable def kerrShift (n2 i : ℝ) : ℝ := n2 * i

/-- The recorded second harmonic intensity value:
i^2, with fundamental intensity i. In the recorded
class the second harmonic intensity scales with the
square of the fundamental intensity. The file records
the value itself. -/
noncomputable def harmonicIntensity (i : ℝ) : ℝ :=
  i ^ 2

/-- The recorded photonic gap midgap frequency:
(a + b) / 2, with lower band edge a and upper band
edge b of a photonic band gap in the recorded class. -/
noncomputable def gapMidgap (a b : ℝ) : ℝ :=
  (a + b) / 2

/-- The recorded band edge ratio: b / a, with lower
band edge a and upper band edge b. -/
noncomputable def bandEdgeRatio (a b : ℝ) : ℝ := b / a

/-- A recorded schema form of the photonic gap
class, Commons PC-000380. `GapClass` is a parameter:
`GapClass w` marks the width value w as a complete
isotropic photonic gap width in three dimensions in
the recorded class. The schema says a positive width
value exists in the recorded class. The structural
conditions for such a gap are not built here. That
layer is the GAP step. This file does not prove this
statement. -/
def PhotonicGapStatement (GapClass : ℝ → Prop) :
    Prop :=
  ∃ w : ℝ, GapClass w ∧ 0 < w

/-- A recorded schema form of the topological
photonics class, Commons PC-000407. `EdgeClass` is a
parameter: `EdgeClass n` marks the count value n as
an edge mode count of a passive non-Hermitian
photonic system in the recorded class. The schema
says a positive count value exists in the recorded
class. The bulk-edge correspondence itself is not
built here. That layer is the GAP step. This file
does not prove this statement. -/
def TopologicalPhotonicsStatement
    (EdgeClass : ℝ → Prop) : Prop :=
  ∃ n : ℝ, EdgeClass n ∧ 0 < n

/-- A recorded schema form of the nonlinear optics
class. `NonlinearClass` is a parameter:
`NonlinearClass r` marks the response value r as a
nonlinear optical response value in the recorded
class. The schema says a positive response value
exists in the recorded class. The nonlinear response
itself, in a fiber or a crystal, is not built here.
That layer is the GAP step. This file does not prove
this statement. -/
def NonlinearOpticsStatement
    (NonlinearClass : ℝ → Prop) : Prop :=
  ∃ r : ℝ, NonlinearClass r ∧ 0 < r

/-- A recorded schema form of the strong-field optics
class. `FieldClass` is a parameter: `FieldClass h`
marks the yield value h as a high harmonic yield
value in the recorded class. The schema says a
positive yield value exists in the recorded class.
The strong-field harmonic generation itself is not
built here. That layer is the GAP step. This file
does not prove this statement. -/
def StrongFieldStatement (FieldClass : ℝ → Prop) :
    Prop :=
  ∃ h : ℝ, FieldClass h ∧ 0 < h

/-- The Kerr index shift is positive at positive
data. The positivity of n2 and of i are hypotheses of
the theorem. -/
theorem kerrShift_pos {n2 i : ℝ} (hn : 0 < n2)
    (hi : 0 < i) : 0 < kerrShift n2 i :=
  mul_pos hn hi

/-- Doubling the intensity doubles the Kerr index
shift. -/
theorem kerrShift_double_i (n2 i : ℝ) :
    kerrShift n2 (2 * i) = 2 * kerrShift n2 i := by
  unfold kerrShift
  ring

/-- The Kerr index shift is additive in the
intensity: the shift at a sum of two intensities is
the sum of the two shifts. -/
theorem kerrShift_add_i (n2 i1 i2 : ℝ) :
    kerrShift n2 (i1 + i2)
      = kerrShift n2 i1 + kerrShift n2 i2 := by
  unfold kerrShift
  ring

/-- The second harmonic intensity value is
nonnegative at all data. -/
theorem harmonicIntensity_nonneg (i : ℝ) :
    0 ≤ harmonicIntensity i := by
  unfold harmonicIntensity
  positivity

/-- The second harmonic intensity value at intensity
2 is 4. -/
theorem harmonicIntensity_two :
    harmonicIntensity 2 = 4 := by
  unfold harmonicIntensity
  norm_num

/-- Doubling the intensity multiplies the second
harmonic intensity value by 4. -/
theorem harmonicIntensity_double (i : ℝ) :
    harmonicIntensity (2 * i)
      = 4 * harmonicIntensity i := by
  unfold harmonicIntensity
  ring

/-- The midgap frequency at equal edges equals that
edge. -/
theorem gapMidgap_self (a : ℝ) :
    gapMidgap a a = a := by
  unfold gapMidgap
  ring

/-- The midgap frequency is at least the lower edge.
The edge order, a at most b, is a hypothesis of the
theorem. -/
theorem gapMidgap_ge_left {a b : ℝ} (h : a ≤ b) :
    a ≤ gapMidgap a b := by
  unfold gapMidgap
  linarith

/-- The midgap frequency is at most the upper edge.
The edge order, a at most b, is a hypothesis of the
theorem. -/
theorem gapMidgap_le_right {a b : ℝ} (h : a ≤ b) :
    gapMidgap a b ≤ b := by
  unfold gapMidgap
  linarith

/-- The band edge ratio is positive at positive data.
The positivity of a and of b are hypotheses of the
theorem. -/
theorem bandEdgeRatio_pos {a b : ℝ} (ha : 0 < a)
    (hb : 0 < b) : 0 < bandEdgeRatio a b :=
  div_pos hb ha

end OpticsPhotonics

#print axioms OpticsPhotonics.kerrShift_pos
#print axioms OpticsPhotonics.kerrShift_double_i
#print axioms OpticsPhotonics.kerrShift_add_i
#print axioms OpticsPhotonics.harmonicIntensity_nonneg
#print axioms OpticsPhotonics.harmonicIntensity_two
#print axioms OpticsPhotonics.harmonicIntensity_double
#print axioms OpticsPhotonics.gapMidgap_self
#print axioms OpticsPhotonics.gapMidgap_ge_left
#print axioms OpticsPhotonics.gapMidgap_le_right
#print axioms OpticsPhotonics.bandEdgeRatio_pos
