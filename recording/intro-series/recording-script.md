# STreuth recording script · Videos 0–10

Use the desktop Browser and the **default Mac keymap** throughout. **Run** means **Run → Run Current File**. **Debug** means **⌘⇧Return**. **Continue** means **⌘⇧C**. For REPL and debugger commands, type only the expression shown and press **Return**. The IDE supplies `st>`, `debug>`, or `frame#…>`.

Use disposable copies for the takes. Keep videos 0 and 1 in the same workspace. Start each later video with its own source ready and Output clear. Within a video, Output accumulates, so point to the newest result. Numbers such as `42.0` can be spoken as “forty-two.”

## Video 0 · Where does my program run? · 1 minute

**Starting frame.** Open [Hello Messages](../../examples/01_hello_messages/Main.st) with `Main.st` selected. Keep **Files**, the editor, **Output**, and the `st>` command input visible.

| Show or do | Say |
|---|---|
| Point to `Main.st` in **Files**, then to its editor tab. | “Welcome to STreuth. Let’s run a small program so you can see where everything happens. I’ve opened the first example, *Hello Messages*. Here’s its source file.” |
| Point to `let subject := "STreuth"` and the line immediately below it. | “These two lines give a name to the word ‘STreuth’ and use it in a greeting. Let’s see what they produce.” |
| Choose **Run → Run Current File**. Select **Output** if needed. Point to `Hello, STreuth.`, then back to `println` in the editor. | “There it is: ‘Hello, STreuth.’ This line printed it. The two lines underneath come from the rest of the file.” |
| Point to `st>`. Leave it empty. | “Down here is the interactive prompt, or REPL. After a program runs, we can ask it questions here. Let’s change the greeting, then find out what the program remembers.” |

## Video 1 · The program finishes. Keep talking to it. · 2 minutes

**Starting frame.** Keep `Main.st` open. Prepare the example’s [README](../../examples/01_hello_messages/README.md) in the **Markdown** preview, with **Expected output** in view. If needed, open the README, select **Markdown**, choose **View → Pin Markdown Preview**, then return to `Main.st`.

| Show or do | Say |
|---|---|
| With **Markdown** selected, choose **View → Presentation Layout**. Let the two panes settle. | “On the left is the program we can edit. On the right are the example notes, including the greeting the example expects.” |
| Highlight `subject` in its declaration, then `\[subject]` in the greeting. Point to `println`. | “`let` gives this string a name: `subject`. The backslash and brackets put its value into the greeting. Then we send the finished string a message, `println`, and it prints a line.” |
| Replace only `STreuth` inside the first pair of quotes with `Ada`. The first line now reads `let subject := "Ada"`. | “I’ll change the name to Ada. Look at the greeting line. I haven’t touched it. What do you expect it to print?” |
| **Run**. Toggle **View → Presentation Layout** off. Select **Output** and point to the **newest** `Hello, Ada.` | “There’s our answer. The same greeting line picked up the new value. Now let’s ask about the two names the program left us.” |

**At `st>`**, enter one line at a time.

| Type | What appears | Say |
|---|---|---|
| `subject` | `"Ada"` | “Ada. That’s the value from the run we just made.” |
| `answer` | `42.0` | “And `answer` is forty-two, just as we set it in the file.” |
| `answer + 1` | `43.0` | “Here’s a question the file never asked: what’s one more than `answer`?” |
| `answer` | `42.0` | “Still forty-two. We calculated a new value, and the original is still here.” |

Hold the last two results beneath `let answer := 42`.

## Video 2 · Pause before the repetition · 90 seconds

**Starting source.** Use a standalone `Main.st` in the normal IDE layout. Keep these as three separate lines.

```streuth
let word := "Koan"
let n := 2 + 1
(word repeat: n) println
```

