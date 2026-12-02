## Video 3 — Give a block an argument

**Length:** about 90 seconds. **Starting frame:** Use the normal STreuthBrowser layout with the editor and the `st>` prompt visible together. Have this short program ready in the editor so you can point to each part while you speak.

```streuth
let label := [ number |
    number > 5
        then: [ "large" ]
        else: [ "small" ]
]
```

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:12 | Start with the whole definition visible. Point to `label`. | “Let’s give this program two different numbers and see it make a choice. I’ve called that choice `label`.” |
| 0:12–0:30 | Highlight `[ number \|`, then point to the final `]`. Move back to `number`. | “The square brackets hold a piece of code called a *block*. This block takes one argument. The name before the vertical bar is `number`. When we run the block, that’s the name it gives to the value we pass in.” |
| 0:30–0:48 | Point to `number > 5`, then move the pointer from `then:` to `else:`. | “Is the number greater than five? That gives us true or false. We send that Boolean one message with two parts: `then:` and `else:`. Each part takes a little block. True runs the first block and gives us ‘large’. False runs the second and gives us ‘small’. Only the chosen block runs.” |
| 0:48–0:58 | Choose **Run → Run Current File**, then click the REPL command input. Keep the definition visible above it. | “Running the file gives us `label`. We haven’t given it a number yet. Let’s do that here.” |

**Exactly what to type in the REPL.** Press **Return** after each expression. Let each answer appear before your next sentence.

| Type at `st>` | What you say before Return | What you show and say afterward |
|---|---|---|
| `label value: 9` | “`value:` runs the block with one argument. This time, `number` will be nine. Which branch do you expect?” | **`"large"`**. Point from the result to `then: [ "large" ]`. “Nine is greater than five, so we got the value of this block.” |
| `label value: 3` | “Same block. This time I’ll give it three.” | **`"small"`**. Point to `else: [ "small" ]`. “The comparison is false, so the other block supplies the answer.” |
| `label value: 5` | “One last prediction. What happens at exactly five?” | **`"small"`**. Point to `>`. “Small again. Five is equal to five. That one character says *greater than*.” |

End with all three calls visible. **Closing line:** “We wrote the choice once. In the REPL we tried both branches and checked the boundary, all with the same block.” [Boolean choice and block argument Koans](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L69)

## Recording it with your own voice

**For this episode, I’d record the screen and your microphone together, with the definition already in the editor and the three REPL calls typed live.** The most useful moment is the pause after “What happens at exactly five?” You control that pause with the Return key. It also gives the viewer a moment to look back at `>` and make a prediction.

For the series, **yes, the interactions could be automated**. I’d use a **manually advanced sequence**: one key prepares `label value: 9` in the input and waits. You ask the question and press Return yourself. The next cue prepares `label value: 3`. That gives you repeatable takes while your voice sets the pace. The recorder I found in STreuthBrowser captures editor interactions for diagnostics. A presentation playback sequence would be a separate piece of tooling. [Existing interaction recorder](https://github.com/streuth/STreuthBrowser/blob/main/src/main/java/streuth/browser/KeyInteractionRecorder.java#L26)

If talking and pointing at the same time feels awkward, there’s a simpler two-pass option: **record the screen silently, then play it back and narrate it yourself in one real-time take**. Leave a few quiet seconds before each Return during capture. It’s easy to trim an extra beat afterward, and much harder to fit a good question into a result that’s already on screen.
