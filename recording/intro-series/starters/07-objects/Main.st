let AnswerSource := Object derive: "AnswerSource"

AnswerSource define: [
    field base of: Number := 40

    method answer [
        self base + 2
    ]
]

let first := AnswerSource new
let second := AnswerSource new
