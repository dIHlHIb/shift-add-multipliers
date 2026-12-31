# How many additions do fixed DSP coefficients really need?

This is the second part of the experiment. The first part, in [`../width-bounds`](../width-bounds), asked a theoretical question. This part asks a practical one: for real coefficients that ship in real code, what is the smallest number of shift-and-add operations, and can we prove nothing smaller works?

[中文说明](README.zh-CN.md) · [5-page note (PDF)](paper/exact-shift-add-for-dsp.pdf)

## Arm's FFT tables

Arm's CMSIS-DSP library stores Q15 twiddle factors for FFT lengths 16 to 4096. Each position is a pair of constants that one input gets multiplied by. Across all nine tables there are 6,132 positions. After removing signs, powers of two and duplicates, they reduce to 2,044 distinct jobs.

Every one of those 2,044 now has a working circuit plus evidence that one fewer addition is impossible:

| Minimum additions | 0 | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Number of sets | 1 | 2 | 6 | 27 | 174 | 983 | 851 |

SPIRAL's Hcub generator still needs one extra addition on 59 of the 851 hardest sets. That holds even with 32 random seeds per set and unused gates removed.

The width question from part one turns out to be rare in practice. If you cap intermediate constants at the width of the targets, exactly one of the 2,044 sets gets worse, from 5 additions to 6. None of the 83 filter benchmarks below does.

## 83 filter benchmarks

These are the public instances used by a 2026 constraint-programming solver. All 83 now have matching upper and lower bounds. The last two to be settled are `VINOD03_26B`, which needs 18 additions, and `YEUNG04_40`, which needs 24. A public result table from the jMCM solver lists 20 and 28 for them. Eleven of the 83 values were already published in a 2023 SAT-MCM data deposit, so those are not new.

## Does it save chip area?

A little, sometimes. We picked all 29 six-addition pairs from the 128-point table in advance and synthesized them with the Nangate45 library. For each pair, we kept the same number of distinct sets of intermediate constants on both sides (7 to 31 per side, with Hcub starting from 32 seeds). Both sides used the same rewiring rules and mapping budget. Compared with these [rewired Hcub designs](MATCHED_HARDWARE.md), the six-addition search reduced total area by 4.4% in the standard flow and 4.3% in resyn2. The minimum-area designs used equal numbers of additions in 24 of 29 blocks in the standard flow and 26 of 29 in resyn2. Those blocks contributed most of the savings in each flow. Selecting separately for minimum delay gave about 1% higher median relative delay. The experiment changes the intermediate constants and the wiring together, so it cannot say how much each contributes. These are pre-layout estimates for these blocks only, not a whole FFT.

## What is proved, and how

- **Checked in Lean 4:**
  - every upper-bound circuit;
  - the general lemma that the finite modular search used for lower bounds cannot miss an integer circuit, whatever the intermediate widths;
  - a pruning rule used in the filter search.
- Two C++ searches independently rule out five additions for all 851 six-addition FFT sets. Two searches also establish the lower bounds for VINOD03_26B and YEUNG04_40. The other entries use counting arguments, closure checks or smaller modular searches, as detailed in the ledgers.
- A third implementation checked 25 FFT cases, including one deliberately chosen edge case. It checked neither filter lower bound. The integer circuits for both filters were independently replayed.

[EVIDENCE.md](EVIDENCE.md) describes the original evidence.

### Additional lower-bound proofs

Run `sh check-lower.sh` here with Lean 4.19.0. This checks the new files
and their dependencies one at a time. The additional proofs are
AI-generated, with no human review. Author dIHlHIb.

In [Lower.lean](proof/Lower.lean), `DSPLower.search_spec` proves both
directions of the equivalence between a Boolean search and `fitsMod`.
The algorithm tries every residue and every ordered pair of available
parents, allowing reuse, and every shift in the period. When the remaining
distinct missing targets fill all remaining slots, cardinality forces
the next label to be one of them. A negative search at period p > 1
modulo 2^p−1 rules out an unrestricted circuit by `mersenne_exclusion`.

`DSPLower.checker_spec` combines an upper circuit with a modular
exclusion, a count of distinct non-source targets, or a target-only cut.
For a cut the certificate grants a set of labels containing fewer than
all targets and the checker rules out every possible first exit. A
schedule with only as many slots as targets has no space for a helper.

The certificates below contain the actual targets and gate lists. Names
use the source bank and its zero-based index. Lean checks optimality of
these explicit entries. Matching them to the original bank positions and
upstream data is a separate transcription check.

* [FFTLower](proof/FFTLower.lean) covers 33 FFT sets by counting and modular exclusion.
* [SingleLower](proof/SingleLower.lean) excludes two gates for 101, 151
  and 201 using periods 7, 8 and 8. Together the FFT files cover all
  36 sets with costs zero through three.
* [FourLower](proof/FourLower.lean) covers 44 four-gate FFT pairs.
  Its shared certificate at period 17 lists the possible first labels
  and flags 81 forbidden target residues. [Early](proof/Early.lean)
  solves all gate orientations for the output and proves the check covers
  both parent orders, self-pairs and the full shift cycle. Neither target
  can occur at the source or in the first two gates. A third gate cannot
  produce two distinct residues.
* [FilterLower](proof/FilterLower.lean) and [LongLower](proof/LongLower.lean)
  cover 60 filter rows, all those with cost at most one above target count.

Together these files prove the minimum for 80 of the 2,044 FFT sets and
60 of the 83 filter rows. VINOD03_26B and YEUNG04_40 are not among them.

The general search proof concerns the Lean enumerator. It does not
verify the C++ programs, their negative logs, the remaining per-instance
lower bounds or the width-capped exclusion.

## Using it

```sh
python3 twiddle.py 32 11 --verilog      # exact products for one Arm table position, as Verilog
python3 certify.py --cp VINOD03_26B --period 23
./reproduce --quick                     # recheck the stored circuits
```

Ready-made Verilog for the 29 benchmarked blocks is in [`rtl/`](rtl/). The Lean project is in [`proof/`](proof/). Run `lake build` there with Lean 4.19.0.

OpenAI Codex chose the methods, wrote the code and drafted the note. Nobody with expertise in the field has reviewed it.

The quick check and Lean build run offline with the tools installed. The optional [filter source check](REPRODUCE.md) downloads two pinned tables. To use local copies, put `cp-benchmarks.csv` and `jmcm-benchmarks.csv` together and run `python3 -B src/benchmark_sources.py --from-dir DIR`.
