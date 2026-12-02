## Video 7 — Give two objects the same behavior and different state

**Length:** about 90 seconds. **Opening line:** “I’m going to ask two objects the same question. They’ll give me the same answer. Then I’ll change one number in one object. What do you think the other object will say?”

**Starting frame:** Open `Main.st` in a one-file workset. Keep the editor and the `st>` REPL visible. Have this source ready so you can point to `self base + 2` while the answers appear below it.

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

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:18 | Deliver the opening line. Point to `Object derive: "AnswerSource"`, then to the two `AnswerSource new` lines at the bottom. | “`AnswerSource` is a prototype. We describe the behavior here once. Each time we send it `new`, we get a fresh object. I’ve named these two `first` and `second`.” |
| 0:18–0:33 | Point to `field base of: Number := 40`, then trace `self base + 2` from left to right. Choose **Run → Run Current File**. | “Each object starts with a field called `base`, set to forty. When an object receives `answer`, `self` means the object that received the message. So this reads *that object’s* base and adds two.” |
| 0:33–0:45 | Choose **View → Object Browser**, set the scope to **Workset**, select **AnswerSource** under **Objects**, and open **ST Methods**. Point to `answer`, then move to the main `st>` input. | “Here’s `answer` on the prototype. Both objects get their behavior from that definition. Let’s try it.” |

### At the REPL

Type each line at `st>` and press **Return**. Keep the same session running throughout.

| Exactly what you type | What you show and say |
|---|---|
| `first answer` | **42.** “Forty plus two. Now let’s ask the other object.” |
| `second answer` | **42.** “Same starting value, same calculation. Now I’ll change just the second object.” |
| `second base: 5` | Point to **`second`** and **`base:`** as you type. “Declaring the field gave us a reader, `base`, and a writer, `base:`. This sets the second object’s base to five.” |
| `first answer` | **Pause before Return.** “What should the *first* object say now?” Press Return. **42.** “Still forty-two. Its base is still forty.” |
| `second answer` | **7.** “Seven. Same `answer` method, but this time `self` is the second object. Its base is five.” |

**Closing shot:** Hold the last two calls on screen with `self base + 2` visible above them. **Say:** “That’s what the prototype lets us share: how to calculate an answer. Each object keeps the number it calculates with.”

**Recording check:** I ran the example and the setter sequence against the checkout’s built runtime. The four answers printed as `42.0`, `42.0`, `42.0`, and `7.0`. The Object Browser cues follow the desktop IDE’s guided tour. [Object Browser tour](../../../examples/16_guided_ide_tour/README.md)
