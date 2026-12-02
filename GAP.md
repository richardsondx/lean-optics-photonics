# GAP, lean-optics-photonics

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Structural conditions for complete isotropic photonic gaps in three dimensions. Source: open. Status: stated in Lean as a recorded schema form, PhotonicGapStatement, with `GapClass` as a parameter, not proved. Commons id: PC-000380.
- G2: Bulk-edge correspondence in passive non-Hermitian photonics. Source: open. Status: stated in Lean as a recorded schema form, TopologicalPhotonicsStatement, with `EdgeClass` as a parameter, not proved. Commons id: PC-000407.
- G3: The nonlinear optical response of a fiber or a crystal at the problem level, including extreme-event probabilities for randomly launched light in a nonlinear fiber. Source: open. Status: stated in Lean as a recorded schema form, NonlinearOpticsStatement, with `NonlinearClass` as a parameter, not proved. The fiber problem sits at Commons id: PC-000338.
- G4: Strong-field high harmonic generation at the problem level, including efficient waveform synthesis for keV high harmonics in gases. Source: open. Status: stated in Lean as a recorded schema form, StrongFieldStatement, with `FieldClass` as a parameter, not proved. The waveform problem sits at Commons id: PC-000411.
- G5: The photonic band gap classes of the OpenRSI discovery list, D25 and D29, as full gap problems in three-dimensional structures. Source: open. Status: not built here. The recorded gap algebra of this file is the first layer only. Discovery ids: D25, D29.
- G6: Exceptional-point sensing advantage with quantum noise included, the minimum optical mode volume of a plasmonic picocavity, and single-mode stability of topological edge lasers. Source: open. Status: not built here. Commons ids: PC-000377, PC-000405, PC-000430.
- G7: The link from the recorded algebra of this file to the Maxwell layer: band structures of periodic dielectric structures, edge modes of topological systems, and nonlinear propagation. Source: open in Lean. Physlib holds optics basics (basic optics, frequency, polarization, wavelength) as a start. That start holds no photonics content, and this library does not rebuild it. The recorded class is proved in this file. The Maxwell layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: Kerr index shift positivity, doubling, and additivity in the intensity, second harmonic intensity nonnegativity, its value at intensity 2, and its factor 4 growth, midgap frequency values and bounds, and band edge ratio positivity.
- It states the photonic gap class, the topological photonics class, the nonlinear optics class, and the strong-field optics class as recorded schema forms. It does not prove them.
- It does not build a band structure, an edge mode count, a nonlinear response, or a harmonic yield.
- It does not rebuild any Physlib field. Physlib holds optics basics only, and this library builds the missing photonics depth layer past those basics.
