#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3

#with-margin-notes(enabled:true)[
#h1(new-page:false)[Installing Lean and checking a first file]

Two plus three is five. We can check this by counting three steps from two. Our first task is to see the editor accept this equality, then watch what changes when we replace five by six.

#h2[What you are installing]

*Visual Studio Code* (VS Code) is the application in which you edit text. The *Lean 4 extension* connects the editor to Lean and displays information about the line under your cursor.

*Lean* checks the mathematics. A *toolchain* is a particular version of Lean and its tools. *Elan* selects the toolchain requested by a project. *Lake* organises a project and can check several files together. The setup guide helps install the tools.

#panel([Before you start])[
  Allow time for a download and several gigabytes of free space. Use an internet connection for the initial setup. This project uses the standard Lean library. You do not need Mathlib or a separate programming language.
]

#h2[Installing the editor]

Open #link("https://lean-lang.org/install/")[the official Lean installation page] and follow its VS Code link. Choose the download for your operating system.

- *Windows.* Run the VS Code installer. Open Visual Studio Code from the Start menu.
- *macOS.* Open the downloaded archive if necessary. Move Visual Studio Code to Applications and launch it.
- *Linux.* Use the package for your distribution. On Ubuntu, open the downloaded `.deb` with the software installer. On Fedora, use the `.rpm` package.

When the editor opens, find the Extensions icon on the left. You are ready for the next step.

#pagebreak(weak:true)
#h2[Connecting the editor to Lean]

+ In Extensions, search for `leanprover.lean4`. Select *Lean 4* from the Lean community and install it. You can also follow the extension link on the installation page.
+ Open the Lean setup guide from that page. If nothing opens, create a new text file in VS Code. Open the `∀` menu at the upper right and choose *Documentation*, then *Show Setup Guide*. Follow the prompts to install the required components.
+ Extract the accompanying ZIP archive. In VS Code choose *File → Open Folder* and select the extracted `MATH003-Lean` directory. You should see `lean-toolchain` and `lakefile.toml` directly inside it.
+ Open `Examples.lean`. Allow the project toolchain to download if prompted. Wait for processing to finish before interpreting messages.

#panel([Why open the folder?])[
  The file `lean-toolchain` requests Lean 4.24.0 for these examples. Opening a single file outside the folder can select a different version. The file `lakefile.toml` tells Lake which collections of files to check.
]

#h3[If you want to try one example immediately]

The #link("https://live.lean-lang.org/")[Lean Playground] accepts Lean text in a browser. Copy the first listing there if you are waiting for a download. Use the supplied local project for the exercises so that you can save your work and use the same toolchain.

If you later start a separate project, open the Command Palette with `Ctrl+Shift+P` on Windows or Linux, or `Cmd+Shift+P` on macOS. Search for `Lean 4: Project: Create Standalone Project`. The supplied folder is already a project.

#pagebreak(weak:true)
#h2[A controlled experiment]

Find the first example in `Examples.lean`. A line beginning with `--` is a comment. Lean ignores everything following those two dashes on that line. The printed line numbers belong to this book. Leave them out when typing.

#code-listing("1.1", title: "Checking a small equality", ```lean
example : 2 + 3 = 5 := by
  rfl
```)

Copy both lines into `Practice/Session01.lean`. Use two spaces before `rfl`. Save with `Ctrl+S` or `Cmd+S`. Lean checks the file as you edit. There is no separate Run button to press for a proof.

#code-line("1.1",1) announces a claim. The part between `:` and `:=` is the statement. The word `by` begins a sequence of proof instructions. #code-line("1.1",2) asks Lean to check that the two sides agree by computation. We will unpack that instruction in Session 2.

#h3[Where to look]

Click just before `rfl`. The *InfoView* is the panel showing information at your cursor. If it is hidden, use the Command Palette and search for `Lean 4` and `Infoview`. Choose the command to show or toggle it.

#panel([Before the instruction])[
  `⊢ 2 + 3 = 5`

  Read `⊢` as “the remaining task is”. You do not type it. Place the cursor just after `rfl`. The task has disappeared. Depending on cursor position, the panel may say `No goals`.
]

Change the 5 to 6. The same instruction now fails. Read the message near `rfl` and compare the two sides before changing anything else. Restore 5. A successful repair removes the error without weakening the original claim.

#pagebreak(weak:true)
#h2[Reading your first error message]

Return to the change from 5 to 6 in Code 1.1. Here is an extract from the terminal output for Lean 4.24.0. Your editor may lay it out differently. Read it from the bottom up on your first pass.

#panel([A message from Lean])[
  `Tactic` `rfl` `failed: The left-hand side`

  `  2 + 3`

  `is not definitionally equal to the right-hand side`

  `  6`

  `⊢ 2 + 3 = 6`
]

The last line repeats the *goal*. This is the claim still waiting for a proof. Check it against your intended statement. Did you actually mean to type 6?

The middle lines isolate the two expressions compared by the tactic. Reduce them on paper. The left becomes 5, the right stays 6. The first line names the instruction that could not finish the job. Here the error is in the claim, even though the editor may underline the proof instruction.

#h3[Understanding the location]

A terminal may print `Practice/Session01.lean:2:2` before the error. The two numbers locate a line and a column in the saved file. Adding a comment above the example changes its position. The printed numbers in this book always start at 1 within each listing.

#panel([Try a different error])[
  Restore 5. Change `rfl` to `rff`. The equality is now correct, but Lean cannot recognise the tactic name. Repair the spelling. If several messages appear after one edit, fix the first one and let the editor check again.
]

#pagebreak(weak:true)
#h2[When the editor seems silent]

A complete proof, an open task and a placeholder can look surprisingly similar at first. Try the following changes one at a time in your copy of Code 1.1.

- Delete `rfl`, leaving `by`. Lean has no instruction to finish the equality. Look for an incomplete proof or unsolved goal.
- Put `sorry` in its place. Lean allows work to continue by admitting the missing evidence. Look for a warning about `sorry`. You have not supplied a proof.
- Restore `rfl`. Check the entire declaration for warnings and errors. An empty goal display at one cursor position does not by itself certify a file.

#h3[Optional terminal check]

In VS Code select *Terminal → New Terminal*. A terminal accepts commands for the computer. Type each line below there, pressing Return after each one. Do not put these lines in a Lean file.

`lean --version`

`lake env lean Practice/Session01.lean`

The first prints the version. The second checks the saved file in the project environment. A file containing just the proof can succeed silently. If the command is missing, restart the editor after setup. If a file is missing, check the folder name and save the file. If downloading fails, return to the setup guide and check your connection.

#h2(numbered:false,outlined:false)[Exercises]

#block(breakable:false)[#prompt(link(<sol1.1>)[1.1])[Write a complete example for three plus four equals seven. Observe the goal before the final instruction.]] <task1.1>

#block(breakable:false)[#prompt(link(<sol1.2>)[1.2])[Keep the claim five plus one equals six fixed. Try an empty proof, then a placeholder, then finish the proof without warnings.]] <task1.2>

]
