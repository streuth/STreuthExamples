// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let KoanProgress := Enum named: "KoanProgress" values: {
    "NotStarted",
    "InProgress",
    "Passed"
}

let KoanProgressStore := Object derive: "KoanProgressStore"

KoanProgressStore define: [
    field file of: (File or: nil)
    field statuses of: Map := Map new

    method inMemory of: {^KoanProgressStore} [
        self new
    ]

    method onFile: of: {^KoanProgressStore, File} [ progressFile |
        let store := self new
        store file: progressFile
        store load
        store
    ]

    method default of: {^KoanProgressStore} [
        let appData := File relativeToCurrentSource: "../../../../.streuth/app-data"
        appData isDirectory
            then: [self onFile: (appData child: "koan-progress.json")]
            else: [self inMemory]
    ]

    method statusFor: of: {^EnumValue, KoanLesson} [ lesson |
        self statusNamed: lesson id
    ]

    method statusNamed: of: {^EnumValue, String} [ lessonId |
        (statuses containsKey: lessonId)
            then: [statuses at: lessonId]
            else: [KoanProgress NotStarted]
    ]

    method record: of: {^KoanProgressStore, KoanResult} [ result |
        let current := self statusNamed: result lessonId
        let next := result passed
            then: [KoanProgress Passed]
            else: [
                (current == KoanProgress Passed)
                    then: [KoanProgress Passed]
                    else: [KoanProgress InProgress]
            ]
        statuses at: result lessonId value: next
        self save
        self
    ]

    method load of: {^KoanProgressStore} [
        statuses: Map new
        file isNil ifTrue: [^self]
        let progressFile of: File := file
        progressFile exists ifFalse: [^self]

        let saved := ((JsonParser onFile: progressFile) parse) rootObject
        (Map matches: saved) ifFalse: [
            self error: "Koan progress must be a JSON object"
        ]
        saved each: [ (lessonId statusName) |
            (String matches: lessonId) && [String matches: statusName] ifTrue: [
                (KoanProgress values detect: [ status | status name == statusName ])
                    each: [ status | statuses at: lessonId value: status ]
            ]
        ]
        self
    ]

    method save of: {^KoanProgressStore} [
        file isNil ifTrue: [^self]
        let progressFile of: File := file
        let saved := Map new
        statuses each: [ (lessonId status) |
            saved at: lessonId value: status name
        ]
        progressFile writeAtomically: ((JsonWriter create: saved) asJsonString)
        self
    ]
]
