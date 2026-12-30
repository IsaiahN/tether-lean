# figures

The canonical Tether figures, SVG and PNG. They outrank everything else in this repository: the code, the rulings and the docs answer to them.

Two layers. The fourteen V4 slides are the presentation layer: a compressed, plain-first visual summary of the rules. The original long texts are the archival layer, kept verbatim in `FIGURES_TEXT_ARCHIVE_pre-V4.md` in this folder (source commit `9d5e269d` in the tether repository), so nothing depends on git history alone. All 132 named rules from the archive are present in the slides; the compression is in examples, proofs-in-prose and citations, not in the rules. Where a slide and the archive disagree on a rule, the archive and the code outrank the slide.

The full usage rules live at [the tether repository's figures page](https://github.com/IsaiahN/tether/blob/general-agent/figures/README.md). The short form:

1. **State the question in effect terms.** Name the actors, the currency and the anchor (Fig 4, Fig 10).
2. **Read the figures that bear, and quote them from the SVGs**, never from a summary.
3. **Derive the answer before concluding.** A figure that strains was aimed at another quantity.
4. **Check it against the ground.** Agreement between seats is one evidence pool, not a witness (Fig 2).
5. **Keep the lineage.** Record what was unreachable, what was imported, and what would reverse it.

The set is applied at once, not as independent tips. Where two figures seem to strain, re-census the actors, the currency and the anchor before changing the reading.

The figures are also what the Lean development in this repository answers to: each structural theorem in `LeanReceipts/` formalizes a law that a figure states, and the mapping is by figure number, not by name.

`Fig N :line` citations refer to the canonical text extraction at [the tether repository](https://github.com/IsaiahN/tether/blob/general-agent/docs/01-FOUNDATIONS/03-FIGURES_TEXT.md).
