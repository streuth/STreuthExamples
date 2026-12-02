// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let KoanProgressRecorder := Protocol new
KoanProgressRecorder requires: {"record:"}

let KoanAttemptOutcome := Object derive: "KoanAttemptOutcome"
KoanAttemptOutcome define: [
    field succeeded of: Boolean
    field value of: Object := nil
    field error of: (Error or: nil) := nil

    method capture: of: {^KoanAttemptOutcome, Block} [ evaluation |
        let pair := evaluation attempt
        let outcome := self new
        outcome succeeded: pair left
        pair left
            then: [outcome value: pair right]
            else: [outcome error: pair right]
        outcome
    ]
]

let KoanRunner := Object derive: "KoanRunner"

KoanRunner define: [
    field progressStore of: (KoanProgressRecorder or: nil) := nil

    method displayTextFor: of: {^String, Object} [ value |
        value asString
    ]

    method displayTextFor: of: {^String, String} [ value |
        value asStreuthLiteral
    ]

    method displayTextFor: of: {^String, Number} [ value |
        value isInteger
            then: [value asIntegerString]
            else: [value asString]
    ]

    method displayTextFor: of: {^String, Block} [ value |
        "a Block"
    ]

    method displayTextFor: of: {^String, Result} [ value |
        "a Result"
    ]

    method displayTextFor: of: {^String, List} [ value |
        let items := value map: [ item | self displayTextFor: item ]
        "{" + ((items asList) join: ", ") + "}"
    ]

    method expectedTextFor: of: {^String, Object} [ value |
        self displayTextFor: value
    ]

    method errorTextFor: of: {^String, Error} [ error |
        let location := error line > 0
            then: ["\nAt \[error source]:\[error line]:\[error column]"]
            else: [""]
        "\[error kind]: \[error message]\[location]"
    ]

    method checkNamed:attempt: of: {^KoanResult, String, Block} [ name attempt |
        let lesson := (FirstKoans detect: [ candidate | candidate id == name ]) one
        let result := self check: lesson attempt: attempt
        progressStore isNil ifFalse: [
            let recorder of: KoanProgressRecorder := progressStore
            recorder record: result
        ]
        result
    ]

    method check:attempt: of: {^KoanResult, KoanLesson, Block} [ lesson attempt |
        let attemptOutcome := KoanAttemptOutcome capture: [lesson evaluate: attempt]
        let actualText := attemptOutcome succeeded
            then: [self displayTextFor: attemptOutcome value]
            else: ["no value (evaluation stopped)"]
        let expectedText := self expectedTextFor: lesson expected
        let primaryPassed := attemptOutcome succeeded && [
            lesson accepts: attemptOutcome value
        ]
        let verificationFailures := List new
        let failure of: (Error or: nil) := attemptOutcome error
        attemptOutcome succeeded ifTrue: [
            lesson verificationCases each: [ testCase |
                let caseOutcome := KoanAttemptOutcome capture: [
                    attempt value: testCase input
                ]
                caseOutcome succeeded
                    then: [
                        (lesson accepts: caseOutcome value expected: testCase expected) ifFalse: [
                            let caseExpectedText := self expectedTextFor: testCase expected
                            let caseActualText := self displayTextFor: caseOutcome value
                            verificationFailures add:
                                "\[testCase label] expected \[caseExpectedText] but received \[caseActualText]"
                        ]
                    ]
                    else: [
                        failure isNil ifTrue: [failure: caseOutcome error]
                        verificationFailures add:
                            "\[testCase label] raised \[self errorTextFor: caseOutcome error]"
                    ]
            ]
        ]
        let passed := primaryPassed && [verificationFailures size == 0]
        let result := KoanResult new

        result lesson: lesson
        result lessonId: lesson id
        result title: lesson title
        result passed: passed
        result output: actualText
        result expected: expectedText
        result hint: lesson hint
        result hasFailure: (failure isNil !)
        failure isNil ifFalse: [
            result failureKind: failure kind
            result failureMessage: failure message
            result failureSource: failure source
            result failureLine: failure line
            result failureColumn: failure column
        ]
        result presentationKind: lesson presentationKind
        (attemptOutcome succeeded && [lesson presentationKind != KoanPresentationKind Text]) ifTrue: [
            result presentation: attemptOutcome value
        ]
        result diagnostic: (passed then: [
            "You produced the expected value."
        ] else: [
            attemptOutcome succeeded ! then: [
                self errorTextFor: failure
            ] else: [primaryPassed then: [
                "Verification case failed: " + verificationFailures first
            ] else: [
                "Expected: \[expectedText]\nReceived: \[actualText]"
            ]]
        ])
        result
    ]
]
