// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let PreviewScrollFixture := Object derive
PreviewScrollFixture define: [
    field count of: Number := 0
    method page [
        let before := "<!doctype html><h1>Scroll fixture top</h1><a href='#advance' onclick='document.getElementById(&quot;advance-link&quot;).focus();return false'>Jump to action</a><div style='height:1600px'></div><p id='advance'><a href='streuth-action:advance' id='advance-link'>Advance count "
        let after := "</a></p><div style='height:1500px'></div>"
        before + count asString + after
    ]
    method show [
        HTMLViewer show: (self page) onAction: [ action |
            self count: count + 1
            self show
        ]
    ]
]
PreviewScrollFixture new show
