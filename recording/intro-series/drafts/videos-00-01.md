## Video 0 — Your first minute in the STreuth IDE

**Length:** about 60 seconds. **Starting frame:** Open the `01_hello_messages` example in STreuthBrowser with `Main.st` selected. Keep **Files**, the editor, **Output**, and the `st>` command line visible. Use a fresh copy of the example for recording so you can repeat the edit in Video 1. [Example source](../../../examples/01_hello_messages/Main.st)

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:12 | Start with the IDE already on screen. Point to `Main.st` in **Files**, then to the same name on the editor tab. | “Welcome to STreuth. Let’s run a small program so you can see where everything happens. I’ve opened the first example, *Hello, messages*. Here’s its source file, `Main.st`.” |
| 0:12–0:25 | Point to `let subject := "STreuth"`, then to the greeting on the next line. Give viewers a moment to read both. | “These first two lines give a name to the word ‘STreuth’ and use it in a greeting. Let’s see what they produce.” |
| 0:25–0:42 | Choose **Run → Run Current File**. Select **Output** if needed. Point to `Hello, STreuth.` and then back to the source line ending in `println`. | “There it is: ‘Hello, STreuth.’ This line printed it. The two lines underneath come from the rest of the file.” |
| 0:42–1:00 | Point to the `st>` command line. Leave it empty. End with both the source and its output in frame. | “Down here, `st>` is the interactive prompt, or REPL. After a program runs, we can ask it questions here. In the next video we’ll change the greeting, then use this prompt to see what the program remembers.” |

## Video 1 — The program finishes. Keep talking to it.

**Length:** about 2½ minutes. **Before recording:** Make sure the example’s `README.md` is available in the **Markdown** preview. If needed, open `README.md`, select **Markdown**, choose **View → Pin Markdown Preview**, and return to `Main.st`. Frame the README’s **Expected output** beside the source. The distinction matters for this demo because the README will still say `Hello, STreuth.` after the program starts saying `Hello, Ada.` [Example README](../../../examples/01_hello_messages/README.md) · [IDE layout controls](https://github.com/streuth/STreuthBrowser/blob/main/doc/STreuth_IDE_notes.md#L118)

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:15 | With `Main.st` active and **Markdown** selected, choose **View → Presentation Layout**. Let the side-by-side view settle. | “Let’s put the program beside its example notes. On the left is the code we can edit. On the right is the greeting the example expects.” |
| 0:15–0:40 | Highlight `subject` in the declaration, then `\[subject]` inside the greeting. Finally point to `println`. | “`let` gives this string a name: `subject`. On the next line, the backslash and brackets put the value of `subject` into the greeting. Then we send that finished string a message, `println`, and it prints a line.” |
| 0:40–0:55 | Replace only `STreuth` inside the first pair of quotes with `Ada`. Leave the greeting line untouched. Pause with the edited source beside the original expected output. | “I’ll change the name to Ada. Look at the greeting line. I haven’t touched it. What do you expect it to print now?” |
| 0:55–1:15 | Choose **Run → Run Current File**. Toggle **View → Presentation Layout** off, then select **Output**. Hold on `Hello, Ada.` | “Let’s run it and come back to the workspace. There’s our answer: ‘Hello, Ada.’ The same line picked up the new value.” |
| 1:15–1:25 | Point once to `let answer := 42` in the editor. Move to the `st>` command line. | “The file gave us two names, `subject` and `answer`. The run is finished. Let’s see whether those names are still available.” |

**At the REPL**, type these lines one at a time. Press **Return** after each and pause on the result. The IDE supplies the `st>` prompt.

| Exactly what you type | Result to point out | What you say |
|---|---|---|
| `subject` | The string `Ada` | “Ada. That’s the value from the run we just made. I didn’t have to enter it again.” |
| `answer` | `42` | “And `answer` is forty-two, just as we set it in the file.” |
| `answer + 1` | `43` | “Here’s a question the file never asked: what’s one more than `answer`? Forty-three.” |
| `answer` | `42` | “And `answer` itself is still forty-two. We calculated a new value. We can try an idea here and leave the program as it was.” |

End with `answer + 1` and the final `answer` both visible in the REPL, and `let answer := 42` still visible in the editor.
