## Video 2 — Pause before the repetition

**Length:** about 90 seconds. **Opening line:** “Can you predict what this line will print? Let’s pause just before it runs and check our prediction.”

**Before recording:** Open a standalone `Main.st` in the normal IDE layout, with the editor, command input, and **Output** visible. Start with these three lines and empty Output. Line 3 is the only breakpoint you’ll need.

```streuth
let word := "Koan"
let n := 2 + 1
(word repeat: n) println
```

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:15 | Deliver the opening line with the pointer on line 3. Then point to `word` on line 1 and `2 + 1` on line 2. | “`word` holds the string `Koan`. The next line adds two and one and gives the result the name `n`.” |
| 0:15–0:28 | On line 3, trace `word repeat: n` from left to right, then point to `println` outside the parentheses. | “Read this from left to right: ask `word` to repeat itself `n` times. The colon belongs to the message `repeat:`. Then `println` prints the resulting string.” |
| 0:28–0:42 | **Click the breakpoint gutter in the left margin beside line 3**, on the row containing `(word repeat: n) println`. Hold for a beat so viewers can see the marker. | “I’ll put a breakpoint here, on the line that prints. I want the first two lines to finish so we can see what value this line is about to use.” |
| 0:42–0:55 | Start Debug with **⌘⇧Return** on the default Mac keymap. If Debug initially highlights line 1, press **⌘⇧C** to continue to the breakpoint. Wait until **line 3 is highlighted**. | “We’re paused here. `word` and `n` already have values, and the greeting hasn’t printed yet.” |
| 0:55–1:06 | Click the command input beside **`debug>`**. Type **`p n`** and press **Return**. Leave the resulting `3` visible alongside the highlighted line. | “At the debugger prompt, `p` means print the value of an expression. `p n` tells us that `n` is three.” |
| 1:06–1:18 | Point first to the `3`, then to `word repeat: n`. **Say the full prediction before pressing Continue.** | **“We’ve seen that `n` is three. So when I continue, I expect one line with three copies of ‘Koan’, all joined together. Let’s see.”** |
| 1:18–1:30 | Press **⌘⇧C** to Continue. Point to **`KoanKoanKoan`** in **Output**. Hold the final frame with line 3 still in view. | “There it is: `KoanKoanKoan`. `repeat:` made one string, and `println` printed it once.” |

**Recording cue:** Type the full `p n` at `debug>`. A bare `n` is the debugger’s **Step Over** command. [Debugger command reference](https://github.com/streuth/STreuthBrowser/blob/main/src/main/java/streuth/browser/STreuthBrowserApp.java#L2155)
