// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

Object method: "noop:" of: {^Self, Object} [ ignored | self ]

let KoanCase := Object derive: "KoanCase"

KoanCase define: [
    field label of: String
    field input of: Object
    field expected of: Object

    method named:input:expected: of: {
        ^KoanCase,
        String,
        Object,
        Object
    } [ label input expected |
        let testCase := KoanCase new
        testCase label: label
        testCase input: input
        testCase expected: expected
        testCase
    ]
]
