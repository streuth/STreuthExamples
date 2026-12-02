// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let learnerAttempt := [ color |
    let image := Svg width: 120 height: 80 draw: [
        circle: (60 -> 40)
            radius: 24
            fill: color
            stroke: BasicColors black
            width: 2
    ]
    image render
]
