# Reviewing changes in STreuthBrowser

You have an unsaved edit. Which version will you keep, and when will it reach disk? In this tutorial you will try three operations on small STreuth files: compare a draft with disk, recover when someone edits the file outside Browser, and compare a two-file workset with Git.

## Set up a practice copy

Use a desktop STreuthBrowser with **File → Diff Buffer Against Disk** and **Git → Diff Current Workset**, plus Git and a shell (Terminal or Git Bash). From the STreuthExamples repository root, run the following in one terminal. Replace the quoted path with your own writable Browser workspace, the folder containing `src`.

```sh
review=$(sh examples/reviewing_changes/prepare-review.sh "/path/to/your/STreuthWorkspace")
printf '%s\n' "$review"
```

The printed path is a fresh practice folder. Keep this terminal open for the checks below. The setup creates two copies of `Main.st` with different variable names so you can tell them apart. Only `GitReview` has a Git repository. It starts with one local commit and two unstaged edits. To start over, run the setup again and use the newly printed folder.

In Browser, choose **File → Refresh File Tree**. Under **src**, expand the `diff-review.…` folder whose name matches the printed path.

## Follow one edit from preview to disk

1. Open **DiskReview → Main.st**. Change `let size := 10` to `let size := 14`. Leave the file unsaved and choose **File → Diff Buffer Against Disk**.
2. Find **Disk** (`10`) and **Editor** (`14`). The source buttons choose text for the proposed result. Choosing Disk here would put `10` *back into the editor* when you apply.
3. Expand **Preview or edit result**. In that box, change `14` to `18`. Click **Apply 1 change to editor**, then **Close**. The main editor should now read `let size := 18`. Predict what the next command will print.

   ```sh
   cat "$review/DiskReview/Main.st"
   ```

   Look for `let size := 10`. Apply delivered the preview to the editor. The comparison you just closed showed the sources as they were when you opened it.
4. With that tab active, choose **File → Save** and repeat the command. This time the file should contain `let size := 18`.

## Protect a draft when disk changes underneath it

1. In the same editor, change `18` to `24`, leave it unsaved, and reopen **Diff Buffer Against Disk**. While it shows Disk `18` and Editor `24`, run this from the same terminal to simulate an external edit in your practice copy.

   ```sh
   sed 's/let size := 18/let size := 99/' "$review/DiskReview/Main.st" > "$review/external.st" &&
     cat "$review/external.st" > "$review/DiskReview/Main.st"
   ```

2. In the **already-open** result preview, change `24` to `25` and try **Apply**. Browser should report that the file changed on disk. Close the comparison and check the editor: it should still hold `24`.
3. Try **File → Save**. Look for a changed-on-disk warning (some builds show it in the status bar). Run `cat "$review/DiskReview/Main.st"` again. Disk should still hold `99`.
4. Open a fresh disk comparison. Identify `99` on disk and `24` in the editor. For this exercise, keep the external edit: close the comparison, choose **File → Reload From Disk**, and confirm **Reload**. The main editor should now say `let size := 99`.

## Compare a workset with Git

In the file tree, right-click **GitReview** and choose **Open Workset**. Select its **Main.st** tab. This copy uses `amount`. In the terminal, change into the practice repository and inspect the three saved versions:

```sh
cd "$review/GitReview"
git show HEAD:Main.st
git show :Main.st
cat Main.st
```

**HEAD** is the last commit (`amount := 10`). **The index** is Git’s staging area, the content prepared for the next commit (also `10`). The working file on **disk** already contains `20`.

1. In Browser change `let amount := 20` to `let amount := 30` and leave it unsaved. Choose **Git → Diff Current File**. Which two values do you see? Expect HEAD `10` and Editor `30`. Close the comparison. The draft should still be `30`.
2. Choose **Git → Diff Current Workset**. Open the filename dropdown directly under the comparison title and switch between the two files. For `Main.st` the comparison reads `10 → 30`. For `Other.st` it reads `1 → 2`. One file has an unsaved draft. The other has an edit already on disk.
3. Select **Main.st** in the dropdown, expand **Preview or edit result**, and change `30` to `40` there. Click **Apply 1 change to editor** and **Close**. Confirm `40` in the main editor. Before saving, inspect both files:

   ```sh
   cat Main.st
   git show :Main.st
   cat Other.st
   git show :Other.st
   ```

4. Choose **File → Save** with **Main.st** active. Repeat those four commands. Compare your readings with the checkpoints below.

| Checkpoint | Main editor | Main on disk | Main in staging | Other on disk | Other in staging |
|---|---:|---:|---:|---:|---:|
| After Apply | 40 | 20 | 10 | 2 | 1 |
| After Save | 40 | 40 | 10 | 2 | 1 |

Finish with `git diff -- Main.st Other.st` to see both saved edits. Then run `git diff --cached`: it should print nothing, because the staging area still matches HEAD. You can now tell which action moved your change from the preview into the editor, and which one made it visible to Git as an unstaged edit.
