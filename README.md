# Monolithic Coordinator Lab
**EFMW-COORD-001 · Cross-repository mathematical coordination and evidence registry**

Coordination is the central integration hub for the eNuminous research network. It exposes shared mathematical structures, tracks provenance and separates candidate correspondences from verified proof dependencies. It does not replace the original research repositories.

[Launch GitHub Pages (deployment unverified)](https://enuminous.github.io/Coordination/) · [Application source](index.html) · [Coordination protocol](COORD-001.md) · [Lean draft](Core.lean)

## Getting started
Clone the repository and open index.html in a modern browser. No server, external JavaScript libraries or API credentials are needed for the current static lab. The registry is a curated snapshot, not a live GitHub crawler.

```sh
git clone https://github.com/enuminous/Coordination.git
cd Coordination
python3 -m http.server 8000
```
Open http://localhost:8000/ in your browser, or open index.html directly.

## Interactive modules
| Module | Controls | Interpretation |
|---|---|---|
| Network | Select one of eight research nodes | Proposed correspondences, not verified imports |
| Source registry | Filter and export JSON | Seven inspected source files with Git blob IDs |
| Rotation × Oroboros | Quarter turns, amplitude | J² = −I, J⁴ = I; alternating even steps |
| False-center contraction | Gain, center, iterations | Internal residual may vanish while reference error persists |
| Reference correction | Gain, evidence bias, iterations | Correction converges toward supplied estimate, not necessarily truth |
| Observational equivalence | Positive, negative or abstain | Identical observations cannot discriminate paired worlds |
| Local repair | Swap, identity or contraction; iterations | Local dynamics need not imply unique global convergence |
| Audit gate | Two evidence channels, tolerance | Agreement can accept common-mode bias |
| Evidence ledger | Run browser arithmetic checks | Smoke checks only, not Lean verification |

## Mathematical architecture
For J(x,y)=(-y,x), J²=-I and J⁴=I. Under the identification (x,y)↦x+iy, J corresponds to multiplication by i. The normalized Oroboros recurrence uses the squared operator.

For T(x)=c+q(x−c), 0<q<1, Tⁿ(x)=c+qⁿ(x−c). The successive residual decays while |c−s| remains fixed if the reference s differs from c. For c'=c+η(s−c), c'−s=(1−η)(c−s). This correction assumes a warranted reference; corrupted evidence can lead to a false center.

For observation map O and deterministic decision rule d, O(w)=O(v) implies d(O(w))=d(O(v)). No decision rule using only those observations can distinguish the worlds. Abstention and committed accuracy must be reported alongside coverage.

## Research network
| Project | Role |
|---|---|
| [Oroboros](https://github.com/enuminous/Oroboros) | Recurrence, periodicity and duplicate formalizations |
| [Rotation](https://github.com/enuminous/Rotation) | Rotation research; narrow algebraic bridge lives in papers |
| [Emergentology](https://github.com/enuminous/Emergentology) | Fixed-point persistence |
| [Local Repair](https://github.com/enuminous/papers/tree/main/formal/efmw-local-repair) | Locality, contraction and counterexamples |
| [Substance D](https://github.com/enuminous/papers/blob/main/EFMW-Substance-D-From-Logos-to-Uber-Logos-2026-11-28.md) | Conceptual foundational corrigibility |
| [Orion](https://github.com/enuminous/papers/blob/main/EFMW-ORION-001-MONAD-Foundational-Alignment-2026-11-29.md) | Provisional observer and reference geometry |
| [Alchemy of Emergence](https://github.com/enuminous/Alchemy-of-Emergence) | Algebraic jet identities, not analytic PDE realization |
| [Constants source](https://github.com/enuminous/papers/tree/main/research/efmw-c1-rel-001/sources/constants) | Supplied constants versus generative obligations |

See COORD-001.md for inspected blob identifiers. Links to main may change; blob identifiers preserve the inspected content identity.

## Lean declarations
| Declaration | Intended statement |
|---|---|
| J_sq | Squared quarter turn |
| J_four | Four quarter turns restore identity |
| complex_bridge | Complex multiplication correspondence |
| residual_identity | Affine residual identity |
| wrong_fixed_center | Fixed point may differ from reference |
| correction_identity | Center correction algebra |
| indistinguishable | Equal observations imply equal deterministic decisions |

Core.lean imports Mathlib but is a standalone draft, not an integrated Lake project. No toolchain or Mathlib revision has been pinned here. To verify, establish a compatible pinned Lake environment, compile Core.lean, inspect axioms for each declaration and archive logs. Do not treat browser checks as kernel receipts.

## Evidence and ownership
Original repositories own their declarations. Shared bridges belong here. Overlapping proofs must not inflate discovery counts; semantic equivalence and attribution require review. A source inspection is not a clean build; a clean build is not physical validation. No metaphysical or quantum-gravity emergence claim follows from these algebraic correspondences.

| Obligation | Status |
|---|---|
| Curated source registry | 7 inspected files |
| Interactive lab source | Published |
| Browser runtime validation | NOT RUN |
| Lean kernel replay | NOT RUN |
| Cross-repository imports | Pending |
| Complete inventory | Incomplete |
| Semantic duplicate review | Pending |
| Network-wide CI | Pending |

## Roadmap
1. Enumerate all accessible repositories and default-branch commits, recording exclusions and pagination.
2. Inventory Lean sources, toolchains, manifests, imports and declaration ownership.
3. Pin source snapshots and classify exact duplicates separately from semantic equivalence candidates.
4. Build the bridge package in a clean environment; record axioms, negative controls and CI receipts.
5. Add explicit correspondence theorems importing original definitions where feasible.
6. Generate a machine-readable registry and expose it in the lab, retaining failed and unresolved records.

## Repository layout
- index.html — standalone Coordinator Lab
- COORD-001.md — source provenance and bridge obligations
- Core.lean — unbuilt Lean bridge draft
- README.md — navigation, methods and status

Original coordination record: https://github.com/enuminous/EFMW/tree/a5ee2dfa407ba992359bfb0a46b03e573d1ff5dd/coordination

## Contributing
Submit narrowly scoped issues or pull requests with source commit, declaration, assumptions, proposed correspondence and reproducible evidence. Distinguish conjecture, source inspection, kernel verification and empirical validation. Preserve counterexamples and negative results. No license is asserted here beyond the repository's actual licensing records.

**Monolithic LLC · One theorem at a time.**

## Archived Lean sources

[Source manifest](sources/manifest.json) · [Source tree](sources/). Thirteen indexed upstream Lean files have been copied under repository-specific paths. These are preserved snapshots, not a merged build. Imports and toolchains remain unresolved; the search is not exhaustive. Original source ownership remains upstream.
