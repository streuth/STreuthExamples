let numbers := {10, 20, 12}
let total := 0
numbers each: [ _ |
    total: total + 1
]
total println
