// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let UnaryMessageKoan := KoanLesson build: [
    named: "02-unary-message";
    title: "Ask a Number for its successor";
    prompt: "Replace noop with one unary message that makes number display 42.";
    hint: "The Number message you need is inc.";
    starterBody: "[ number |
    number noop
]";
    explanation: "noop is an ordinary Object message that returns its receiver unchanged. It gives this Koan a valid, visible placeholder for the unary message you need. inc returns the successor; number itself is not changed.";
    inputNamed: "number" value: 41;
    expected: 42;
    acceptance: [ actual expected | actual == expected ]
]
