// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let DispatchDemoInput := Enum named: "DispatchDemoInput" values: {"Recheck"}
let machine := FSM new: "Dispatch example"
let Ready := machine stateNamed: "ready"
let allow := true

machine fsm: [
    inputType: DispatchDemoInput;
    initialState: Ready activateOnStart: false

    state: Ready do: [
        on: DispatchDemoInput Recheck when: [allow] next: self
    ]
]

let matched := machine inputWithResult: DispatchDemoInput Recheck
scope allow: false
let unmatched := machine inputWithResult: DispatchDemoInput Recheck
Object assert: matched left
Object assert: (TransitionProtocol matches: matched right)
Object assert: (unmatched left == false)
Object assert: (unmatched right == nil)
Object assert: (machine currentState == Ready)
"Matched: \[matched left]; selected transition has a guard: \[matched right hasCondition]" println
"Unmatched: \[unmatched left]; no transition: \[unmatched right == nil]" println
