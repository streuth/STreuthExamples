## Video 9 — Put angle brackets on a page

**Length:** about 90 seconds. **Opening line:** “I want the reader to see an actual less-than sign, an ampersand, and a greater-than sign. What do I type into STreuth, and what ends up in the HTML?”

**Starting frame:** Open this `Main.st` in STreuthBrowser. Select the **HTML** output tab, choose **Rendered**, then turn on **View → Presentation Layout**. Frame the editor beside the preview so viewers can keep their eyes on the same line throughout the edit.

```streuth
let document := HTML new: "hello-html"
document body: [
    div: [ text: "Hello, STreuth." ]
]
let rendered := document render
HTMLViewer show: rendered
```

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:18 | Give the opening line. Choose **Run → Run Current File**. Point to `Hello, STreuth.` in the preview, then to the same words in the editor. | “Let’s start with a plain greeting. `HTML new:` gives us a document. These next three lines say where the greeting belongs.” |
| 0:18–0:38 | Trace `body:`, `div:`, and `text:` with the pointer, moving inward one level at a time. | “Inside the body, we add a `div`. Inside that `div`, we add text. Those square brackets are the blocks we’ve been using. Here, each builder block sends its messages to the part of the page we’re building.” |
| 0:38–0:55 | Replace **only** `Hello, STreuth.` inside the quotes with `<STreuth & friends>`. Pause before running. | “I’ll type those three characters exactly as I want someone to read them. Notice the message is still `text:`. What should appear on the page?” |
| 0:55–1:10 | Run again. Hold on **`<STreuth & friends>`** in the rendered preview. Then switch the HTML pane from **Rendered** to **HTML**. | “There are the brackets and the ampersand. Now let’s look at the HTML that produced what we’re seeing.” |
| 1:10–1:30 | Point to `&lt;STreuth &amp; friends&gt;` between the generated `<div>` tags. Switch back to **Rendered** for the closing shot. | “The `div` became a tag. Our less-than sign became `&lt;`, and our ampersand became `&amp;`. `text:` let us write the reader’s words directly. The renderer took care of representing them in HTML.” |

**Verified:** I ran both versions against the current checkout’s runtime. The first generated `Hello, STreuth.` inside the `div`. The second generated exactly `&lt;STreuth &amp; friends&gt;`. I checked the Presentation Layout and Rendered/HTML controls against the Browser documentation. The visual sequence is a recording cue, not a desktop run I performed. [HTML Koans](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L639) · [Browser preview controls](https://github.com/streuth/STreuthBrowser/blob/main/doc/STreuth_IDE_notes.md#L118)

## Video 10 — Follow one click back into STreuth

**Length:** about two minutes. **Opening line:** “In our first video, a name in the program became a greeting on screen. This time, the person using the program gets to supply the name. Let’s follow one click all the way back to the page.”

**Before recording:** Open the unmodified *HTML Actions and Forms* example in the normal IDE layout. Under **Run → Debug Data**, select **Verbose (call stack and transitions)** so the handler frame will be available. Set a gutter breakpoint on **line 65**, beside `self visitorName: (action fields at: "visitor-name")`. Start Debug with **⌘⇧Return** on the default Mac keymap. If it pauses at startup, press **⌘⇧C** to let the form render. Begin the take with **Your name** and **Say hello** visible. [Example source and breakpoint](../../../examples/09_html_actions_and_forms/Main.st)

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:20 | Give the opening line. Click **Your name**, type `Ada`, and pause with the pointer over **Say hello**. Then click. | “I’ve typed Ada. When I click, the form sends an action called `save-name`. I’ve put a breakpoint where the application reads the submitted name.” |
| 0:20–0:40 | Hold on the highlighted line 65. Trace `action fields at: "visitor-name"` first, then `self visitorName:`. | “Read this from the inside out. The action carries the form fields. `at:` asks for the field named `visitor-name`. Then `visitorName:` stores that value on our greeting application. We’ve paused just before the write, so let’s inspect what actually arrived.” |
| 0:40–1:00 | In **Stack**, select the `handleAction:` frame and click **Frame REPL**. At the frame prompt, type `action fields at: "visitor-name"` and press **Return**. Hold on **Ada**. | “Back in Video 1, we asked about a name left by a completed program. Here, `action` is an argument to this particular method call. We can ask it a question while the click is being handled. There’s Ada, straight from the form.” |
| 1:00–1:20 | Point to **line 66**, `self show`. Press **⌘⇧C**. Select **HTML → Rendered** if needed. Hold on **Hello, Ada!** and the field still containing **Ada**. | “We’ve seen the incoming value. Continue lets the application store it, then `self show` builds the page again. Now the greeting says ‘Hello, Ada!’ and the form remembers Ada too.” |
| 1:20–1:40 | Show `let app := self` on **line 9**, then `app visitorName` on **line 27**, where the greeting is built. | “Here’s how the name gets back onto the page. Before entering the HTML builder, we give the application a local name, `app`. From inside the page, `app visitorName` still takes us straight to the object that owns the name.” |
| 1:40–2:00 | Click the line 65 gutter marker again to remove the breakpoint. In the form, **select `Ada` and replace it with `Lin`**. Click **Say hello**. End on **Hello, Lin!** | “One more time, all the way through. Lin. Say hello. The click delivers a value, the object remembers it, and the page reads it back. There’s our greeting.” |

**Verified:** I ran the unmodified example and confirmed its startup output. I then passed two `save-name` actions through its actual `handleAction:` method in sequence. The runtime stored `Ada` and then `Lin`, generated `<p>Hello, Ada!</p>` and `<p>Hello, Lin!</p>`, and put the corresponding name back in the form field each time. I checked the Browser’s **Frame REPL** implementation and handler line numbers in source. The physical button clicks and debugger stops were not exercised in a live desktop session. [Form example](../../../examples/09_html_actions_and_forms/Main.st) · [Frame REPL implementation](https://github.com/streuth/STreuthBrowser/blob/main/src/main/java/streuth/browser/STreuthBrowserApp.java#L12881)
