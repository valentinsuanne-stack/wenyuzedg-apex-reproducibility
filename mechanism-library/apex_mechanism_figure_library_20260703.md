# Apex Mechanism Figure Library

- Created: 2026-07-03
- Purpose: compact mechanism-figure grammar for Wenyu Codex 5.5 Apex.
- Local source: `<WORKSPACE_ROOT>\tools\wenyu_top_journal_plotting\mechanism_prompt_library\mechanism_figure_prompt_library.md`
- Local card basis: 3949 mechanism/framework prompt cards derived from ScholarGraph figure-card metadata, captions, categories, and source-PDF paths.
- Official-policy basis checked: Nature figure formatting and AI policy; APS style guide; Science journals AI policy.

## Official Source Links

- Nature Portfolio image integrity: https://www.nature.com/nature-portfolio/editorial-policies/image-integrity
- Nature Portfolio AI policy: https://www.nature.com/nature-portfolio/editorial-policies/ai
- APS Journals Style Guide: https://res.cloudinary.com/apsphysics/image/upload/v1715884920/aps-journals-style-guide_tnoyln.pdf
- Science Journals editorial policies: https://www.science.org/content/page/science-journals-editorial-policies

## Truth Boundary

- This is a mechanism-figure grammar library, not a permission to copy source figures.
- Raw extracted figure images were deleted before the local mechanism library was built.
- The current local library is mostly metadata/caption/category based. Treat visual-layout details as prompt priors unless a card has verified visual enrichment.
- A mechanism schematic is not evidence by itself. It must be tied to real equations, data, simulations, parameters, or falsifiers.
- Generative AI images must not be used as final submission figures for Springer Nature / Nature Portfolio venues unless a stated policy exception applies and the figure is clearly labelled. Science journals also prohibit AI-generated images and multimedia without explicit editor permission. For top-journal work, use AI only for planning/layout drafts unless the target journal's policy is checked and satisfied.

## Official Figure Requirements Converted To Wenyu Gates

- Nature-family figures: keep figures as small and simple as clarity permits; avoid unnecessary panels, colouring, and excessive detail; make each multipart panel logically connected; define every symbol, panel, error bar, and statistic in the legend; prepare electronic figures that comply with image-integrity policy.
- APS / PRX / PRL / PRB figures: plan around single-column width first; use 1.5- or 2-column only when detail requires it; ensure lettering remains readable at print size; use clear backgrounds, unbroken lines, consistent line widths, 600 dpi or higher where raster output is needed, self-contained captions, labelled axes with units, and color palettes that remain accessible and interpretable in grayscale.
- Science-family figures: do not use AI-generated images or multimedia without explicit editorial permission; keep human accountability, data provenance, and disclosure clear.

## Universal Mechanism Figure Contract

Before choosing style, fill this contract:

```text
Central mechanism:
Target venue:
Figure role: mechanism overview | evidence bridge | falsifier | reviewer defense | graphical abstract
Hamiltonian/model/action terms:
Symmetry before -> symmetry after:
Order parameter / invariant:
Control knobs:
Observable signatures:
Nearest alternative mechanism:
Falsifier or negative control:
Data/simulation source:
Panels:
  a model/context:
  b mechanism/control:
  c observable/evidence:
  d falsifier/robustness:
Caption claim boundary:
Missing evidence:
```

## Mechanism Figure Families

### 1. Symmetry-Breaking Mechanism Map

Use when the paper claim depends on how a symmetry is broken, restored, rotated, pinned, or converted into an observable.

- Required content: parent symmetry, broken subgroup, order parameter, control knob, degeneracy or domain structure, observable consequence.
- Evidence panels: order parameter versus control, susceptibility, gap/stiffness, domain response, finite-size or convergence check.
- Reviewer risk: explicit breaking mislabeled as spontaneous breaking; finite-size nonzero order overclaimed as thermodynamic symmetry breaking.

### 2. Hamiltonian-To-Observable Pipeline

Use when the theory pipeline itself must be made transparent.

- Required content: Hamiltonian/model terms, approximation route, self-consistency or solver step, measured/computed observable.
- Evidence panels: baseline Hamiltonian, added term, ablation, output comparison.
- Reviewer risk: mechanism hidden behind numerics; parameters not justified; model terms not separable.

### 3. Order-Parameter / Free-Energy Landscape

Use for Landau theory, competing orders, first/second-order transition logic, metastability, or stability arguments.

- Required content: free-energy functional or effective potential, minima, symmetry-related states, control direction, stability/Hessian indicator.
- Evidence panels: minima movement, barrier, phase boundary, hysteresis or susceptibility if relevant.
- Reviewer risk: schematic landscape overstates a derived result; missing coefficient signs or stability conditions.

### 4. Phase-Diagram Plus Mechanism Insets

Use when a phase diagram is the main result but the mechanism must remain visible.

- Required content: axes with control parameters and units, phase labels, transition criteria, representative points, mechanism insets.
- Evidence panels: phase classification rule, order parameter, robustness map, boundary uncertainty.
- Reviewer risk: visually sharp boundary without uncertainty, convergence, or classification criterion.

### 5. Lattice / Geometry / Model Framework

Use for tight-binding, spin, moire, heterostructure, geometry-driven frustration, or coupling-path mechanisms.

- Required content: unit cell, sublattice/spin/orbital labels, hopping/coupling terms, symmetry operations, boundary conditions.
- Evidence panels: geometry, Hamiltonian labels, observable consequence, control/falsifier.
- Reviewer risk: beautiful geometry without a clear mapping to equations.

### 6. Band / Topology Mechanism Map