| Show or do | Say |
|---|---|
| Point to `word repeat: n`, then trace back to the first two lines. | “Can you predict what this line will print? `word` holds the string ‘Koan’. The next line adds two and one and gives the result the name `n`.” |
| Trace line 3 from `word` through `println`. | “Read it from left to right: ask `word` to repeat itself `n` times. The colon belongs to `repeat:`. Then `println` prints the resulting string.” |
| Click the **left gutter beside line 3**, on the row `(word repeat: n) println`. Start **Debug**. At the initial line 1 pause, press **Continue** to reach line 3. | “I’ve put a breakpoint on the line that prints. When we stop here, the first two lines have finished.” |
| At `debug>`, type **`p n`**. Point to **`n = 3.0`**. | “At the debugger prompt, `p n` prints the value of `n`. It’s three. So when I continue, I expect one line with three copies of ‘Koan’, all joined together. Let’s see.” |
| Press **Continue**. Point to `KoanKoanKoan` in **Output**. | “There it is. `repeat:` made one string, and `println` printed it once.” |

## Video 3 · Give a block an argument · 90 seconds

**Starting source.** Keep the whole definition and `st>` visible together.

```streuth
let label := [ number |
    number > 5
        then: [ "large" ]
        else: [ "small" ]
]
```

| Show or do | Say |
|---|---|
| Point to the opening `[` and closing `]`, then to `number` before the vertical bar. | “The square brackets hold a piece of code called a block. This block takes one argument. The name before the bar is `number`. That’s what we’ll call the value we pass in.” |
| Point to `number > 5`, then move from `then:` to `else:`. | “Is the number greater than five? That gives us true or false. We send that Boolean one message with two parts: `then:` and `else:`. Each part takes a little block. True runs the first one. False runs the second. Only the chosen block runs.” |
| **Run** and move to `st>`. | “The file has given us `label`. Now let’s give it a number.” |

| Type at `st>` | Say before Return | Reveal |
|---|---|---|
| `label value: 9` | “`value:` runs the block with one argument. This time, `number` will be nine. Which branch do you expect?” | **`"large"`**. “Nine is greater than five, so we get the value of the first block.” |
| `label value: 3` | “Same block. This time I’ll give it three.” | **`"small"`**. “The comparison is false, so `else:` supplies our answer.” |
| `label value: 5` | “One last prediction. What happens at exactly five?” | **`"small"`**. Point to `>`. “Small again. That one character says *greater than*. We’ve checked both branches and the boundary.” |

## Video 4 · Turn a visit count into a sum · 2 minutes

**Starting source.** Preserve these line breaks so the update has its own breakpoint.

```streuth
let numbers := {10, 20, 12}
let total := 0
numbers each: [ _ |
    total: total + 1
]
total println
```

| Show or do | Say |
|---|---|
| **Run**. Point to **`3.0`** in Output, then to the three list items. | “`each:` runs this block once for every number. The underscore says we’re ignoring the number itself. We add one every time, so we’ve counted three visits.” |
| On line 3, replace `_` with `number`. On line 4, replace only `1` with `number`. The line now reads `total: total + number`. | “Let’s use the value we’re visiting. I’ll call it `number`. Now the expression on the right adds that number to the running total, and `total:` stores the new sum.” |
| Click the **gutter beside line 4**, `total: total + number`. Start **Debug**, then **Continue** from the initial pause to line 4. | “Each time we stop here, the block has received its next number and the addition is still about to happen.” |

At **each** stop, type **`p number`**, press Return, then **`p total`**, press Return. Say the prediction before pressing **Continue**.

| Stop | What appears | Say |
|---|---|---|
| First | `number = 10.0` and `total = 0.0` | “First number, ten. The total is still zero. This line will store ten. Let’s see whether it’s still there on the next visit.” |
| Second | `number = 20.0` and `total = 10.0` | “There’s the ten we stored. The block has a fresh argument, twenty, and the total from the previous visit. Ten plus twenty should leave us with thirty.” |
| Third | `number = 12.0` and `total = 30.0` | “Last number, twelve. We’ve brought thirty with us. That makes forty-two, and then we reach the print.” |

