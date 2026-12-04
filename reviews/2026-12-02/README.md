# STreuth review register · December 2, 2026

STreuth documentation © 2026 Mark Kimberly Howe, licensed under CC BY-SA 4.0.

This register tracks the work that still needs a decision or a hands-on check after it reaches the default branches. Mark can report a result using the ID below. Record the build or commit, platform, observation and date in the corresponding row. A failed check stays open with a link to the follow-up. When Mark accepts the result, commit the updated register and link any implementation or issue closed by that review.

## Repository handoffs

The repository records contain original commit IDs, test scope, retained alternatives and individual remaining checks. They supplement this register when reviewing a specific change.

| Repository | Published work and review record |
|---|---|
| STreuth (`master`) | [Runtime, debugger, performance experiments, Pair design and roadmap](https://github.com/streuth/STreuth/blob/master/doc/review-checkpoints/2026-12-02.md). The integrated runtime is `54dcf52`; the recovery and proposals checkpoint is `ff5f5cb`. |
| STreuthBrowser (`main`) | [Combined Browser checkpoint](https://github.com/streuth/STreuthBrowser/blob/main/doc/BROWSER_REVIEW_CHECKPOINT.md) and [design studies](https://github.com/streuth/STreuthBrowser/tree/main/doc/design). The feature and design checkpoint is `85455b0`; the packaging and draft Linux harness checkpoint is `04f47aa`. Compare the proposed validation table and opened-change view against the tested native windows. |
| STreuthWorkspace (`main`) | [Pair experiments and earlier Workspace checks](https://github.com/streuth/STreuthWorkspace/blob/main/CHECKPOINT_REVIEW.md), checkpoint `b693962`. TaskManager's live tracked revision 387 and ID registry already matched the default branch. |
| iSTreuth (`main`) | [Mobile checkpoint](https://github.com/streuth/iSTreuth/blob/main/REVIEW-CHECKPOINT.md), `b6b853f`. Includes core feature ports, focus work, Independent Counter and the separate historical Gluon prototype. |
| STreuthExamples (`main`) | [Intro video handoff](../../recording/intro-series/REVIEW.md), `ad80c95`, and the [unnumbered diff tutorial](../../examples/reviewing_changes/README.md), `1485114`. The guarded-visitor release branch has the same two lesson files as published `c02becd`. |

The [original step-by-step worksheet](walkthrough.html) preserves the walkthrough and expected results. Open the HTML locally to use its checkboxes. The register below records which checks have since passed.

## Next reviews for Mark

| ID | State | What to review | Acceptance check |
|---|---|---|---|
| UI | Open · design pass complete | Desktop rename and disk, Git and iPad comparison windows | At normal window size, identify the front window, each pane, the focused control, the selected file and any blocking line. Try a large refactor with long paths and mixed validation results. Find the reason for blocked approval, then expand diagnostics. Check in dark and light themes. |
| SAVE | Passed · live macOS review | Disk conflict recovery | In a disposable document, save 10, draft 24, then change disk to 99 externally. Save should show a dialog. Review the differences and deliberately save 24 over the reviewed 99. A further disk edit should be caught. Repeat from Save All with a different tab active. |
| KOAN | On hold until Mark has an uninterrupted session | Packaged desktop catalogue, lesson 35, tutorials and learner state | Copy the entire koans folder into a disposable workspace. Launch the catalogue, find 41 lessons with 14 followed by 16, save a draft in 08, and pass 35 using the SVG repair. Restart and check both states. Reset only the practice 35 and check that its earned pass persists. Run the ordinary guided IDE tour and find the nine tutorials. |
| HOSTS | On hold until Mark schedules the runners | Native Windows and Linux packaged lessons | Run all 41 offline starters and repairs from each packaged Browser, record versions and results, and check writable workspace isolation. The existing macOS run is [listed by lesson](offline-koan-macos.tsv). |
| IPAD | Reviewed · touch, App Mode repeated Return, and shortcuts passed | Preview scrolling and Logitech keyboard | Send the [touch](fixtures/PreviewScroll.st) and [keyboard](fixtures/PreviewScrollKeyboard.st) sources as separate practice Worksets. In split view and App Mode, tap the jump link, then activate the action twice. Verify counts 0 → 1 → 2 and stable scroll and focus. On the keyboard use plain Return twice without tapping between presses. Also check Cmd+S, Cmd+F, Cmd+G, Shift+Cmd+G and modifier handling. |
| NOTICES | Offline iPad check passed · distribution review open | Mobile offline Licenses screen and distribution decisions | The notices loaded offline, and Close returned to the same unsaved draft. Review the mobile repository's outstanding source-companion and distribution questions before a release. |
| PAIR | Open · experiment | Decision visualizer, shared route and FSM result history | Run inputs 4 and 6 for −92 and 112. Follow the true and false edges to shared at 10 and done at 20. Run the [dispatch example](fixtures/DispatchExample.st). Distinguish a matched self-transition from an unmatched input at the same state. In the chained history distinguish the second outcome's nil payload from the list-ending nil. |
| CORE | Open · semantics read-through | Inclusive slices, FSM result and separate runtime experiments | Try `{10, 20, 30, 40} from: 2 to: 4` and `from: 2 to: 2`, expecting three items and one item. Read the [dispatch example](fixtures/DispatchExample.st) on desktop or iSTreuth. Check the core repository handoff for experimental debugger and allocation paths before promoting any. |
| APP | Open · prototype | Independent Counter | Launch the sample directly in the simulator, tap twice for 0 → 1 → 2, terminate and reopen for 0. Confirm that it makes sense as a standalone app. |
| VIDEO | Parked for Mark | Intro series and rehearsal | Read the [recording handoff](../../recording/intro-series/REVIEW.md), rehearse the first two recordings in disposable workspaces, then decide the next slice. |
| IDEAS | Open · proposals | Find in Tree, iPad version and transfer feedback | Review the Browser and core roadmaps. Evaluate a finder on a collapsed folder, a distinct connection-versus-version message, and a visible indication that a returned Workset is ready to review on the Mac. |
| DEBUG | Open | Recursive Pair preview | Pause at the recursive fold. Inspect the rebuilt eight-leaf value, an independent closure and an intentionally over-budget expression. A historical shared-budget patch reproduces a failure. |
| PERF | Open · implementation choice | Runtime experiments | Review compact parameter and guard-dispatch alternatives against the published runtime. Compare allocation and CPU separately and assess the complexity of lexical writes, captures and Env lifetime before choosing a default. |
| EARLY | Open · known failure | Historical Pair evaluator | The early evaluator reproduces a Block guard failure at line 12. Inspect that callback and decide whether to repair it or retain it as a historical experiment. |
| TOOLS | Open | Workspace tool and catalogue experiments | Try TaskManager navigation and exit/recovery using a disposable store. Review packaged Linux Video Catalog startup, thumbnails and selection; check HTML demo forms in the IDE. |
| NATIVE | Open · engineering verification | Integrated native mobile profile | Run the Codename One gate and translated Core+ verifier on the same candidate, and record the test and probe counts. See the mobile checkpoint for earlier simulator coverage. |
| CATALOG | Open · engineering verification | Archived Browser Catalog harnesses | Refresh the three harnesses against current head and record the result; review thumbnail and timing evidence in the Browser checkpoint. |
| EMBED | Open · design | Task 100 and historical mobile experiments | Evaluate the standalone playground before choosing an embedding API. Review the Gluon spike as a historical alternative to the Codename One host. |

## UI review observations · December 2

On macOS, Mark reviewed the dark three-Workset rename proposal from STreuthBrowser
`04f47aa`. The pane boundaries stayed clear while tabbing between controls, and
Mark identified `html/Use.st` line 1 as the approval blocker.

In the dark 12-Workset proposal, Mark identified Partner metadata and Description
index as blockers and Export console as an existing failure. Mark suggested a
thin red outline around each blocking row to make it easier to spot across the
table. The outline is a design suggestion.

From the Partner metadata row, Mark found that the original run passed and
the renamed run failed at `PartnerImport.st:87` because `LegacyClip` did
not understand `fresh:`. He reached that diagnostic without scrolling through
other Worksets, but had to scroll inside Details to read most of it.

In Light, Description index stayed selected when Mark pressed Tab and the
blue focus outline moved to the next control. Mark identified that the run
passed before the rename and timed out after 30 seconds while indexing fixtures
afterward. The Details pane sizing issue and comparison-window checks remain open.

In the disk recovery mockup, Mark correctly predicted both outcomes from the
button labels. Choosing Editor and saving would write 24 to disk. Choosing Disk
and applying would put 99 in the editor with 99 still on disk. He left both
actions unclicked. Mark also found the “Save was blocked” banner very clear.
The subsequent live check is recorded below.

In the Git Workset diff mockup, Mark found the file dropdown obvious. With
HEAD selected for `html/Use.st`, he expected Apply to Editor to replace
`fresh:` with `old:` in that editor buffer only, preserving disk and staging.
He left Apply unclicked.

In the iPad return mockup, Mark identified the sent selector and argument
(`old: 2`), the returned edit (`fresh: 2`), and the Mac's changed value with
the original selector. He saw that Apply was disabled and attributed it to
the Mac edit. Both versions changed line 1 of `html/Use.st`. With Returned
iPad selected, Mark correctly read the proposed Mac editor line as
`Object assert: ((Base fresh: 2) == 12)`. This was a preview check.

## Live Save review · December 2

In LiveSaveReview, Main.st started at 10. With 24 in the editor and 99 on
disk, Save opened the conflict dialog and disk still held 99. Keep Editing
preserved the unsaved 24. Review Differences showed Disk 99 and Editor 24.
Mark clicked Save Editor Version to Disk and saw the editor marked saved.
An independent read confirmed 24 on disk.

With a new unsaved draft of 25, Mark opened a comparison against disk 99.
While it was open, disk changed to 100. Save Editor Version to Disk then
asked Mark to reopen the comparison. He still saw 25 in the editor, and an
independent read confirmed 100 on disk before reopening.

On the Apply retry, the editor held 26 and disk held 100. Mark selected Disk,
saw 100 in the preview, clicked “Apply 1 change to editor”, and saw 100 in
the main editor. An independent read found 100 still on disk. The editor's
saved/unsaved indicator was not reported.

With Other.st active and an unsaved Main.st draft of 101, Save All named
Main.st in the conflict dialog. Review Differences opened Main.st with Editor
101 and Disk 102. An independent read while the comparison was open confirmed
Main.st still contained 102 and Other.st still contained 1. Mark selected
Editor, saw `let size := 101` in the preview and clicked Save Editor Version
to Disk. A fresh read confirmed `let size := 101` in Main.st and
`let other := 1` in Other.st. This completes the live SAVE check.

Mark requested stronger contrast between Disk and Editor and clearer pane
boundaries. Put “The result matches your editor draft” beside “Preview or
edit result”, and put the disk-write explanation directly under the Save
button on the right. Visual acceptance remains open.

## Physical iPad review · December 3

Mark reported that `PreviewScrollTouch` passed in split view and App Mode,
including the fresh Run after returning to the workspace. The installed
build revision was not recorded.

Mark confirmed that Logitech Return worked with `PreviewScrollKeyboard` in
split view. In App Mode, Return initially took him back to the workspace.
Mark then confirmed that tapping Jump to action first let Return activate
the link. The Web Host focuses Back to Workspace on entry, and Mark could
not see a focus indicator during the check. Mark then reported that the
repeated Return check passed in App Mode. Back in the workspace, Mark
confirmed that Command-F opened Find and that Command-G and Shift-Command-G
moved to the next and previous matches for `advance`. Control-Command-G
left the current match in place as expected. Mark added the test comment
to the disposable Workset and confirmed that Command-S showed
“Saved iPad copy: Main.st”. This completes the shortcut checks. Split-view
Return was reported working; the two-press count and scroll behavior were
explicitly confirmed in App Mode.

With networking off, Mark confirmed the Software licenses screen loaded.
Closing it returned to the same disposable editor draft with the unsaved
comment intact. The source-companion and distribution decisions remain open.

## Hands-on checks already observed

These observations were made December 1 on the desktop comparison build and, for the return, a physical iPad. The dark file-picker screenshot was accepted for clarity. The wider visual review remains open under UI.

| Workflow | Evidence |
|---|---|
| Disk preview, Apply and Save | Disk 10, draft 14, proposed result 18. Apply placed 18 in the editor and disk stayed 10. Explicit Save wrote 18. |
| External edit protection | Disk changed from 18 to 99 while the editor held 24. Both stale Apply and Save were blocked. Disk remained 99 and the draft remained 24. |
| Git file and Workset | HEAD/index 10, disk 20, draft 30. The workset also showed Other at 1 → 2. Applying 40 updated only the selected editor. Save wrote 40 to Main. Both index entries stayed at 10 and 1. |
| Returned iPad Workset | Sent original 10, Mac draft 30, returned iPad 20. Close preserved 30. Apply put 20 in the editor and disk stayed 10 until Save. Receiving again from another Workset reopened the sent Workset by receipt and preserved the unrelated unsaved draft of 3. |
| Cross-Workset rename | Provider and two callers passed before and after. A same-line disk edit blocked approval and selected the HTML caller. After removing that overlap, the separate console comment staged and survived revalidation. Approval changed only editor buffers. Save All wrote the new selector, preserved the comment and both saved callers passed. |

The [unnumbered tutorial](../../examples/reviewing_changes/README.md) recreates the disk and Git checks. [The SVG repair for 35](fixtures/svg-repair.st) is a reference solution for a disposable lesson copy.