Use for band inversion, gap closing, Chern/Z2/winding changes, edge modes, defects, non-Hermitian topology, and exceptional points.

- Required content: control parameter, band/spectrum evolution, invariant, gap or exceptional-point condition, boundary/edge signature.
- Evidence panels: spectrum, invariant map, edge/localization response, trivial-control comparison.
- Reviewer risk: topological label without invariant, finite-size artifact, edge signal without bulk-boundary check.

### 7. Spectral / Response Mechanism

Use for spectral function, density of states, susceptibility, optical response, pump response, gap evolution, or collective modes.

- Required content: plotted quantity and units, normalization, broadening, parameter values, baseline/control spectrum.
- Evidence panels: heatmap, line cuts, gap/peak tracker, uncertainty or convergence.
- Reviewer risk: color-map impression overread; normalization/broadening hides mechanism.

### 8. Real-Space Texture / Domain / Defect Mechanism

Use for skyrmions, stripes, charge/spin density waves, vortices, domain walls, defects, boundary modes, or local order.

- Required content: spatial coordinates, scale, boundary conditions, colorbar quantity and units, relation to order parameter.
- Evidence panels: texture, averaged observable, line cut, control or disorder robustness.
- Reviewer risk: one cherry-picked snapshot; no statistics or nearby-run context.

### 9. Finite-Size / Convergence Defense

Use when reviewers may attack numerical artifact, finite-size order, DMRG/ED convergence, grid resolution, disorder average, or tolerance.

- Required content: size/grid/tolerance axes, convergence metric, error or variation, threshold used for acceptance.
- Evidence panels: main result, size dependence, extrapolation, failed/control run when informative.
- Reviewer risk: treated as supplement only when it is central to credibility.

### 10. Baseline / Negative-Control / Falsifier Panel

Use whenever the mechanism is not unique.

- Required content: target mechanism, nearest alternative, discriminating observable, negative control, prediction that would falsify the claim.
- Evidence panels: target run, ablation or alternative run, falsifier observable, summary decision.
- Reviewer risk: mechanism asserted without excluding simpler alternatives.

### 11. Nonequilibrium / Pump / Cycle Mechanism

Use for Berry phase, Thouless/Rice-Mele pumps, Floquet cycles, hysteresis loops, winding, and driven paths.

- Required content: parameter loop, control phase, gap condition, invariant/winding, pumped observable, adiabaticity or cycle-resolution check.
- Evidence panels: loop schematic, gap/spectrum along loop, invariant or winding, pumped quantity and control.
- Reviewer risk: loop drawing claims topology without gap/invariant check.

### 12. Many-Body / Pairing / Competing-Order Mechanism

Use for superconductivity, density waves, magnetism, nematicity, Mott physics, quantum criticality, or competing order.

- Required content: interaction channel, order parameter, susceptibility or gap equation, competing order, tuning parameter, observable signature.
- Evidence panels: order parameter, susceptibility/gap, phase competition, baseline or mean-field/control comparison.
- Reviewer risk: pairing or order mechanism inferred from correlation trend alone.

### 13. Quantum-Materials Platform Mechanism

Use when targeting Nature Materials, PRMaterials, npj Quantum Materials, or material-connected venues.

- Required content: material/platform, symmetry or structure, tunable knob, theoretical model-to-material mapping, measurable signature.
- Evidence panels: platform sketch, model mapping, predicted observable, material-realism caveat.
- Reviewer risk: abstract model marketed as material prediction without parameter or observable bridge.

### 14. Reviewer-Facing Graphical Abstract

Use for first-view communication in Nature/Science/PRX-style stories, but never as a substitute for evidence panels.

- Required content: one central mechanism, one control knob, one observable, one falsifier/evidence anchor, restrained labels.
- Evidence panels: keep graphical abstract separate from quantitative proof unless it is part of a multi-panel figure.
- Reviewer risk: concept art overclaims a mechanism that data do not establish.

## Venue-Specific Mechanism-Figure Emphasis

- Nature Physics / Nature-family: first-glance conceptual consequence, minimal clutter, broad-reader clarity, image-integrity and AI-image policy compliance.
- PRX: mechanism plus decisive evidence and falsifier must be visible; avoid over-simplifying technical proof.
- PRL: the figure must carry the compressed Letter argument; no panel can be decorative.
- PRB: specialist evidence depth is allowed, but every panel needs a precise physics role and caption-ready explanation.
- PRMaterials / Nature Materials / npj Quantum Materials: connect theory to material platform, observable, symmetry/order parameter, and realistic parameter regime.
- SciPost / Quantum / NJP: favour transparent derivations, reproducible numerical routes, and exact claim boundaries over cosmetic polish.

## Promotion Scorecard

Score each mechanism figure from 0 to 2:

```text
mechanism_visibility:
equation_model_anchor:
symmetry_order_parameter_clarity:
control_knob_visibility:
observable_evidence_bridge:
alternative_or_falsifier:
data_or_simulation_provenance:
uncertainty_convergence_or_robustness:
caption_readiness:
journal_policy_compliance:
```

Promotion rule:

```text
main_text_mechanism_figure: total >= 17 and no zero in equation_model_anchor, observable_evidence_bridge, data_or_simulation_provenance, or journal_policy_compliance
supplement_or_review_defense: total >= 14 and no zero in data_or_simulation_provenance
concept_draft_only: otherwise
```

## Output Contract For Wenyu

When using this library, Wenyu should return:

```text
Mechanism figure family:
Target venue gate:
Panel map:
Evidence anchors:
Missing evidence:
AI/drawing policy risk:
Final production route: deterministic vector/code | MATLAB/Python plot | layout draft only
Caption claim boundary:
Reviewer attack points:
```
