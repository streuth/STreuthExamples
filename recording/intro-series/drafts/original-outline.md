# STreuth in ten short demos

Aim for **2–4 minutes per episode**. Keep the source and its result visible together. In each video, change one input or expression and rerun it so viewers can see which line caused the change.

### 1. Say hello to a value

**Demo beats.** Run `let subject := "STreuth"` followed by `"Hello, \[subject]." println`. Change the subject to `"Ada"` and watch the output become `Hello, Ada.` Then run `42 isInteger` in the REPL and get `true`.

**What it teaches.** `let` names a value, `\[…]` inserts a value into a String, and a word after a receiver sends it a message. Once viewers can read `println`, they can also read a question like `isInteger`. [Hello Messages example](../../../examples/01_hello_messages/Main.st)

### 2. Read a message with an argument

**Demo beats.** Evaluate `6 * 7` to get `42`. Then bind `let word := "Koan"` and run `word repeat: 3`. The result is `KoanKoanKoan`. Change `3` to `2` and one copy disappears.

**What it teaches.** Point to the receiver, message name, and argument in both expressions. `*` takes one argument. So does `repeat:`, and its colon shows where that argument goes. A named operation can read in the same left-to-right order as arithmetic. [Binary and keyword message Koans](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L19)

### 3. Give a Boolean two possible answers

**Demo beats.** Start with `[40 + 2]` in the REPL. Send it `value` to see `42`. Then define `let label := [number | number > 5 then: ["large"] else: ["small"]]`. Run `label value: 9`, then `label value: 3`. The same block produces `large` and `small`.

**What it teaches.** Brackets hold code for later. `value:` supplies a block argument, and `then:else:` is one message with two named parts. The Boolean evaluates only the chosen block. The choice can live in a named value and be reused with another input. [Block and Boolean choice Koans](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L69)

### 4. Turn a visit count into a sum

**Demo beats.** Show the List `{10, 20, 12}` and start `total` at zero. Run `numbers each: [ _ | total: total + 1 ]` and inspect `total`. It reads `3`. Change the block to `[ number | total: total + number ]` and rerun from zero. Now it reads `42`.

**What it teaches.** `{…}` holds values. `each:` supplies each value to a block, and `_` marks an argument the block ignores. `let total := 0` introduces the binding, while `total:` updates it from inside the block. The change from counting visits to adding values takes one line and no loop index. [List iteration Koan](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L285)

### 5. Ask a query how many answers it found

**Demo beats.** In the REPL, bind `let readings := {17, 21, 24, 31}` and run `let hot := readings filter: [ t | t > 30 ]`. Show `hot isOne` and then `hot one`, which yields `31`. Rerun the query with `t > 31`, then `t > 20`. Show `isNone` for the first result and `isMany` for the second. Finish by inspecting `asList` for each case.

**What it teaches.** A block can serve as a predicate. `filter:` returns a `Result` that can describe zero, one, or several matches. The caller can ask whether it found exactly one reading before extracting it, or use `asList` when it wants to handle every case uniformly. [Collection Results example](../../../examples/04_collection_results/Main.st) · [Result cardinality Koan](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L322)

### 6. Double only the numbers you meant to keep

**Demo beats.** Open the filter-and-map Koan with `{-2, 3, 0, 1}`. Inspect `selected asList` after filtering for positive numbers. It contains `{3, 1}`, yet the starter doubles all four inputs. Change the receiver of `map:` from `numbers` to `(selected asList)`. Run again to see `{6, 2}`. The all-nonpositive case yields `{}`.

**What it teaches.** `filter:` decides what survives. `map:` computes a new value for each survivor. Giving the intermediate `Result` a name makes the bug easy to locate on screen. The predicate and transformation can then change independently. [Filter-and-map Koan](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L377)

### 7. Give two objects the same behavior and different state

**Demo beats.** Start with `let AnswerSource := Object derive`. Inside `AnswerSource define: […]`, show `field base of: Number := 40` and `method answer [ self base + 2 ]`. Make two instances with `AnswerSource new`. Both answer `42`. Send `base: 5` to just the second, then ask both for `answer` again. The first still says `42`. The second says `7`.

**What it teaches.** `derive` creates a prototype, `new` gives each instance its own field state, and the field declaration supplies both `base` and `base:`. The two outputs make `self` concrete. One inherited method reads the state of whichever object received the message. [Field accessor and ordinary method Koans](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L421)

### 8. Teach `visit:` to recognize a colour

**Demo beats.** Run the Visitor example with its Number and String methods. `visitor visit: 10` prints `Number: 10`, and `visitor visit: "hello"` prints `String: hello`. Show the later `visit:` method guarded by a hex-colour regular expression. Now `visitor visit: "#3366CC"` prints `Hex colour: #3366CC`, while `"hello"` still reaches the String method. Finish with the example’s reversed declaration order and watch the same colour reach the broad String fallback.

**What it teaches.** `of:` can select a method by the value it accepts, down to a pattern within Strings. On the same object, matching candidates are tried newest first. A specialized case can be added in one place while every caller keeps sending `visit:`. [Guarded Visitor example](../../../examples/03_guarded_visitor/Main.st)

### 9. Put angle brackets on a page

**Demo beats.** Build a document with `HTML new: "hello-html"` and `document body: [ div: [ text: "Hello, STreuth." ] ]`. Render it. Replace the greeting with `"<STreuth & friends>"` and show the preview beside the generated HTML. The reader sees the literal angle brackets and ampersand. The source contains `&lt;STreuth &amp; friends&gt;`.

**What it teaches.** In these builder blocks the current receiver is the node being built. Nesting `div:` and `text:` makes the page structure visible in the code. Asking for a text node also lets the renderer handle escaping. [HTML builder and escaped-text Koans](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L575)

### 10. Make the page answer back

**Demo beats.** Run the live greeting example in STreuthBrowser. Enter `Ada`, click **Say hello**, and show `Hello, Ada!` in the page. Trace that one click through three expressions in the existing example. `action fields at: "visitor-name"` reads the submitted field, `self visitorName:` stores it, and `self show` renders the page again. Submit `Lin` and watch the greeting change to `Hello, Lin!`.

**What it teaches.** `HTMLViewer show:onAction:` connects a rendered document to a STreuth block. Highlight `let app := self` alongside `app visitorName` inside the form builder. The local name keeps the application object within reach while the builder works on the current HTML node. Blocks, messages, and prototype state now account for a complete interaction the viewer can follow from click to screen. [HTML Actions and Forms example](../../../examples/09_html_actions_and_forms/Main.st)
