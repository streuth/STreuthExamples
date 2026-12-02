## Video 6 — Right calculation, wrong list

**Length:** about 90 seconds. **Starting frame:** In STreuthBrowser, open **12b — Pass filtered values to map:** with the starter visible. Keep the editor and the Koan result page large enough that viewers can compare a line of code with its output. [Koan starter](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/12b_list_chain/Main.st)

| Time | What you show or do | What you say |
|---|---|---|
| 0:00–0:15 | Point to `number > 0` on the `filter:` line, then `number * 2` on the `map:` line. Leave the code untouched. | “Last time we used `filter:` to keep the readings we wanted. Today we want to keep the positive numbers and double each one. That’s what `map:` does here: it applies this multiplication to every item it receives. Let’s run the starter.” |
| 0:15–0:30 | Choose **Run → Run Current File**. When **NOT YET** appears, point to **Expected** first. Trace `6` and `2` back to `3` and `1` in the input `{-2, 3, 0, 1}`. | “We expected six and two. That makes sense: three and one are the two positive inputs, and these are their doubles. Now look at what we actually got.” |
| 0:30–0:48 | Point to the four values under **Output** in order: `-4`, `6`, `0`, `2`. Pause on `-4` and `0`. | “Six and two are both here. But minus four is here too, and so is zero. Where did minus four come from? We doubled minus two. In fact, we doubled *every* number in the original list. Which list did we ask `map:` to work on?” |
| 0:48–1:05 | In the editor, point to `selected` on the first line inside the block. Then select **only `numbers` immediately before `map:`** on the next line. | “The filter puts its Result in `selected`. Now read the next line from the left: `numbers map:`. There’s the receiver. We saved the filtered result, then went straight back to the original list.” |
| 1:05–1:18 | Type **`(selected asList)`** over the selected word. Keep the edited line in frame before running. | “Last time we used `asList` to get the matches. The parentheses give that list to `map:` as its receiver. We’re still doubling by two. This time, only three and one reach the multiplication.” |
| 1:18–1:30 | Choose **Run → Run Current File** again. Hold on **PASSED** and the matching Output and Expected values. | “Six and two. The Koan also tried an input with no positive numbers and another with different positives. All three cases passed with the same edit.” |

**Exact edit for the recording:** On the `let doubled` line, replace `numbers` with `(selected asList)`. The finished line reads:

```streuth
let doubled := (selected asList) map: [ number | number * 2 ]
```

**Closing shot:** Leave that line beside the passing result. **Say:** “The extra values told us where to look. Every input had been doubled correctly, so the question was *which list received the message?*” [Koan inputs and verification cases](https://github.com/streuth/STreuthWorkspace/blob/main/src/projects/koans/lessons/FirstKoans.st#L375)