Press **Continue**. Hold on the newest **`42.0`**. “Three visits either way. Adding one counted them. Adding the block argument summed them.”

## Video 5 · One filter, three possible answers · 2 minutes

**Starting source.** Keep all four readings on screen. On each run, edit only the threshold at the end of line 2.

```streuth
let readings := {17, 21, 24, 31}
let hot := readings filter: [ temperature | temperature > 30 ]
```

**Say:** “Here are four temperature readings. How many are above thirty? `filter:` asks the block a yes-or-no question about each reading and keeps the ones that answer true. It gives us a `Result`. I’ve named it `hot`.”

**One match.** Leave the threshold at `30`. **Run**, then enter these at `st>`.

| Type | Show and say |
|---|---|
| `hot isOne` | **`true`**. “Did we get exactly one match? Yes.” |
| `hot one` | **`31.0`**. “Now we can ask for that reading. Thirty-one.” |
| `hot asList` | Point to **`size=1`** at the end of the List summary. “We can also ask for all the matches as a list. This one has one item.” |

**No matches.** Change `> 30` to **`> 31`**. Point to the `31` in the list. “Will the highest reading still qualify? The question says *greater than* thirty-one.” **Run** again.

| Type | Show and say |
|---|---|
| `hot isNone` | **`true`**. “No reading passed.” |
| `hot asList` | **`size=0`**. “Same `asList` message. This time the list is empty.” |

**Many matches.** Change only the comparison to **`> 20`**. “Predict which readings we’ll see, in order.” **Run** again.

| Type | Show and say |
|---|---|
| `hot isMany` | **`true`**. “More than one passed.” |
| `hot asList` | **`size=3`**. “Three matches. Let’s put their values on one line so we can see which readings survived.” |
| `hot asList join: ", "` | **`"21.0, 24.0, 31.0"`**. “Twenty-one, twenty-four, thirty-one. When I need exactly one reading, I can ask `isOne` before taking `one`. When I want all the matches, `asList` works every time.” |

## Video 6 · Right calculation, wrong list · 90 seconds

**Starting frame.** Open the Koan **24 — Pass filtered values to `map:`** with its starter visible. The result page also shows its internal ID, `12b-list-chain`. [Koan starter](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/12b_list_chain/Main.st)

| Show or do | Say |
|---|---|
| Point to `number > 0` on the `filter:` line, then `number * 2` on the `map:` line. **Run** the unchanged starter. | “Today we want to keep the positive numbers and double each one. `map:` applies this multiplication to every item it receives. Let’s see what the starter actually does.” |
| In the HTML report, point to **Given** `{-2, 3, 0, 1}`, then **Expected** `{6, 2}` on the right. | “Three and one are the positive inputs, so six and two are the doubles we expect.” |
| Point to **Output** `{-4, 6, 0, 2}` on the left. Pause on `-4` and `0`. | “Six and two are here. But where did minus four come from? We doubled minus two. In fact, we doubled *every* number in the original list. Which list did we ask `map:` to work on?” |
| Point to `selected` on the filter line. On the next line, select **only `numbers` immediately before `map:`**. | “The filter puts its Result in `selected`. Now read this line from the left: `numbers map:`. There’s our receiver. We saved the filtered result, then went straight back to the original list.” |
| Replace the selection with **`(selected asList)`**. Hold on the finished line below. | “We already know how to get the matches as a list. The parentheses make that list the receiver of `map:`. What should reach the multiplication now?” |
| **Run**. Point to **PASSED** and `{6, 2}` on both sides. | “Only three and one. The extra values told us where to look: the multiplication worked, so we looked at which list received the message.” |

The edited line should read:

```streuth
let doubled := (selected asList) map: [ number | number * 2 ]
```

## Video 7 · One method, two independent objects · 90 seconds

**Starting source.** Use `Main.st` in a one-file workset so you can find the method in the Object Browser.

