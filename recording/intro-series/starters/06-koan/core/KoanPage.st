// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let KoanPage := Object derive: "KoanPage"

KoanPage define: [
    method render: of: {^String, KoanResult} [ result |
        self render: result lesson result: result
    ]

    method render:result: of: {^String, KoanLesson, KoanResult} [ lesson result |
        let statusText := result passed then: ["PASSED"] else: ["NOT YET"]
        let statusClass := result passed then: ["status passed"] else: ["status not-yet"]
        let document := HTML new: lesson id

        document
            head: [
                title: (lesson title + " — STreuth Koan");
                charset: "utf-8";
                viewport: "width=device-width, initial-scale=1";
                styleName: "body" list: {
                    "margin: 0",
                    "background: #f5f3ee",
                    "color: #25231f",
                    "font-family: system-ui, sans-serif"
                };
                styleName: "main" list: {
                    "max-width: 48rem",
                    "margin: 0 auto",
                    "padding: 3rem 1.5rem"
                };
                styleName: ".koan" list: {
                    "background: #fff",
                    "border: 1px solid #d9d3c7",
                    "border-radius: 0.8rem",
                    "box-shadow: 0 0.5rem 2rem rgba(37, 35, 31, 0.08)",
                    "padding: 2rem"
                };
                styleName: ".eyebrow" list: {
                    "color: #625b50",
                    "font-size: 0.8rem",
                    "font-weight: 700",
                    "letter-spacing: 0.08em",
                    "text-transform: uppercase"
                };
                styleName: ".status" list: {
                    "border-radius: 999px",
                    "display: inline-block",
                    "font-size: 0.8rem",
                    "font-weight: 800",
                    "margin: 0.5rem 0 1.5rem",
                    "padding: 0.35rem 0.7rem"
                };
                styleName: ".status.not-yet" list: {
                    "background: #fff0cc",
                    "color: #725000"
                };
                styleName: ".status.passed" list: {
                    "background: #dff4e5",
                    "color: #185c2b"
                };
                styleName: ".result" list: {
                    "background: #f7f7f5",
                    "border-left: 0.3rem solid #777064",
                    "padding: 1rem"
                };
                styleName: ".given" list: {
                    "background: #edf5ff",
                    "border-left: 0.3rem solid #2563eb",
                    "color: #1e3a5f",
                    "font-family: ui-monospace, monospace",
                    "margin: 1rem 0",
                    "padding: 0.75rem 1rem"
                };
                styleName: ".diagnostic" list: {
                    "color: #514a40",
                    "margin-top: 1rem",
                    "white-space: pre-wrap"
                };
                styleName: ".artifact" list: {
                    "background: white",
                    "border: 1px solid #d9d3c7",
                    "border-radius: 0.5rem",
                    "margin: 1rem 0",
                    "overflow: auto",
                    "padding: 1rem"
                };
                styleName: ".artifact iframe" list: {
                    "border: 0",
                    "min-height: 16rem",
                    "width: 100%"
                };
                styleName: ".hint" list: {
                    "color: #514a40",
                    "padding-top: 0.75rem"
                };
                styleName: ".more-code" list: {
                    "background: #f7f7f5",
                    "border-left: 0.3rem solid #777064",
                    "font-family: ui-monospace, monospace",
                    "font-size: inherit",
                    "margin: 1rem 0",
                    "padding: 0.75rem 1rem",
                    "white-space: pre-wrap"
                };
                styleName: ".more-paragraph" list: {
                    "margin: 1rem 0"
                };
                styleName: ".more-note" list: {
                    "font-style: italic"
                };
                styleName: "details" list: {
                    "border-top: 1px solid #e6e0d5",
                    "color: #514a40",
                    "margin-top: 1rem",
                    "padding-top: 1rem"
                };
                styleName: "summary" list: {
                    "cursor: pointer",
                    "font-weight: 700"
                };
            ]
            body: [
                main: [
                    article: [
                        class: "koan";
                        div: [
                            class: "eyebrow";
                            attribute: "data-koan-id" value: lesson id;
                            text: (lesson displayNumber isEmpty
                                then: ["STreuth Koan"]
                                else: ["STreuth Koan · \[lesson displayNumber]"])
                        ];
                        title: lesson title;
                        paragraph: lesson prompt;
                        (lesson usesAttemptInput && [lesson attemptInputName isEmpty !]) ifTrue: [
                            div: [
                                class: "given";
                                text: "Given: \[lesson attemptInputName] = \[KoanRunner displayTextFor: lesson attemptInput]"
                            ]
                        ];
                        div: [class: statusClass; text: statusText];
                        result presentation isEmpty ifFalse: [
                            div: [
                                class: "artifact";
                                result presentationKind == KoanPresentationKind SVG
                                    then: [trustedMarkup: result presentation]
                                    else: [trustedMarkup:
                                        ("<iframe sandbox srcdoc=\"%\"></iframe>" format: {
                                            result presentation xml
                                        })
                                    ]
                            ]
                        ];
                        div: [
                            class: "result";
                            text: "Output: \[result output] · Expected: \[result expected]"
                        ];
                        div: [class: "diagnostic"; text: result diagnostic];
                        result passed ifFalse: [
                            details: [
                                summary: "Hint";
                                div: [class: "hint"; text: lesson hint]
                            ];
                            (lesson explanation isEmpty ! || [lesson explanationContent isNil !]) ifTrue: [
                                details: [
                                    summary: "More";
                                    lesson explanationContent isNil
                                        then: [div: [text: lesson explanation]]
                                        else: [div: lesson explanationContent]
                                ]
                            ]
                        ]
                    ]
                ]
            ]

        document render
    ]
]
