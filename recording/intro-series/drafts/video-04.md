## Video 4 — Same block, running total

**Length:** about two minutes. **Opening line:** “This program prints three. With two small edits, we can make it print forty-two. Let’s see what changes on each visit.”

### Starting frame

Have this standalone `Main.st` open in STreuthBrowser’s normal layout, with the editor, **Output**, and command input visible. Keep the update on its own line so it has its own breakpoint. This is the [List iteration Koan](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L285) adapted to print its result.

```streuth
let numbers := {10, 20, 12}
let total := 0
numbers each: [ _ |
    total: total + 1
]
total println
```

### Record the edit

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:20 | Choose **Run → Run Current File**. Hold on `3` in Output. Point to the three items, then to `each:`. | “`each:` runs this block once for every number in the list. The underscore says we’re ignoring the number itself. We add one every time, so what we’ve counted is visits.” |
| 0:20–0:35 | On line 3, replace `_` with `number`. On line 4, replace **only** the `1` with `number`, leaving `total: total + number`. | “Let’s use the value we’re visiting. I’ll name the block argument `number`. Now, instead of adding one, I’ll add `number`. The expression on the right calculates the new sum. `total:` stores it.” |
| 0:35–0:48 | **Click the left gutter beside line 4**, exactly alongside `total: total + number`. Let the breakpoint marker appear. Start Debug with **⌘⇧Return** on the default Mac keymap. If it pauses at the start of the file, press **⌘⇧C** to reach line 4. | “I’m putting the breakpoint inside the block, on the update itself. Each time we stop here, the block has received its next number, and this addition is still about to happen.” |

### Record the three visits

At **each** stop, keep line 4 visible. Click the `debug>` command input, type `p number` and press **Return**, then type `p total` and press **Return**. These commands print the two values while execution stays paused. Use **⌘⇧C** for Continue after each prediction.

| Stop | What the debugger shows | What you say **before** Continue |
|---|---|---|
| **First visit** | `p number` → **10** · `p total` → **0** | “The first number is ten. The total is still zero because we’ve stopped *before* the update. When I continue, this line will store ten. Let’s see whether ten is still there on the next visit.” |
| **Second visit** | `p number` → **20** · `p total` → **10** | “There’s the ten we stored. `number` has changed to twenty, but `total` was defined outside the block, so it carries over. Ten plus twenty should leave us with thirty.” |
| **Third visit** | `p number` → **12** · `p total` → **30** | “Last number: twelve. We’ve brought thirty with us. One more addition makes forty-two. That’s the end of the list, so this time Continue should take us all the way to the print.” |

**Closing shot:** Press **⌘⇧C** and point to the new `42` in **Output**, then to `total println` just below the closing bracket.

**Closing line:** “Three visits either way. Adding one counted them. Adding the block argument summed them. And we saw exactly where the running total lived between visits.”