```streuth
let AnswerSource := Object derive: "AnswerSource"

AnswerSource define: [
    field base of: Number := 40

    method answer [
        self base + 2
    ]
]

let first := AnswerSource new
let second := AnswerSource new
```

| Show or do | Say |
|---|---|
| Point to `Object derive: "AnswerSource"`, then the two `new` sends. | “I’m going to ask two objects the same question. `AnswerSource` is their prototype. We describe the behavior here once. Each time we send it `new`, we get a fresh object.” |
| Trace `field base of: Number := 40` and `self base + 2`. **Run**. | “Each object starts with its own `base`, set to forty. When an object receives `answer`, `self` means the object that received the message. The method reads that object’s base and adds two.” |
| Choose **View → Object Browser**. Select **Workset** scope, choose **AnswerSource** under **Objects**, then open **Methods**. Point to `answer`. | “Here’s `answer` on the prototype. Both objects get their behavior from this definition. Let’s try it.” |

| Type at `st>` | Show and say |
|---|---|
| `first answer` | **`42.0`**. “Forty plus two.” |
| `second answer` | **`42.0`**. “Same starting value, same calculation.” |
| `second base: 5` | **`5.0`**. “Declaring the field gave us a reader, `base`, and a writer, `base:`. I’ve changed the second object. What should the first one say now?” |
| `first answer` | **`42.0`**. “Still forty-two. Its base is still forty.” |
| `second answer` | **`7.0`**. “Seven. Same method, but this time `self` is the second object. They share how to calculate an answer. Each keeps the number it calculates with.” |

## Video 8 · Teach `visit:` to recognize a colour · 2 minutes

**Starting frame.** Open the unmodified [Guarded Visitor example](../../examples/03_guarded_visitor/Main.st). Start on lines 24–26 with Output clear.

| Show or do | Say |
|---|---|
| Point to `visit:` in all three calls. Linger on `"hello"` and `"#3366CC"`. | “One message, three values. Ten is a number. These other two are both strings. How could the visitor recognize one of them as a colour?” |
| Show `of: Number` on line 6, `of: String` on line 10, then `hexColour` on line 15 and `of: {hexColour}` on line 19. | “Each definition says which arguments it accepts. `hexColour` is a regular expression: a hash followed by exactly six hexadecimal digits. The pattern itself can be the guard for another `visit:` method.” |
| Set gutter breakpoints on **line 20**, the `Hex colour:` print, and **line 37**, the `Reversed String fallback:` print. Start **Debug**. **Continue** from the initial pause to line 20. | “I’ve put the breakpoints inside the methods. The highlighted body will tell us which one got the call.” |
| At line 20, point to `Number: 10` and `String: hello` already in Output. At `debug>`, type **`p colour`**. It shows `colour = "#3366CC"`. **Clear the line 20 marker while paused.** | “Ten reached the Number method. ‘Hello’ reached the String method. For this third call we’re inside the colour method, and there’s the exact value that got us here.” |
| Before continuing, show lines 32–41. Point to the pattern on line 32, `String` on line 36, and `"#3366CC"` on line 41. | “This second visitor installs the same two guards in the other order. Both accept this value. This time the String method was installed last. Which body do you think we’ll land in?” |
| Press **Continue**. At line 37, type **`p string`**. It shows `string = "#3366CC"`. **Clear the line 37 marker while paused**, then **Continue**. | “The String method, with exactly the same colour. On one object, STreuth tries the newest matching definition first. For a visitor that handles colours specially, I install the general String fallback first and the colour guard afterward.” |

Hold on the four printed lines:

```text
Number: 10
String: hello
Hex colour: #3366CC
Reversed String fallback: #3366CC
```

## Video 9 · Put angle brackets on a page · 90 seconds

**Starting source.** Select the **HTML** tab and **Rendered**, then turn on **View → Presentation Layout** so the page sits beside the source.

