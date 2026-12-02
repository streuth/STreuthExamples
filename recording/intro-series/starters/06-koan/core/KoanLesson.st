// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let KoanPresentationKind := Enum named: "KoanPresentationKind" values: {
    "Text",
    "HTML",
    "SVG"
}

let KoanLesson := Object derive: "KoanLesson"

KoanLesson define: [
    field id of: String
    field displayNumber of: String := ""
    field title of: String
    field prompt of: String
    field hint of: String
    field explanation of: String := ""
    field explanationContent of: (Block on: HTMLDiv) := nil
    field starterBody of: String
    field attemptInput of: Object := nil
    field attemptInputName of: String := ""
    field usesAttemptInput of: Boolean := false
    field expected of: Object
    field acceptance of: (Block of: {Object, Object})
    field verificationCases of: List := List new
    field presentationKind of: KoanPresentationKind := KoanPresentationKind Text

    method build: of: {^KoanLesson, Block on: KoanLesson} [ configure |
        let lesson := self new
        configure callOn: lesson
        lesson
    ]

    method named: of: {^KoanLesson, String} [ value |
        self id: value
        self
    ]

    method more: of: {^KoanLesson, Block on: HTMLDiv} [ content |
        self explanationContent: content
        self
    ]

    method moreCodeMarkup: of: {^String, String} [ code |
        "<pre class=\"more-code\">" + code xml + "</pre>"
    ]

    method presentsHTML of: {^KoanLesson} [
        self presentationKind: KoanPresentationKind HTML
        self
    ]

    method presentsSVG of: {^KoanLesson} [
        self presentationKind: KoanPresentationKind SVG
        self
    ]

    method input: of: {^KoanLesson, Object} [ value |
        self attemptInput: value
        self usesAttemptInput: true
        self
    ]

    method inputNamed:value: of: {^KoanLesson, String, Object} [ name value |
        self attemptInputName: name
        self input: value
    ]

    method learnerSource of: {^String} [
"// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

// STREUTH KOAN PROMPT: \[prompt]
// STREUTH KOAN NUMBER: \[displayNumber]
let result := KoanRunner checkNamed: \"\[id]\" attempt: \[starterBody]

result reportText println
HTMLViewer show: (KoanPage render: result)
"
    ]

    method evaluate: of: {^Object, Block} [ attempt |
        usesAttemptInput
            then: [attempt value: attemptInput]
            else: [attempt value]
    ]

    method accepts: of: {^Boolean, Object} [ actual |
        acceptance value: actual with: expected
    ]

    method accepts:expected: of: {^Boolean, Object, Object} [ actual caseExpected |
        acceptance value: actual with: caseExpected
    ]
]
