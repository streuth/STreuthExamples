## Video 5 — One filter, three possible answers

**Length:** about two minutes. **Opening line:** “Here are four temperature readings. How many are above thirty? Pick your answer, then let’s ask STreuth.”

### Starting frame

Have this `Main.st` ready in the editor with the ordinary `st>` REPL visible below. Keep all four readings on screen throughout. The threshold at the end of line 2 is the only code you’ll edit.

```streuth
let readings := {17, 21, 24, 31}
let hot := readings filter: [ temperature | temperature > 30 ]
```

**Point to `temperature > 30` and say:** “You’ve seen a block receive each item in a list. Here, `filter:` asks the block a yes-or-no question about each reading. It keeps the ones that answer true and gives us a `Result`. I’ve named that result `hot`. Let’s see what we can ask it.”

### 1. One match — leave the threshold at `30`

Choose **Run → Run Current File**, then click the `st>` input. Type each expression and press **Return**.

| Exactly what you type | Answer to point out | What you say |
|---|---|---|
| `hot isOne` | `true` | “First question: did we get exactly one match? Yes.” |
| `hot one` | `31` | “Now that we know there’s one, we can ask for that reading. Thirty-one.” |
| `hot asList` | A list containing `31` | “We can also ask for the matches as a list. Keep an eye on `asList`. We’ll ask that same question on every run.” |

### 2. No matches — change `> 30` to `> 31`

In the editor, replace **`30` with `31`**. Before running, point to the `31` in the list and the `>` in the block.

**Say:** “Thirty-one is our highest reading. Will it still qualify? The question says *greater than* thirty-one.” Pause for a beat, then **run the file again** so `hot` holds the new result. Click the REPL input.

| Exactly what you type | Answer to point out | What you say |
|---|---|---|
| `hot isNone` | `true` | “No reading passed. The Result can tell us that directly.” |
| `hot asList` | An empty list | “And here are all the matches: an empty list. Same message as before.” |

### 3. Many matches — change `> 31` to `> 20`

Replace **`31` in the comparison** with **`20`**, leaving the readings untouched. Hold on the source before running.

**Say:** “This time, predict which readings we’ll see, in order.” **Run the file again**, then return to the REPL.

| Exactly what you type | Answer to point out | What you say |
|---|---|---|
| `hot isMany` | `true` | “More than one reading passed.” |
| `hot asList` | A list containing `21`, `24`, `31`, in that order | “Twenty-one, twenty-four, thirty-one. The filter kept those three in their original order.” |

**Closing shot:** Leave the final list visible beneath the source and point back to `filter:`. **Say:** “We changed one number and got one match, no matches, and several matches. When my code needs exactly one reading, I can ask `isOne` before taking `one`. When I want all the matches, `asList` works every time.”

The four readings come from the collection-results example. This walkthrough uses `filter:` for all three runs so viewers can see what changing the threshold alone does. [Collection Results example](../../../examples/04_collection_results/Main.st) · [Result and filtering Koans](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L322)