```streuth
let document := HTML new: "hello-html"
document body: [
    div: [ text: "Hello, STreuth." ]
]
let rendered := document render
HTMLViewer show: rendered
```

| Show or do | Say |
|---|---|
| **Run**. Point to `Hello, STreuth.` in the preview and the same words in the editor. | “Let’s turn a string into a page. `HTML new:` gives us a document. These next three lines say where the greeting belongs.” |
| Trace `body:`, `div:`, and `text:` from outside to inside. | “Inside the body, we add a `div`. Inside the `div`, we add text. Those square brackets are familiar blocks. Here, each builder block sends messages to the part of the page we’re building.” |
| Replace **only** `Hello, STreuth.` inside the quotes with **`<STreuth & friends>`**. Pause before running. | “I want the reader to see the angle brackets and the ampersand. I’ll type the words exactly as I want them to appear. The message is still `text:`. What do you expect to see?” |
| **Run**. Hold on the literal **`<STreuth & friends>`**. Switch the preview control from **Rendered** to **HTML**. | “There they are. Now let’s look at what the renderer actually gave the browser.” |
| Point to `&lt;STreuth &amp; friends&gt;` between the generated `<div>` tags. Switch back to **Rendered**. | “The `div` became a tag. Our less-than sign was written as `&lt;`, and the ampersand as `&amp;`. We supplied the reader’s words. The renderer handled how those characters are represented in HTML.” |

## Video 10 · Follow one click back into STreuth · 2 minutes

**Before the take.** Return to the normal IDE layout. Open the unmodified [HTML Actions and Forms example](../../examples/09_html_actions_and_forms/Main.st). Choose **Run → Debug Data → Verbose (call stack and transitions)**. Set a gutter breakpoint on **line 65**:

```streuth
self visitorName: (action fields at: "visitor-name")
```

Start **Debug**. **Continue** from the initial pause to let the form render. Begin the recording on the **Your name** field and **Say hello** button.

| Show or do | Say |
|---|---|
| Click **Your name**, type **`Ada`**, and pause with the pointer over **Say hello**. | “In our first video, a name in the program became a greeting on screen. This time the person using the program supplies the name. Let’s follow one click all the way back to the page.” |
| Click **Say hello**. Hold on line 65 and the status identifying the `save-name` action. Trace `action fields at: "visitor-name"`, then `self visitorName:`. | “The form sent an action called `save-name`. Read this line from the inside out. The action carries the form fields. `at:` asks for the field named `visitor-name`. The outer message stores its value on our application. We’re paused just before that write.” |
| In **Stack**, select the **`handleAction:`** frame. Click **Frame REPL**. At `frame#…>`, type **`action fields at: "visitor-name"`** and press Return. Hold on **`"Ada"`**. | “In the first video we asked about a name after the program finished. Here, `action` belongs to this particular call. We can ask it a question while the click is being handled. There’s Ada, straight from the form.” |
| **Clear the line 65 marker while still paused.** Point to `self show` on line 66, then press **Continue**. Return to **HTML → Rendered** if needed. Hold on **Hello, Ada!** and the field still containing Ada. | “Continue lets the application store the name. Then `self show` builds the page again. Now the greeting says ‘Hello, Ada!’ and the form remembers Ada too.” |
| Show `let app := self` on line 9, then `app visitorName` on line 27. | “Here’s how the name gets back onto the page. Before entering the builder, we give the application a local name, `app`. Inside the page, `app visitorName` still takes us straight to the object that owns the name.” |
| In the rendered form, **select Ada and replace it with `Lin`**. Click **Say hello**. End on **Hello, Lin!** | “One more time, all the way through. Lin. Say hello. The click delivers a value, the object remembers it, and the page reads it back. There’s our greeting.” |

The rehearsal exercised these sequences in an isolated desktop Browser with disposable sources, including the editor-to-REPL handoff, debugger inspections, Koan repair, rendered HTML, and both form submissions. The timings are pacing estimates; leave room for viewers to make each prediction before you reveal the result.
