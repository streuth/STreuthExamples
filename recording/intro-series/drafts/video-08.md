## Video 8 — Teach `visit:` to recognize a colour

**Length:** about two minutes. **Starting frame:** Open the [Guarded Visitor example](../../../examples/03_guarded_visitor/Main.st) in STreuthBrowser. Start with the three calls on lines 24–26 visible and Output clear. Use the example as written.

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:15 | Point to `visit:` in each of the three calls. Linger on `"hello"` and `"#3366CC"`. | “One message, three values. Ten is a number. These other two are both strings. How could this visitor recognize one of them as a colour?” |
| 0:15–0:35 | Show `method visit: of: Number` on line 6 and `method visit: of: String` on line 10. Then point to `hexColour` on line 15 and `of: {hexColour}` on line 19. | “Each definition says which arguments it accepts. The interesting one is here: `hexColour` is a regular expression. It matches a hash followed by exactly six hexadecimal digits. We can use that pattern itself as the guard for another `visit:` method.” |
| 0:35–0:50 | Click the **left gutter on line 20**, beside the `Hex colour:` print statement. Set a second breakpoint **on line 37**, beside `Reversed String fallback:`. Start Debug with **⌘⇧Return** on the default Mac keymap. If it pauses at the start of the file, press **⌘⇧C** to reach line 20. | “I’ve put a breakpoint inside each method I want to compare. When execution pauses, the highlighted line will tell us which method got the call.” |
| 0:50–1:10 | At **line 20**, point to the highlighted method body. Output already contains `Number: 10` and `String: hello`. At `debug>`, type **`p colour`** and press **Return**. | “Ten reached the Number method. ‘Hello’ reached the String method. For the third call, we’re inside the colour method. Let’s look at its argument. There it is: `#3366CC`.” |
| 1:10–1:35 | Before continuing, show lines 32–41. Point first to the pattern guard on line 32, then to `String` on line 36, then to the **same colour literal** on line 41. | “This second visitor accepts the same colour pattern and also accepts any String. Both guards match this value. But look at the order: this time the String method was installed last. Which body do you think we’ll land in?” |
| 1:35–1:50 | Press **⌘⇧C**. Pause on the highlight at **line 37**. At `debug>`, type **`p string`** and press **Return**. | “The String method. And here’s its argument: exactly the same `#3366CC`. On one object, STreuth tries the newest matching definition first. Reversing the order changed which method answered.” |
| 1:50–2:00 | Press **⌘⇧C** again to finish. Hold on the last two lines of Output together. | “So if I want colours handled specially, I install the general String fallback first and the colour guard afterward. The caller still just says `visit:`.” |

**Verified program output.** I ran the unmodified example against the checkout’s built runtime. These are its four printed lines, in order:

```text
Number: 10
String: hello
Hex colour: #3366CC
Reversed String fallback: #3366CC
```
