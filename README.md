# tether-lean

The kernel-checked development of the Tether's core, with the canonical figures beside it, in one repository a third party can check.

The Tether is a recursive, domain-agnostic, self-consistent metatheory that functions as a barrier theorem and applies to all known systems and entities on every level (stratum). Its two main write-ups are [How Intelligence Actually Works](https://adventuresinml.substack.com/p/how-intelligence-actually-works) and [The Tether Architecture](https://adventuresinml.substack.com/p/arrival-of-the-fittest-the-tether). In the figures' own words:

> "They are the compact statement of a recursive, domain-agnostic, self-consistent metatheory that functions as a barrier theorem and applies to all known systems and entities on every level (stratum)."

In plainer terms: it includes and excludes categorically at every level, so it narrows the shape of an answer without needing the answer in advance. It is built from six terms in two kinds, three states (space, time, energy) and three structures (spectrum, gradient, network), which compose in lockstep, never within a kind. Composition is recursive and lossy, the level decides what is irreducible, and there is no top and no bottom. What settles a question is the ground, not agreement among frames.

The figures are the authority. They outrank the code, the rulings and the docs, and where a summary and a figure disagree, the figure wins.

## The goals

1. **Put the framework's structural laws in a kernel.** The grammar, the bonds, the closure with idempotence, the append-only record, the per-slot residual, the refusing ground, and the promote gate. A metatheory cannot validate itself; the kernel is the outside.
2. **Ship the figures with the code.** A reader should be able to check a theorem against the figure it formalizes in the same repository.
3. **Keep the readings out.** The five-worlds profile, the decay chain and the one-way-function thesis are readings with grades and falsifiers. They are not certified here, and this repository does not claim them.

## The layout

```
LeanReceipts/   the Lean sources
  TetherCore.lean        the grammar, the bonds, the closure, the record, the residual
  AnchorGround.lean      the ground's refusal
  PromoteGate.lean       the gate, with the bypass-failure theorem
  Seats.lean             the four roles as typed positions
  Habitat.lean          the habitat, enumerated never composed
  Readings.lean          the six readings, Fig 14's order
  Interpretation.lean    the two kinds of "same"
  CorridorBridge, RoundTrip, RouteDiff, FoldIns, NegActionsFace, CryptomaniaChain, SeamDonTag*
                         the later lane's modules
  *Probe.lean            the probes beside the semantic modules
  (the rest)             the vendored dependencies of the above, pulled in so the
                         import closure is complete
scripts/        the axiom-print companions (PrintAx*.lean)
figures/        the canonical SVG figures and their PNG renders
```

## The related repositories

- [**tether**](https://github.com/IsaiahN/tether): the framework's home. The figures, the docs and the architecture the whole line rests on. Its figures are the authority this repository answers to.
- [**PvNP-Lean**](https://github.com/IsaiahN/PvNP-Lean): the record. Where the Tether is applied, the corridor is measured, and every claim is either kernel-paid or priced with its falsifier named. The ledger and the published papers live there.
- [**watson-gpt**](https://github.com/IsaiahN/watson-gpt): WATSON, the engine that applies the framework. It settles questions with the Tether figures first and the world second, and it is the working face of the loop this repository formalizes.
- [**pathfinder**](https://github.com/IsaiahN/pathfinder): the human-validation benchmark for the metatheory. It ran WATSON across a large question set with a human-verification layer, which is how the framework's readings get tested at scale rather than one at a time.
- [**tether-lean**](https://github.com/IsaiahN/tether-lean): this repository. The kernel-checked core of the framework itself, kept apart from any application, so that a theorem about the Tether is never confused with a theorem about something built on it.

The connection is one-way by design: the corridor (PvNP-Lean) runs *on* the Tether, and a theorem about an application is not a theorem about the framework, so this repository borrows nothing from the record's receipts.

## How to build

The toolchain is pinned in `lean-toolchain` (`leanprover/lean4:v4.36.0`) and the dependencies in `lake-manifest.json`.

```
lake exe cache get
lake build
```

Then check the axiom profiles:

```
lake env lean scripts/PrintAxAnchorGround.lean
lake env lean scripts/PrintAxPromoteGate.lean
lake env lean scripts/PrintAxReadings.lean
```

Every audited theorem prints `[propext, Quot.sound]` or leaner, or the standard trio where the substrate needs it. No `sorryAx`.

Note on scope: `TetherCore` and `Interpretation` depend only on Mathlib. The semantic modules (`Seats`, `Habitat`, `PromoteGate`, `Readings`) also consume the vendored corridor modules, which is why those five are included here verbatim.

## The figures

`figures/` holds the canonical SVG set (Figures 1 to 14 plus the Operators and Symbols tables) and the PNG renders. Read the figures as one set applied at once, not as independent tips: where two figures seem to strain, re-census the actors, the currency and the anchor before changing the reading. Cite a figure as `Fig N`. See `figures/README.md` for the full usage rules, and the canonical text at [the tether repository's figures page](https://github.com/IsaiahN/tether/blob/general-agent/figures/README.md).

## The papers

- **This development:** *Every System, Every Level: The Tether's Barrier Theorem, Kernel-Verified*, v4: [10.5281/zenodo.25161632](https://doi.org/10.5281/zenodo.25161632)
- **The corridor's technical lineage:** [10.5281/zenodo.25021289](https://doi.org/10.5281/zenodo.25021289)
- **The programme synthesis:** [10.5281/zenodo.25088894](https://doi.org/10.5281/zenodo.25088894)
- **The Puncture Clause:** [10.5281/zenodo.25106953](https://doi.org/10.5281/zenodo.25106953)
- **The record:** [github.com/IsaiahN/PvNP-Lean](https://github.com/IsaiahN/PvNP-Lean)

## The writing

- [Arrival of the Fittest: The Tether Architecture](https://adventuresinml.substack.com/p/arrival-of-the-fittest-the-tether)
- [How Intelligence Actually Works](https://adventuresinml.substack.com/p/how-intelligence-actually-works)
- [Decoding Tacit Knowledge: Why Context, Subtext, and Pretext Matter](https://adventuresinml.substack.com/p/decoding-tacit-knowledge-why-context)
- [The Recursive Self-Improvement Trap](https://adventuresinml.substack.com/p/the-recursive-self-improvement-trap)
- [How a Society of Agents Would Work](https://adventuresinml.substack.com/p/how-a-society-of-agents-would-work)
- [The Library of Babel: Locating the Book of Books](https://adventuresinml.substack.com/p/the-library-of-babel-locating-the)
- [They're Scanning Books When They Should Be Studying Nature](https://adventuresinml.substack.com/p/theyre-scanning-books-when-they-should)
- [The Hard Problem is About Source](https://adventuresinml.substack.com/p/the-hard-problem-is-about-source)
- [Arrangement: Some Assembly Required](https://adventuresinml.substack.com/p/arrangement-some-assembly-required)
- [Redefining What "Taste" Really Means](https://adventuresinml.substack.com/p/redefining-what-taste-really-means)
- [The Last Mile of Intelligence](https://adventuresinml.substack.com/p/the-last-mile-of-intelligence)

## The boundary

The certified part of this repository is the **structure**, and it is complete in the figures' own sense: no system functions without the six, none is built from the others, and everything else is a composition across the two kinds (Fig 13). The readings are graded readings with falsifiers, and the semantic layer's conventions are the author's decisions, recorded and fixed. What the kernel checks is that the statements follow from the definitions; what settles whether the definitions are the right ones is the ground, and the ground does not update.
