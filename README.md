# tether-lean

> "They are the compact statement of a recursive, domain-agnostic, self-consistent metatheory that functions as a barrier theorem and applies to all known systems and entities on every level (stratum)."

- Paper: [Every System, Every Level: The Tether's Barrier Theorem, Kernel-Verified](https://zenodo.org/records/25165171)
- Figures: [The Tether Architecture](https://adventuresinml.substack.com/p/arrival-of-the-fittest-the-tether)
- Why it works: [How Intelligence Actually Works](https://adventuresinml.substack.com/p/how-intelligence-actually-works)

**A disclaimer, stated plainly.** Calling this a "unified metatheory/general systems theory" is exactly the kind of claim that deserves suspicion & scrutiny, so here is the honest version. 
**The Tether is a recursive, domain-agnostic, self-consistent description of how a system works.**
It is **not a Theory of Everything** and *does not claim to be one: it cannot prove everything, and it cannot validate itself.*

That last point is not a limitation the framework adds: it is Gödel's, and it applies to any metatheory strong enough to describe its own reasoning. The best such a theory can be is *self-consistent*, and self-consistency is what this one claims, checked against a kernel rather than asserted. It's actually this limitation that [breaks infinite regress](https://adventuresinml.substack.com/p/how-intelligence-actually-works), and is the engine of composition that makes this possible.

**What it does claim is more useful**: it explains how systems work, what can and cannot be done inside one, and how the actors in a system act and interact in order for the system to remain a stable one. 
It's domain-agnostic nature is what makes it portable to any domain. You apply it like a template/seed, and it takes the shape of the problem space, the way a grammar takes the shape of a language without being any sentence in it.

And it is **generative**, not only descriptive. Applied recursively, it produces the shape of an answer at one level, and that shape becomes an operand at the next: a composition settles into an atom for whatever composes over it ([Fig 12](#fig12)), and the mint admits a new term only when its description length pays ([Fig 5](#fig5)). That is why it is a generator rather than a taxonomy. The composer is the part no library can replace: if a library alone could hold the answers, there would be no minting and no invention (see [The Recursive Self-Improvement Trap](https://adventuresinml.substack.com/p/the-recursive-self-improvement-trap)).

The figures are the authority. They outrank the code, the rulings and the docs, and where a summary and a figure disagree, the figure wins.

## Quickstart

A Lean 4 development of the Tether's structural core, with the canonical figures beside it: **32 Lean sources, 14,329 lines**. The full barrel build passes (`lake build`, 10,034 jobs, exit 0); every audited theorem prints at the standard axiom norm or leaner; there is no `sorryAx`.

**Why this is checkable:** the sources are public, the barrel that loads them all into one environment builds, and every theorem prints its own axiom profile. Nothing here asks you to trust a summary.

```
lake exe cache get
lake build
lake env lean scripts/PrintAxAnchorGround.lean   # expect [propext, Quot.sound] or leaner
```

Success looks like `Build completed successfully`, and an axiom print naming nothing beyond the standard trio. "Audited" below means printed by the module's `PrintAx` companion.

## Notes on the build

The toolchain is pinned in `lean-toolchain` (`leanprover/lean4:v4.36.0`) and the dependencies in `lake-manifest.json`. The axiom profiles are printed by the `PrintAx` companions:

```
lake env lean scripts/PrintAxAnchorGround.lean
lake env lean scripts/PrintAxPromoteGate.lean
lake env lean scripts/PrintAxReadings.lean
```

Every audited theorem prints `[propext, Quot.sound]` or leaner, or the standard trio where the substrate needs it: `propext`, `Classical.choice`, `Quot.sound`. No `sorryAx`.

The barrel is also what caught the one collision no single module could see: `Interpretation` and `RoundTrip` both declared `Tether.capstone_row` (one name, two referents), fixed by renaming `RoundTrip`'s to `Tether.nonvacuity_capstone_row` per its own docstring. Each module built clean alone; only loading both into one environment surfaced it.

Note on scope: `TetherCore` and `Interpretation` depend only on Mathlib. The semantic modules (`Seats`, `Habitat`, `PromoteGate`, `Readings`) also consume vendored corridor modules, which is why those sources are included here verbatim.

## What is verified

| module | what it certifies | figure |
| --- | --- | --- |
| `TetherCore` | the two-kind grammar (lockstep definitional by construction), the seven bonds plus negation, the closure with idempotence, the append-only transition, the per-slot residual | 13 |
| `AnchorGround` | the ground's refusal | 10 |
| `PromoteGate` | the promote gate, and the bypass-failure theorem proved rather than asserted | 6, 8 |
| `Seats` | the four roles as typed positions, with their exact absences | 10 |
| `Habitat` | the habitat as an inductive enumeration, never composed | 11 |
| `Readings` | the six readings in [Fig 14](#fig14)'s exact order, and the no-seventh rule | 14 |
| `Interpretation` | the two kinds of "same", distinguished in both directions | 12, 14 |
| the probes | `SeatsProbe`, `HabitatProbe`, `InterpretationProbe`, `FoldInsProbe`, `RoundTripProbe`, `RouteDiffProbe` | - |
| the later lane | `CorridorBridge`, `FoldIns`, `RoundTrip`, `RouteDiff`, `NegActionsFace`, `CryptomaniaChain`, `SeamDonTagM1` to `M3` | - |
| the closure | the ten vendored corridor modules the above consume | - |

The figure column maps each module to the figure it formalizes, and the numbers link to their bullets below. There is no per-row axiom column on purpose: the audited profiles are printed at build time by the `PrintAx` companions rather than stored in the sources, and every published profile is at the standard norm or leaner.

Each module's axiom profile is printed by its `PrintAx` companion in `scripts/`; the published profiles are at the standard norm or leaner.

## The layout

```
LeanReceipts/   the Lean sources
  TetherCore.lean        the grammar, the bonds, the closure, the record, the residual
  AnchorGround.lean      the ground's refusal
  PromoteGate.lean       the gate, with the bypass-failure theorem
  Seats.lean             the four roles as typed positions
  Habitat.lean          the habitat, enumerated never composed
  Readings.lean          the six readings, [Fig 14](#fig14)'s order
  Interpretation.lean    the two kinds of "same"
  CorridorBridge, RoundTrip, RouteDiff, FoldIns, NegActionsFace, CryptomaniaChain, SeamDonTag*
                         the later lane's modules
  *Probe.lean            the probes beside the semantic modules
  (the rest)             the vendored dependencies of the above, pulled in so the
                         import closure is complete
scripts/        the axiom-print companions (PrintAx*.lean)
figures/        the canonical SVG figures and their PNG renders
```

## The figures

`figures/` holds the canonical SVG set (Figures 1 to 14 plus the Operators and Symbols tables) and the PNG renders. Read the figures as one set applied at once, not as independent tips: where two figures seem to strain, re-census the actors, the currency and the anchor before changing the reading. Cite a figure as `Fig N`. See `figures/README.md` for the full usage rules, and the canonical text at [the tether repository's figures page](https://github.com/IsaiahN/tether/blob/general-agent/figures/README.md).

The figures come in two layers. The V4 slides in this folder are the presentation layer: a compressed, plain-first visual summary of the rules. The original long texts they were drawn from are the archival layer, kept verbatim in [`figures/FIGURES_TEXT_ARCHIVE_pre-V4.md`](figures/FIGURES_TEXT_ARCHIVE_pre-V4.md) (source commit `9d5e269d` in the tether repository), so nothing depends on git history alone. All 132 named rules from the archive are present in the slides (coverage audit in the tether repository); the compression is in examples, proofs-in-prose and citations, not in the rules. Where a slide and the archive disagree on a rule, the archive and the code outrank the slide. A human-readable companion restating the same rules in plain words, with blog-post concepts underscored at their figures, lives in the tether repository at `figures/FIGURES_TEXT_HUMAN_READABLE.md`; the technical text there remains canonical and this repository adds no rules of its own in that layer.

- <a name="fig1"></a>**Figure 1** - The Agent: How Structure Grows - [PNG](figures/png/Figure_01_The_Agent_Loop.png) | [SVG](figures/svg/Figure_01_The_Agent_Loop.svg)
- <a name="fig2"></a>**Figure 2** - The Ground - [PNG](figures/png/Figure_02_The_Ground.png) | [SVG](figures/svg/Figure_02_The_Ground.svg)
- <a name="fig3"></a>**Figure 3** - The Dependency Chain - [PNG](figures/png/Figure_03_The_Dependency_Chain.png) | [SVG](figures/svg/Figure_03_The_Dependency_Chain.svg)
- <a name="fig4"></a>**Figure 4** - The Membrane - [PNG](figures/png/Figure_04_The_Membrane.png) | [SVG](figures/svg/Figure_04_The_Membrane.svg)
- <a name="fig5"></a>**Figure 5** - The Mint Pipeline - [PNG](figures/png/Figure_05_The_Mint_Pipeline.png) | [SVG](figures/svg/Figure_05_The_Mint_Pipeline.svg)
- <a name="fig6"></a>**Figure 6** - Closure Reachability - [PNG](figures/png/Figure_06_Closure_and_Reachability.png) | [SVG](figures/svg/Figure_06_Closure_and_Reachability.svg)
- <a name="fig7"></a>**Figure 7** - The Room Chain - [PNG](figures/png/Figure_07_The_Room_Chain.png) | [SVG](figures/svg/Figure_07_The_Room_Chain.svg)
- <a name="fig8"></a>**Figure 8** - The Union Surplus - [PNG](figures/png/Figure_08_The_Union_Surplus.png) | [SVG](figures/svg/Figure_08_The_Union_Surplus.svg)
- <a name="fig9"></a>**Figure 9** - Leave, Arrive, Search - [PNG](figures/png/Figure_09_When_Composition_Stops_Working.png) | [SVG](figures/svg/Figure_09_When_Composition_Stops_Working.svg)
- <a name="fig10"></a>**Figure 10** - The Ground Maintainer - [PNG](figures/png/Figure_10_The_Ground_Maintainer.png) | [SVG](figures/svg/Figure_10_The_Ground_Maintainer.svg)
- <a name="fig11"></a>**Figure 11** - The Habitat - [PNG](figures/png/Figure_11_The_Habitat.png) | [SVG](figures/svg/Figure_11_The_Habitat.svg)
- <a name="fig12"></a>**Figure 12** - The Bond: How Composition Carries Meaning - [PNG](figures/png/Figure_12_The_Bond.png) | [SVG](figures/svg/Figure_12_The_Bond.svg)
- <a name="fig13"></a>**Figure 13** - The Minimum Viable Set: Six Terms, and What They Compose - [PNG](figures/png/Figure_13_The_Minimum_Viable_Set.png) | [SVG](figures/svg/Figure_13_The_Minimum_Viable_Set.svg)
- <a name="fig14"></a>**Figure 14** - The Readings and Projections (provisional) - [PNG](figures/png/Figure_14_The_Six_Readings.png) | [SVG](figures/svg/Figure_14_The_Six_Readings.svg)
- <a name="figop"></a>**Operators Table** - The Eight - [PNG](figures/png/Figure_15_Operators_Table.png) | [SVG](figures/svg/Figure_15_Operators_Table.svg)
- <a name="figsym"></a>**Symbols Table** - Symbols and Definitions - [PNG](figures/png/Figure_16_Symbols_Table.png) | [SVG](figures/svg/Figure_16_Symbols_Table.svg)


## The goals

1. **Put the framework's structural laws in a kernel.** The grammar, the bonds, the closure with idempotence, the append-only record, the per-slot residual, the refusing ground, and the promote gate. A metatheory cannot validate itself; the kernel is the outside.
2. **Ship the figures with the code.** A reader should be able to check a theorem against the figure it formalizes in the same repository.
3. **Keep the readings out.** The five-worlds profile, the decay chain and the one-way-function thesis are readings with grades and falsifiers. They are not certified here, and this repository does not claim them.

## The papers

- **This development:** *Every System, Every Level: The Tether's Barrier Theorem, Kernel-Verified*, v7: [10.5281/zenodo.25165171](https://doi.org/10.5281/zenodo.25165171) (the all-versions DOI [10.5281/zenodo.25133146](https://doi.org/10.5281/zenodo.25133146) resolves to the newest)
- **The corridor's technical lineage:** [10.5281/zenodo.25021289](https://doi.org/10.5281/zenodo.25021289)
- **The programme synthesis:** [10.5281/zenodo.25088894](https://doi.org/10.5281/zenodo.25088894)
- **The Puncture Clause:** [10.5281/zenodo.25106953](https://doi.org/10.5281/zenodo.25106953)
## The related repositories

- [**tether**](https://github.com/IsaiahN/tether): the framework's home. The figures, the docs and the architecture the whole line rests on. Its figures are the authority this repository answers to.
- [**watson-gpt**](https://github.com/IsaiahN/watson-gpt): WATSON, the engine that applies the framework. It settles questions with the Tether figures first and the world second, and it is the working face of the loop this repository formalizes.
- [**pathfinder**](https://github.com/IsaiahN/pathfinder): the human-validation benchmark for the metatheory. It ran WATSON across a large question set with a human-verification layer, which is how the framework's readings get tested at scale rather than one at a time.
- [**tether-lean**](https://github.com/IsaiahN/tether-lean): this repository. The kernel-checked core of the framework itself, kept apart from any application, so that a theorem about the Tether is never confused with a theorem about something built on it.

The connection is one-way by design: applications run *on* the Tether, and a theorem about an application is not a theorem about the framework, so this repository borrows nothing from any application's receipts.

## The writing

The framework's narrative layer. *Arrival of the Fittest* and *How Intelligence Actually Works* are the two reference write-ups the figures and the kernel answer to. Everything else applies the Tether to a domain, and that is where the readings with grades and falsifiers live. None of these is certified here: the kernel certifies the structure, not the readings.

**The framework (read these first)**

- [Arrival of the Fittest: The Tether Architecture](https://adventuresinml.substack.com/p/arrival-of-the-fittest-the-tether): the figures, the eight-step loop, the six-term substrate; the thing `tether-lean` formalizes.
- [How Intelligence Actually Works](https://adventuresinml.substack.com/p/how-intelligence-actually-works): projection and perception, provenance loss, the distinction and union horizons, libraries versus composers; the conceptual companion.

**Applied readings (the framework run on a domain)**

- [Decoding Tacit Knowledge: Why Context, Subtext, and Pretext Matter](https://adventuresinml.substack.com/p/decoding-tacit-knowledge-why-context): context, subtext and pretext; contact as the transfer channel; correction as subtext on the return trip (Figs 2, 4, 6, 8, 12).
- [How a Society of Agents Would Work](https://adventuresinml.substack.com/p/how-a-society-of-agents-would-work): multi-agent under the Tether: methods versus recordings, room versus commons, the ground maintainer, coherent drift (Figs 2, 4, 10, 11, 13).
- [The Recursive Self-Improvement Trap](https://adventuresinml.substack.com/p/the-recursive-self-improvement-trap): the origin story (Ouroboros, ARC, Ostrom) and the alignment argument, to tie to the ground and not to human preferences.
- [The Last Mile of Intelligence](https://adventuresinml.substack.com/p/the-last-mile-of-intelligence): the Friday-game window versus the seed; Moravec's paradox as a sorting of context, subtext and pretext; world models as windows.
- [They're Scanning Books When They Should Be Studying Nature](https://adventuresinml.substack.com/p/theyre-scanning-books-when-they-should): why a corpus is outputs and not a generator; sensory priors shape compression; the frontier is minting a new axis.
- [The Hard Problem is About Source](https://adventuresinml.substack.com/p/the-hard-problem-is-about-source): Chalmers' zombie argument as stipulation; the spectrometer and metamerism case; the hard problem is determining the source.
- [The Library of Babel: Locating the Book of Books](https://adventuresinml.substack.com/p/the-library-of-babel-locating-the): search, vocabulary bootstrapping, proximity; the composer and mint loop as a metaphor.

**Adjacent**

- [Arrangement: Some Assembly Required](https://adventuresinml.substack.com/p/arrangement-some-assembly-required): the arrangement thesis in full: intelligence as the ordering of a small core, the library as a parts bin rather than a lookup table, and the same act renamed in every trade (the cut, the plating, the composition, the structural edit, the playbook); the constructive half of the Taste piece.
- [Redefining What "Taste" Really Means](https://adventuresinml.substack.com/p/redefining-what-taste-really-means): the word taken apart: a tracking relationship on three dials, none of them possessions, which is why the published title says "Means" and not "Is".
## The boundary

The certified part of this repository is the **structure**, and it is complete in the figures' own sense: no system functions without the six, none is built from the others, and everything else is a composition across the two kinds ([Fig 13](#fig13)). The readings are graded readings with falsifiers, and the semantic layer's conventions are the author's decisions, recorded and fixed. What the kernel checks is that the statements follow from the definitions; what settles whether the definitions are the right ones is the ground, and the ground does not update.

**To dispute it:** open an [issue](https://github.com/IsaiahN/tether-lean/issues). A counterexample is the most useful thing anyone can send, and this repository is built to receive one.
