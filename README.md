# mo-25053: almost-everywhere convergence of powers of a two-rotation average

The exact Lean statement and its complete proof are in [Mo25053Complete.lean](Mo25053Complete.lean), theorem `OMA.S_mo_25053.main`. The theorem classifies the pairs of circle rotations for which the ordinary iterates converge almost everywhere for every real-valued L^p observable, for each integer p >= 1.

## Reproduce the check

Use Lean 4.33.1 and the Mathlib revision pinned in the Lake manifest. With elan and Lake installed, run:

```sh
lake exe cache get
lake env lean -DautoImplicit=false -DrelaxedAutoImplicit=false -DwarningAsError=true Mo25053Complete.lean
```

The verified main theorem depends only on propext, Classical.choice, and Quot.sound. This is a local Lean verification; the Left to Solve submission CI has not been run.

The proof file's SHA-256 is 2881a482adc7d93f731550785fda95582bbef01e4ef04490a15766fbdc19bea5.

See [NOTICE.md](NOTICE.md), [ATLAS-LICENSE](ATLAS-LICENSE), and [Mathlib-LICENSE](Mathlib-LICENSE) for source attribution and the original third-party license texts. No separate license is assigned here to the newly written material.