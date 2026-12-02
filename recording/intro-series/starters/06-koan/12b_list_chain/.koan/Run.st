// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let result := KoanRunner checkNamed: "12b-list-chain" attempt: learnerAttempt

result reportText println
HTMLViewer show: (KoanPage render: result)
