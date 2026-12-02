let learnerAttempt := [ numbers |
    let selected := numbers filter: [ number | number > 0 ]
    let doubled := numbers map: [ number | number * 2 ]
    doubled asList
]
