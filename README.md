# lean-optics-photonics

[![Lean](https://github.com/richardsondx/lean-optics-photonics/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-optics-photonics/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Optics and photonics in Lean, the depth layer. The library builds the recorded problem-level depth layer of optics and photonics: the Kerr index shift is recorded as n2 * i, the second harmonic intensity value as i^2, the photonic gap midgap frequency as (a + b) / 2, and the band edge ratio as b / a. It proves Kerr index shift positivity, doubling, and additivity in the intensity, second harmonic intensity nonnegativity, its value at intensity 2, and its factor 4 growth, midgap frequency values and bounds, and band edge ratio positivity. It states the photonic gap class, the topological photonics class, the nonlinear optics class, and the strong-field optics class as recorded schema forms with named parameters. No gap condition, edge correspondence, nonlinear response, or harmonic result of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: Kerr shift algebra, harmonic intensity algebra, and gap frequency algebra, with the photonics layer as recorded schema forms. Physlib holds an Optics folder with basics: basic optics, frequency, polarization, and wavelength. It holds no photonic, nonlinear optics, topological photonics, or band gap content. This pilot builds the missing depth layer only. It does not rebuild the Physlib basics, which the Where it sits table names. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds the Optics basics named above. Those basics hold no photonic band gap, no nonlinear response, and no edge mode. This library builds the recorded photonics depth layer past those basics. The two layers are separate. The linear optics library of this program holds the recorded quantum optics layer (beam splitters, fusion, Hong-Ou-Mandel). This library records the classical photonics layer. The two layers are separate. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: photonic 0 files in Physlib, 0 in Mathlib. Nonlinear optics 0 and 0. Topological photonics 0 and 0. Band gap 0 and 0. Kerr effect 0 and 0. Second harmonic 0 and 0. Optics matches 3 Physlib files, the basics folder. Polarization matches 4 Physlib files, the basics layer, and 8 Mathlib files, all the polarization identity of bilinear forms, not optics. No Physlib or Mathlib file holds a photonic gap, a Kerr shift, or a second harmonic intensity.

## What Lean has checked

Ten named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `kerrShift_pos` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): the Kerr index shift is positive at positive data. The positivity of n2 and of i are hypotheses of the theorem.
- `kerrShift_double_i` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): doubling the intensity doubles the Kerr index shift.
- `kerrShift_add_i` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): the Kerr index shift is additive in the intensity.
- `harmonicIntensity_nonneg` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): the second harmonic intensity value is nonnegative at all data.
- `harmonicIntensity_two` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): the second harmonic intensity value at intensity 2 is 4.
- `harmonicIntensity_double` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): doubling the intensity multiplies the second harmonic intensity value by 4.
- `gapMidgap_self` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): the midgap frequency at equal edges equals that edge.
- `gapMidgap_ge_left` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): the midgap frequency is at least the lower edge. The edge order, a at most b, is a hypothesis of the theorem.
- `gapMidgap_le_right` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): the midgap frequency is at most the upper edge. The edge order, a at most b, is a hypothesis of the theorem.
- `bandEdgeRatio_pos` in [lean/OpticsPhotonics.lean](lean/OpticsPhotonics.lean): the band edge ratio is positive at positive data. The positivity of a and of b are hypotheses of the theorem.

Four statements sit in the same file, stated and not proved:

- `PhotonicGapStatement`: a recorded schema form of the photonic gap class, Commons PC-000380. `GapClass` is a parameter that marks a width value as a complete isotropic photonic gap width in three dimensions in the recorded class. The schema says a positive width value exists in the recorded class.
- `TopologicalPhotonicsStatement`: a recorded schema form of the topological photonics class, Commons PC-000407. `EdgeClass` is a parameter that marks a count value as an edge mode count of a passive non-Hermitian photonic system in the recorded class. The schema says a positive count value exists in the recorded class.
- `NonlinearOpticsStatement`: a recorded schema form of the nonlinear optics class. `NonlinearClass` is a parameter that marks a response value as a nonlinear optical response value in the recorded class. The schema says a positive response value exists in the recorded class.
- `StrongFieldStatement`: a recorded schema form of the strong-field optics class. `FieldClass` is a parameter that marks a yield value as a high harmonic yield value in the recorded class. The schema says a positive yield value exists in the recorded class.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded Kerr class: index shift positivity, doubling, and additivity in the intensity.
- The recorded harmonic class: second harmonic intensity nonnegativity, its value at intensity 2, and its factor 4 growth.
- The recorded gap class: midgap frequency at equal edges, its lower and upper bounds, and band edge ratio positivity.
- Recorded schema forms, in Lean, of the photonic gap class, the topological photonics class, the nonlinear optics class, and the strong-field optics class.

## What this project does not claim

- It does not build a photonic band structure and it does not prove a bulk-edge correspondence.
- It does not compute a nonlinear response and it does not generate a harmonic spectrum.
- It does not rebuild the Physlib Optics basics. Those basics are a separate, earlier layer.
- It does not rebuild the linear optics library of this program. That library holds the quantum optics layer.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build OpticsPhotonics
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/OpticsPhotonics.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds optics basics (basic optics, frequency, polarization, wavelength) and no photonic, nonlinear optics, topological photonics, or band gap content. Mathlib holds none of these topics as optics. This project builds the recorded depth layer and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-t3.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-optics-photonics,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-optics-photonics: Optics and photonics depth layer in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-optics-photonics}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
