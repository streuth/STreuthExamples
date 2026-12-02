// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let VisibleValueKoan := KoanLesson build: [
    named: "01-visible-value";
    title: "Make a value visible";
    prompt: "Change the returned String so the runner displays Hello, STreuth.";
    hint: "The final expression in a Block is its value.";
    starterBody: "[
    \"Hello, World.\"
]";
    expected: "Hello, STreuth.";
    acceptance: [ actual expected | actual == expected ]
]
