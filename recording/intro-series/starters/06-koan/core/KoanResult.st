// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let KoanResult := Object derive: "KoanResult"

KoanResult define: [
    field lesson of: KoanLesson
    field lessonId of: String
    field title of: String
    field passed of: Boolean
    field output of: String
    field expected of: String
    field diagnostic of: String
    field hint of: String
    field hasFailure of: Boolean := false
    field failureKind of: String := ""
    field failureMessage of: String := ""
    field failureSource of: String := ""
    field failureLine of: Number := 0
    field failureColumn of: Number := 0
    field presentationKind of: KoanPresentationKind := KoanPresentationKind Text
    field presentation of: String := ""

    method reportText of: {^String} [
        let status := passed then: ["PASS"] else: ["NOT YET"]
        let given := (lesson usesAttemptInput && [lesson attemptInputName isEmpty !])
            then: [
                "\nGiven: \[lesson attemptInputName] = \[KoanRunner displayTextFor: lesson attemptInput]"
            ]
            else: [""]
        let report := "\[status]  \[lessonId] — \[title]\[given]\nOutput: \[output]\n\[diagnostic]"
        passed
            then: [report]
            else: [report + "\nHint: " + hint]
    ]
]
