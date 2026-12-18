# MATH003 · First Steps with Lean 4

Open the directory containing this README and `lean-toolchain` in VS Code. Install the **Lean 4** extension and follow [the setup guide](https://lean-lang.org/install/). The first launch may download the specified Lean version. No Mathlib dependency is needed.

## Your first five minutes

1. Open `Examples.lean`. Place the cursor before and after the first `rfl` and watch the InfoView.
2. Copy that example into `Practice/Session01.lean`. Change 5 to 6, read the message and undo the change.
3. Work through the exercises in the book. In a practice file, remove the initial `-- ` only from the starter declaration you want to use. Keep the indentation and finish the proof below it. Some tasks start from a blank line.
4. Compare with the matching file in `Answers`. A difference in variable names is fine. Compare the statement and the steps.

## Sessions

| File in Practice and Answers | Topic | Course reference |
| --- | --- | --- |
| Session01.lean | Installation and diagnostics | Getting started |
| Session02.lean | Values, types and proofs | Getting started |
| Session03.lean | Reading a goal | Unit 1 §5 |
| Session04.lean | Implications | Unit 2 §6 |
| Session05.lean | Concrete decisions | Unit 3 §3 |
| Session06.lean | Case analysis | Unit 4 §3 |
| Session07.lean | Witnesses | Unit 4 §5 |
| Session08.lean | Induction | Unit 4 §6 |
| Session09.lean | A named theorem and final tasks | Synthesis |

## Checking your work

From this directory run `lake env lean Practice/Session03.lean` for a saved practice file. Substitute the session number you need. Check for warnings, unfinished proofs and declarations left entirely inside comments.

Run `lake build` to check the worked examples and all official solutions with Lean 4.24.0. Practice files are separate so that a half-written exercise will not interrupt this build. The informational output from commands such as `#check` and `#print` is expected.
