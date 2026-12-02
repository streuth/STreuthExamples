**Start with [Video 0 · Main.st](starters/00-ide/Main.st) in STreuthBrowser.** The [recording folder](starters) contains four disposable worksets. I ran all four starting files against the current runtime and left them at their opening state.

| Video | Starting file and frame | First spoken cue |
|---|---|---|
| **0 · Where does my program run?** | [Main.st](starters/00-ide/Main.st). Show **Files**, the editor, **Output**, and `st>`. Point to `Main.st` in Files, then to its editor tab. | “Welcome to STreuth. Let’s run a small program so you can see where everything happens. I’ve opened the first example, *Hello Messages*.” |
| **1 · The program finishes. Keep talking to it.** | For a continuous take, keep Video 0’s file open. For a retake, open the [fresh Main.st](starters/01-hello/Main.st). Both copies start with `"STreuth"`. Select the neighboring `README.md` in **Markdown**, pin the preview, return to `Main.st`, and enter **View → Presentation Layout** on camera. | “On the left is the program we can edit. On the right are the example notes, including the greeting the example expects.” |
| **2 · Pause before the repetition** | [Main.st](starters/02-repeat/Main.st). Use the normal layout with Output clear. Point to **line 3**, `(word repeat: n) println`. Leave the gutter clear so viewers see you set the breakpoint. | “Can you predict what this line will print? Let’s pause just before it runs and check our prediction.” |
| **3 · Give a block an argument** | [Main.st](starters/03-block/Main.st). Frame the whole five-line definition above `st>`. Point to `[ number \|` before running the file. | “The square brackets hold a piece of code called a block. This block takes one argument. The name before the bar is `number`.” |

**Start with [Video 4 · Main.st](starters/04-visits/Main.st).** All three disposable worksets are ready in the [recording folder](starters).

| Video | Starting frame | First cue |
|---|---|---|
| **4 · Turn a visit count into a sum** | Open [Main.st](starters/04-visits/Main.st) with the editor and Output visible. Leave the gutter clear for the first run. | “This program prints three. With two small edits, we can make it print forty-two. Let’s see what changes on each visit.” **Run**, then point to `3.0`. |
| **5 · One filter, three possible answers** | Open [Main.st](starters/05-readings/Main.st) with both source lines and `st>` visible. The threshold starts at `> 30`. | “Here are four temperature readings. How many are above thirty?” Pause, **Run**, then type `hot isOne` at `st>`. |
| **6 · Right calculation, wrong list** | Open [Main.st for Koan 24, *Pass filtered values to map:*](starters/06-koan/12b_list_chain/Main.st). The original `numbers map:` line is in place. | “We want to keep the positive numbers and double each one. Let’s see what the starter actually does.” **Run**, then point to Output `{-4, 6, 0, 2}` beside Expected `{6, 2}`. |

I ran all three starting files. For video 6, I also ran the one-line repair, confirmed it passed with `{6, 2}`, and restored the starter byte for byte. The recording Koan keeps progress in memory.

**Start with [Video 7 · Main.st](starters/07-objects/Main.st).** All four disposable worksets are ready in the [recording folder](starters).

| Video | Starting frame | First spoken cue |
|---|---|---|
| **7 · One method, two independent objects** | Open [Main.st](starters/07-objects/Main.st) in the normal layout. Keep `self base + 2`, the two `new` lines, and `st>` visible. Run on camera. | “I’m going to ask two objects the same question. They’ll give me the same answer. Then I’ll change one number in one object. What do you think the other object will say?” |
| **8 · Teach `visit:` to recognize a colour** | Open [Main.st at line 24](starters/08-visitor/Main.st#L24). Frame the three `visit:` calls with Output clear. Set the breakpoints on **20** and **37** later, on camera. | “One message, three values. Ten is a number. These other two are both strings. How could the visitor recognize one of them as a colour?” |
| **9 · Put angle brackets on a page** | Open [Main.st](starters/09-html/Main.st). Select **HTML → Rendered**, then **View → Presentation Layout**. The starting text is `Hello, STreuth.` Run it on camera before making the angle-bracket edit. | “Let’s turn a string into a page. `HTML new:` gives us a document. These next three lines say where the greeting belongs.” |
| **10 · Follow one click back into STreuth** | Open [Main.st at line 65](starters/10-form/Main.st#L65) in the normal layout. Before recording, choose **Run → Debug Data → Verbose**, set the gutter breakpoint on **65**, start **Debug**, and **Continue** from the initial pause. Begin the take on the empty **Your name** field and **Say hello** button. | “In our first video, a name in the program became a greeting on screen. This time the person using the program supplies the name. Let’s follow one click all the way back to the page.” |

I ran all four starting files. Both objects in video 7 initially answered `42.0`. Video 8 produced the four rehearsed dispatch lines. Video 9 rendered the plain greeting. Video 10 generated the form with an empty name and has its stylesheet beside `Main.st`. Verification used separate copies for probes, leaving the recording sources at their opening state.
