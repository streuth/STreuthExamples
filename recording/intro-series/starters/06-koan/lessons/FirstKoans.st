// Copyright 2026 Mark Kimberly Howe. Licensed under the MIT License.

let BindingKoan := KoanLesson build: [
    named: "03-binding";
    title: "Bind a name to a value";
    prompt: "Change the value bound to subject so the runner displays STreuth.";
    hint: "Keep the final expression unchanged; repair the String bound by let.";
    starterBody: "[
    let subject := \"World\"
    subject
]";
    expected: "STreuth";
    explanation: "let gives a value a name. The final expression reads subject, so changing the value bound on the preceding line changes the result without changing how subject is used.";
    acceptance: [ actual expected | actual == expected ]
]

let BinaryMessageKoan := KoanLesson build: [
    named: "04-binary-message";
    title: "Combine two Numbers";
    prompt: "Replace + with the binary operator that makes the result 42.";
    hint: "Multiplication uses *.";
    starterBody: "[ number |
    number + 7
]";
    more: [
        div: [class: "more-paragraph"; text: "A binary message has the following shape:"];
        trustedMarkup: (KoanLesson moreCodeMarkup: "receiver operator argument");
        div: [class: "more-paragraph"; text: "In this example, number * 7:"];
        trustedMarkup: (KoanLesson moreCodeMarkup: "number  is the receiver\n*       is the operator\n7       is the argument");
        div: [class: "more-paragraph"; text: "The complete expression asks number to multiply itself by 7."];
        div: [class: "more-note"; text: "Note that number is not changed."]
    ];
    inputNamed: "number" value: 6;
    expected: 42;
    acceptance: [ actual expected | actual == expected ]
]

let KeywordMessageKoan := KoanLesson build: [
    named: "05-keyword-message";
    title: "Give a message an argument";
    prompt: "Replace noop: with the keyword that makes word repeat n times.";
    hint: "The String keyword for repetition is repeat:.";
    starterBody: "[ word |
    let n := 3
    word noop: n
]";
    explanation: "A keyword message has the shape receiver keyword: argument. In word repeat: n, word is the receiver, repeat: is the keyword, and n is the argument. The colon is part of the keyword and shows that it accepts an argument. The preceding binding gives n the value 3.";
    inputNamed: "word" value: "Koan";
    expected: "KoanKoanKoan";
    acceptance: [ actual expected | actual == expected ]
]

let BinaryGroupingKoan := KoanLesson build: [
    named: "06-binary-grouping";
    title: "Make evaluation order explicit";
    prompt: "Multiplication binds more tightly than addition. Add grouping so number * 2 + 3 displays 20 instead of 11.";
    hint: "Group the addition: number * (2 + 3).";
    starterBody: "[ number |
    number * 2 + 3
]";
    explanation: "Operator precedence decides which operations group first when parentheses are absent. STreuth follows the familiar ordering: unary messages first, then multiplication, division and remainder, then addition and subtraction, followed by comparisons, equality, &&, || and finally keyword messages. Operators at the same level associate from left to right. Parentheses override that ordering explicitly.";
    inputNamed: "number" value: 4;
    expected: 20;
    acceptance: [ actual expected | actual == expected ]
]

let BooleanChoiceKoan := KoanLesson build: [
    named: "07-boolean-choice";
    title: "Let a Boolean choose";
    prompt: "Complete both branches so a number greater than 5 produces large and any other number produces small.";
    hint: "then:else: receives one Block for true and one Block for false.";
    starterBody: "[ number |
    number > 5 then: [\"__\"]
        else: [\"__\"]
]";
    explanation: "The comparison produces a Boolean. then: evaluates its Block only when that Boolean is true. then:else: chooses between two Blocks, evaluating the first for true and the second for false; the unchosen Block is not evaluated.";
    inputNamed: "number" value: 9;
    expected: "large";
    verificationCases: {
        KoanCase named: "false branch" input: 3 expected: "small"
    };
    acceptance: [ actual expected | actual == expected ]
]

let ZeroArgumentBlockKoan := KoanLesson build: [
    named: "08-zero-argument-block";
    title: "Evaluate a Block";
    prompt: "The runner sees that answer is a Block. Evaluate it so the runner displays its final value, 42.";
    hint: "Send the unary message value to answer.";
    starterBody: "[
    let answer := [ 40 + 2 ]
    answer noop
]";
    more: [
        div: [class: "more-paragraph"; text: "A Block stores code without running it immediately. The variable answer refers to the Block [ 40 + 2 ]."];
        div: [class: "more-paragraph"; text: "answer returns a reference to that Block. Remember that the last value produced by a Block is what the Block returns."];
        div: [class: "more-paragraph"; text: "Send the unary message value to run the Block and return its result."];
        trustedMarkup: (KoanLesson moreCodeMarkup: "[ 40 + 2 ] value");
        div: [class: "more-paragraph"; text: "This evaluates the Block and produces 42."]
    ];
    expected: 42;
    acceptance: [ actual expected | actual == expected ]
]

// Block.st declares value: for invoking a Block with one argument.
let BlockArgumentKoan := KoanLesson build: [
    named: "08a-block-argument";
    title: "Pass a value to a Block";
    prompt: "The lesson supplies a Number named number and a Block named operation. Pass number to operation.";
    hint: "Which expression names the input the lesson supplied?";
    starterBody: "[ fixture |
    let number := fixture left
    let operation := fixture right
// BEGIN STREUTH KOAN EDITABLE
operation value: 0
// END STREUTH KOAN EDITABLE
]";
    input: (5 -> [ number | number * 2 ]);
    expected: 10;
    verificationCases: {
        KoanCase named: "successor operation" input: (7 -> [ number | number inc ]) expected: 8
    };
    explanation: "The supplied fixture is a Pair. The starter uses left to read the Number and right to read the Block. value: evaluates a Block with one argument. In [ item | item + 3 ] value: 4, the name item receives 4 and the Block produces 7. The name before | is local to the Block.";
    acceptance: [ actual expected | actual == expected ]
]

let StringAppendKoan := KoanLesson build: [
    named: "09a-string-append";
    title: "Append a supplied String";
    prompt: "Append the supplied name to the greeting so the runner displays Hello, STreuth.";
    hint: "Send + to the greeting String with name as its argument.";
    starterBody: "[ name |
    \"Hello, \"
]";
    explanation: "For Strings, + returns a new String containing the receiver followed by its argument. The greeting is the receiver and name supplies the text appended to it.";
    inputNamed: "name" value: "STreuth";
    expected: "Hello, STreuth";
    acceptance: [ actual expected | actual == expected ]
]

let StringInterpolationKoan := KoanLesson build: [
    named: "09b-string-interpolation";
    title: "Interpolate a supplied value";
    prompt: "Replace __ with an interpolation that inserts name into the greeting.";
    hint: "Put the expression name between \\[ and ] inside the String.";
    starterBody: "[ name |
    \"Hello, __\"
]";
    explanation: "String append combines values with +. Interpolation instead evaluates an expression written between \\[ and ] while constructing one String. In \"Hello, \\[name]\", name is evaluated and its displayed value is inserted at that position.";
    inputNamed: "name" value: "STreuth";
    expected: "Hello, STreuth";
    acceptance: [ actual expected | actual == expected ]
]

let StringEscapesKoan := KoanLesson build: [
    named: "09c-string-escapes";
    title: "Put a line break in a String";
    prompt: "The quoted name is on the same line as the label. Replace the space between them with a newline.";
    hint: "Use \\n inside the separator String.";
    starterBody: "[ name |
    \"Name:\" + \" \" + \"\\\"\" + name + \"\\\"\"
]";
    inputNamed: "name" value: "STreuth";
    expected: "Name:\n\"STreuth\"";
    verificationCases: {
        KoanCase named: "different name" input: "Ada" expected: "Name:\n\"Ada\""
    };
    explanation: "A backslash escape adds a character to the String you write in source. \\n adds a newline, \\t adds a tab, and \\r adds a carriage return. Use \\\" to put a double quote inside a literal and \\\\ to put a backslash inside it.";
    acceptance: [ actual expected | actual == expected ]
]

let JsonStringKoan := KoanLesson build: [
    named: "09d-json-string";
    title: "Encode a String for JSON";
    prompt: "The supplied String contains a newline and double quotes. Return its complete JSON string literal so another program can read it as JSON.";
    hint: "Replace noop with asJsonString.";
    starterBody: "[ message |
    message noop
]";
    inputNamed: "message" value: "Line\n\"quoted\"";
    expected: "\"Line\\n\\\"quoted\\\"\"";
    verificationCases: {
        KoanCase named: "tab" input: "A\tB" expected: "\"A\\tB\"",
        KoanCase named: "backslash" input: "path\\file" expected: "\"path\\\\file\""
    };
    explanation: "asJsonString adds the surrounding JSON quotes and escapes the contents, including quotes, backslashes, and control characters. jsonEscaped applies the content escapes alone. fromJsonString reads a complete JSON string literal back into a String.";
    acceptance: [ actual expected | actual == expected ]
]

let LexicalCaptureKoan := KoanLesson build: [
    named: "10-lexical-capture";
    title: "Update a captured binding";
    prompt: "The inner Block can read answer but does not update it yet. Make the Block store 42 in the captured binding.";
    hint: "Inside update's Block, change answer + 2 to answer: answer + 2.";
    starterBody: "[
    let answer := 40
    let update := [ answer + 2 ]
    update value
    answer
]";
    expected: 42;
    explanation: "A Block closes over bindings visible where the Block is created. Reading answer inside update uses that captured binding, but reading alone does not change it. Sending answer: assigns the new value to the captured binding, so the final answer expression observes 42.";
    acceptance: [ actual expected | actual == expected ]
]

// Revisit the same value: send with a String and two different formatting Blocks.
let BlockArgumentRetrievalKoan := KoanLesson build: [
    named: "10a-block-argument-retrieval";
    title: "Apply a supplied formatter";
    prompt: "The lesson supplies a String named name and a Block named format. Pass name to format to produce a label.";
    hint: "Find the Block message that takes one argument, then pass name.";
    starterBody: "[ fixture |
    let name := fixture left
    let format := fixture right
// BEGIN STREUTH KOAN EDITABLE
name
// END STREUTH KOAN EDITABLE
]";
    input: ("Ada" -> [ name | "Welcome, " + name ]);
    expected: "Welcome, Ada";
    verificationCases: {
        KoanCase named: "different formatter" input: ("Lin" -> [ name | name + " joined" ]) expected: "Lin joined"
    };
    explanation: "The caller supplies both the value and the transformation. Sending value: to the supplied Block works with either formatter.";
    acceptance: [ actual expected | actual == expected ]
]

let ListLiteralKoan := KoanLesson build: [
    named: "10b-list-literal";
    title: "Return a List literal";
    prompt: "The List currently uses the first word twice. Put the two supplied words in order inside the braces.";
    hint: "Use second after the comma.";
    starterBody: "[ words |
    let first := words left
    let second := words right
    {first, first}
]";
    inputNamed: "words" value: ("red" -> "blue");
    expected: {"red", "blue"};
    verificationCases: {
        KoanCase named: "different words" input: ("left" -> "right") expected: {"left", "right"}
    };
    explanation: "Braces create a List literal. Commas separate the values, and the List keeps their written order. The final expression returns that List.";
    acceptance: [ actual expected | actual == expected ]
]

let ListAddKoan := KoanLesson build: [
    named: "10c-list-add";
    title: "Append to a new List";
    prompt: "items starts as an empty List. Add the second supplied word after the first, then return items.";
    hint: "Use another add: on items with words right as the argument.";
    starterBody: "[ words |
    let items := List new
    items add: words left
    items
]";
    inputNamed: "words" value: ("red" -> "blue");
    expected: {"red", "blue"};
    verificationCases: {
        KoanCase named: "different words" input: ("left" -> "right") expected: {"left", "right"}
    };
    explanation: "List new creates an empty List. Each add: appends a value to that same List. The final items expression returns the List after both changes.";
    acceptance: [ actual expected | actual == expected ]
]

let ListQueriesKoan := KoanLesson build: [
    named: "10d-list-queries";
    title: "Read values from a List";
    prompt: "Return the List size, its first value, and its third value. Correct the index in the third expression.";
    hint: "List positions start at 1, so send at: with the index of the third value.";
    starterBody: "[ items |
    {items size, items first, (items at: 1)}
]";
    inputNamed: "items" value: {10, 20, 12};
    expected: {3, 10, 12};
    verificationCases: {
        KoanCase named: "longer List" input: {8, 13, 21, 34} expected: {4, 8, 21}
    };
    explanation: "size returns the number of items, first reads the first item, and at: reads the item at the given position. Positions start at 1. Each of these messages returns information while leaving the List available for other queries.";
    acceptance: [ actual expected | actual == expected ]
]

let ListEachKoan := KoanLesson build: [
    named: "11-list-each";
    title: "Visit every value in a List";
    prompt: "The Block counts three visits. Name each visited number and add that value instead so the total becomes 42.";
    hint: "Rename _ to number, then update total with total + number.";
    starterBody: "[ numbers |
    let total := 0
    numbers each: [ _ | total: total + 1 ]
    total
]";
    explanation: "each: evaluates its Block once for every List item and supplies the current item as the Block argument. The starter names that argument _ to ignore it and counts visits. Naming it number lets the Block add each supplied value to the captured total binding.";
    inputNamed: "numbers" value: {10, 20, 12};
    expected: 42;
    verificationCases: {
        KoanCase named: "different numbers" input: {1, 2, 3} expected: 6
    };
    acceptance: [ actual expected | actual == expected ]
]

let ListMapKoan := KoanLesson build: [
    named: "12-list-map-result";
    title: "Transform List values with map:";
    prompt: "map: doubled every number, but it returned a Result. Convert doubled to a List so the runner can compare the transformed values.";
    hint: "Send asList to doubled.";
    starterBody: "[ numbers |
    let doubled := numbers map: [ number | number * 2 ]
    doubled
]";
    inputNamed: "numbers" value: {1, 2, 3};
    expected: {2, 4, 6};
    verificationCases: {
        KoanCase named: "different numbers" input: {4, 5} expected: {8, 10}
    };
    explanation: "map: is the List method that evaluates the Block for each item and collects the transformed values in a Result. The Result Koans introduced its none, one and many cases and used asList to extract a List from any of them. In the IDE, try changing the input numbers or the multiplier and predict the displayed List before running.";
    acceptance: [ actual expected | actual == expected ]
]

let ResultCardinalityKoan := KoanLesson build: [
    named: "13-result-cardinality";
    title: "Ask a Result how many answers it has";
    prompt: "Return the String label \"none\", \"one\", or \"many\" for the supplied Result.";
    hint: "Use then:else: with matches isNone. In its else Block, use then:else: with matches isOne to choose between \"one\" and \"many\".";
    starterBody: "[ matches |
    matches isOne
]";
    inputNamed: "matches" value: (Result from: {40, 41, 42});
    expected: "many";
    verificationCases: {
        KoanCase named: "empty Result" input: Result none expected: "none",
        KoanCase named: "one-valued Result" input: (Result from: {42}) expected: "one"
    };
    explanation: "isNone, isOne and isMany each answer a Boolean. Once isNone and isOne both answer false, the Result is many-valued. The runner supplies a many-valued Result for the visible output, then verifies an empty Result and a one-valued Result too. Try Result none, Result from: {42}, or Result from: {40, 41, 42} to compare the three states.";
    acceptance: [ actual expected | actual == expected ]
]

let ResultAsListKoan := KoanLesson build: [
    named: "13a-result-as-list";
    title: "Extract a List from a Result";
    prompt: "The final expression returns the supplied Result. Return a List of its values, including an empty List when there are none.";
    hint: "Send asList to matches.";
    starterBody: "[ matches |
    matches
]";
    inputNamed: "matches" value: (Result from: {40, 42});
    expected: {40, 42};
    verificationCases: {
        KoanCase named: "empty Result" input: Result none expected: {},
        KoanCase named: "one-valued Result" input: (Result from: {7}) expected: {7}
    };
    explanation: "Use one after isOne to extract one value. values requires a nonempty Result and returns its values as a List. asList works for each cardinality and gives an empty List for Result none.";
    acceptance: [ actual expected | actual == expected ]
]

let ListFilterKoan := KoanLesson build: [
    named: "12a-list-filter";
    title: "Keep matching List values";
    prompt: "The Block tests whether a Number is positive. Change the List operation so it keeps those Numbers in their original order.";
    hint: "Replace map: with filter:. The Block and asList can stay as written.";
    starterBody: "[ numbers |
    let selected := numbers map: [ number | number > 0 ]
    selected asList
]";
    inputNamed: "numbers" value: {-2, 3, 0, 1};
    expected: {3, 1};
    verificationCases: {
        KoanCase named: "no positive numbers" input: {-4, 0, -1} expected: {},
        KoanCase named: "different positive numbers" input: {5, -2, 4} expected: {5, 4}
    };
    explanation: "filter: evaluates a Boolean Block for each item. Its Result holds the original items for which the Block returned true. asList extracts those items in the same order.";
    acceptance: [ actual expected | actual == expected ]
]

let ListChainKoan := KoanLesson build: [
    named: "12b-list-chain";
    title: "Pass filtered values to map:";
    prompt: "selected already contains the positive Numbers, but map: still receives the original List. Map the selected values and return their doubles.";
    hint: "Use (selected asList) as the receiver of map:.";
    starterBody: "[ numbers |
    let selected := numbers filter: [ number | number > 0 ]
    let doubled := numbers map: [ number | number * 2 ]
    doubled asList
]";
    inputNamed: "numbers" value: {-2, 3, 0, 1};
    expected: {6, 2};
    verificationCases: {
        KoanCase named: "no positive numbers" input: {-4, 0, -1} expected: {},
        KoanCase named: "different positive numbers" input: {5, -2, 4} expected: {10, 8}
    };
    explanation: "filter: creates a Result. The grouped expression (selected asList) gives map: a List of the selected items. The final asList converts the mapped Result into the List returned by the Koan.";
    acceptance: [ actual expected | actual == expected ]
]

let KoanConstructionBase := Object derive
KoanConstructionBase define: [
    field isInitialized of: Boolean := false

    method initialize of: {^Self} [
        self isInitialized: true
        self
    ]

    method asString of: {^String} [self isInitialized asString]
]

let DeriveAndNewKoan := KoanLesson build: [
    named: "14-derive-and-new";
    title: "Derive a prototype, then create an instance";
    prompt: "The result lists the prototype and its instance, in that order, and shows whether each was initialized. Replace noop so the prototype stays false and the instance shows true.";
    hint: "Use the same message that created a List in the List append Koan. Send it to AnswerPrototype.";
    starterBody: "[
    let AnswerPrototype := KoanConstructionBase derive
    let instance := AnswerPrototype noop
    {AnswerPrototype, instance}
]";
    expected: {false, true};
    explanation: "derive creates a prototype without running initialize. new creates an instance with its own fields and runs initialize on that instance. The result shows isInitialized for each object in the List: false for AnswerPrototype and true for its instance.";
    acceptance: [ actual expected |
        ((List matches: actual) && [actual size == 2]) && [
            let prototype := actual first
            let instance := actual at: 2
            ((KoanConstructionBase matches: prototype) && [KoanConstructionBase matches: instance]) && [
                (instance proto == prototype) && [
                    {prototype isInitialized, instance isInitialized} == expected
                ]
            ]
        ]
    ]
]

let KoanAnswerBox := Object derive: "AnswerBox"
KoanAnswerBox define: [
    field answer of: Number := 40

    method asString of: {^String} [KoanRunner displayTextFor: self answer]
]

let FieldAccessorsKoan := KoanLesson build: [
    named: "15-field-accessors";
    title: "Set a field with its generated writer";
    prompt: "A new box starts with answer set to 40. Replace noop: with the writer that stores the supplied replacement. Return the box so the runner can read its answer.";
    hint: "The writer has the same name as the field and ends in a colon because it takes the value to store.";
    starterBody: "[ replacement |
    let box := KoanAnswerBox new
    box noop: replacement
    box
]";
    inputNamed: "replacement" value: 42;
    expected: 42;
    verificationCases: {
        KoanCase named: "different replacement" input: 17 expected: 17
    };
    explanation: "field answer of: Number := 40 gives each box its own answer field. Send answer: with a value to write that field. Send answer with no argument to read it. The runner reads the field on the box you return, using a different replacement for the second check.";
    acceptance: [ actual expected | (KoanAnswerBox matches: actual) && [actual answer == expected] ]
]

let OrdinaryMethodKoan := KoanLesson build: [
    named: "16-ordinary-method";
    title: "Define and send an ordinary method";
    prompt: "Each AnswerSource instance stores a base. Repair the answer method so it returns two more than the base of the instance that receives answer.";
    hint: "self base reads the receiver's own field. Add two to that value inside the method.";
    starterBody: "[ startingBase |
    let AnswerSource := Object derive
    AnswerSource define: [
        field base of: Number := 40

        method answer [
            self base noop
        ]
    ]

    let source := AnswerSource new
    source base: startingBase
    source answer
]";
    inputNamed: "startingBase" value: 40;
    expected: 42;
    verificationCases: {
        KoanCase named: "different receiver base" input: -4 expected: -2
    };
    explanation: "method answer defines behavior on the prototype that its instances inherit. self names the instance that received answer, so self base reads that instance's field. The runner calls the same method with different starting values to check that the result follows the receiver's state.";
    acceptance: [ actual expected | actual == expected ]
]

let GuardMatchesKoan := KoanLesson build: [
    named: "17a-guard-matches";
    title: "Ask a guard whether a value matches";
    prompt: "The runner supplies a String. Replace Number with the guard that matches it.";
    hint: "String matches String values; Number matches Number values.";
    starterBody: "[ value |
    Number matches: value
]";
    more: [
        div: [class: "more-paragraph"; text: "A guard answers whether it accepts a value by responding to matches:." ];
        trustedMarkup: (KoanLesson moreCodeMarkup: "String matches: \"hello\"   // true\nNumber matches: \"hello\"   // false");
        div: [class: "more-paragraph"; text: "The runner also supplies a different String and a Number. The guard should match both Strings and reject the Number." ]
    ];
    inputNamed: "value" value: "STreuth";
    expected: true;
    verificationCases: {
        KoanCase named: "Number value" input: 42 expected: false,
        KoanCase named: "different String" input: "Koans" expected: true
    };
    explanation: "String and Number are guards as well as ordinary objects. String matches: value answers true only when value is a String; Number does the same for Numbers. Guarded fields, parameters and overloads all build on this one matches: question.";
    acceptance: [ actual expected | actual == expected ]
]

let GuardedOverloadKoan := KoanLesson build: [
    named: "17-guarded-overload";
    title: "Select an overload with matches:";
    prompt: "EvenNumber currently recognizes numbers greater than 100. Repair matches: so label: selects the even overload for 42 while odd Numbers still display number.";
    hint: "An even Number has a remainder of 0: (value % 2) == 0.";
    starterBody: "[ number |
    let EvenNumber := Object derive
    EvenNumber define: [
        method matches: of: {^Boolean, Number} [ value |
            value > 100
        ]
    ]

    let ValueLabel := Object derive
    ValueLabel define: [
        method label: of: {^String, Number} [ value |
            \"number\"
        ]

        method label: of: {^String, EvenNumber} [ value |
            \"even\"
        ]
    ]

    ValueLabel label: number
]";
    inputNamed: "number" value: 42;
    expected: "even";
    verificationCases: {
        KoanCase named: "odd Number" input: 41 expected: "number",
        KoanCase named: "smaller even Number" input: 18 expected: "even",
        KoanCase named: "larger odd Number" input: 103 expected: "number",
        KoanCase named: "negative even Number" input: -6 expected: "even"
    };
    explanation: "In label: of: {^String, EvenNumber}, ^String guards the return value and EvenNumber guards the argument. STreuth tries overloads on the same object newest first. The Number fallback is defined first, so the EvenNumber overload gets the first chance to match. A Number rejected by EvenNumber reaches the fallback. The runner checks odd integers and even integers, including a negative even integer.";
    acceptance: [ actual expected | actual == expected ]
]

let EnumBasicsKoan := KoanLesson build: [
    named: "18a-enum-basics";
    title: "Create and compare Enum values";
    prompt: "Compare Ready with the member selected by position. Return true for a different member and false for Ready itself.";
    hint: "Use != to ask whether two values are different.";
    starterBody: "[ position |
    let Signal := Enum named: \"Signal\" values: {\"Ready\", \"Waiting\"}
    let selected := Signal values at: position
    Signal Ready == selected
]";
    more: [
        div: [class: "more-paragraph"; text: "Enum named:values: creates one finite set of named values." ];
        trustedMarkup: (KoanLesson moreCodeMarkup: "let Signal := Enum named: \"Signal\" values: {\"Ready\", \"Waiting\"}");
        div: [class: "more-paragraph"; text: "Signal values lists Ready and Waiting in declaration order. The comparison with != is true for Waiting and false for Ready." ];
        div: [class: "more-paragraph"; text: "Each member knows its owner. Signal Ready owner returns Signal. The Enum matches any of its own members, and an individual member matches only itself." ];
        trustedMarkup: (KoanLesson moreCodeMarkup: "Signal Ready owner == Signal       // true\nSignal matches: Signal Waiting     // true\nSignal Ready matches: Signal Waiting // false")
    ];
    inputNamed: "position" value: 2;
    expected: true;
    verificationCases: {
        KoanCase named: "same member" input: 1 expected: false
    };
    explanation: "Ready and Waiting are members of Signal. Their owner is Signal. The Enum matches either member, and each member matches only itself.";
    acceptance: [ actual expected | actual == expected ]
]

let EnumDispatchKoan := KoanLesson build: [
    named: "18-enum-dispatch";
    title: "Dispatch on one Enum value";
    prompt: "Signal matches every member of this Enum. Repair the exact overload so Waiting returns \"waiting\" and Ready and Paused use the fallback \"other\".";
    hint: "Change the exact parameter guard from Signal Ready to Signal Waiting.";
    starterBody: "[ signal |
    let Signal := signal owner
    let SignalLabel := Object derive
    SignalLabel define: [
        method label: of: {^String, Signal} [ value |
            \"other\"
        ]

        method label: of: {^String, Signal Ready} [ value |
            \"waiting\"
        ]
    ]

    SignalLabel label: signal
]";
    inputNamed: "signal" value:
        ((Enum named: "KoanSignal" values: {"Ready", "Waiting", "Paused"}) Ready);
    expected: "other";
    verificationCases: {
        KoanCase
            named: "Waiting value"
            input: attemptInput owner Waiting
            expected: "waiting",
        KoanCase
            named: "Paused value"
            input: attemptInput owner Paused
            expected: "other"
    };
    explanation: "signal owner gives you the Enum that supplied the argument. The whole Enum matches Ready, Waiting, and Paused. Signal Waiting matches only Waiting. Overloads are tried newest first, so define the whole-Enum fallback first and the exact Waiting overload afterwards. Ready and Paused reach the fallback.";
    acceptance: [ actual expected | actual == expected ]
]

// Match the small document shape used by these lessons. Keep the expected
// text literal and treat whitespace and comments between nodes as formatting.
let KoanHtmlBody := Object derive
KoanHtmlBody define: [
    let gap := "(?:\\s++|<!--.*?-->)*+"
    let tagEnd := "(?:\\s+(?:[^<>\"']++|\"[^\"]*\"|'[^']*')*+)?>"
    let headItem := "(?:<(title|style|script)" + tagEnd + ".*?</\\1\\s*>|<(?:meta|link|base)" + tagEnd + ")"
    let head := "(?:<head" + tagEnd + gap + "(?:" + headItem + gap + ")*+</head\\s*>" + gap + ")?"
    let opening := "(?is)" + gap + "<!doctype\\s+html\\s*>" + gap + "<html" + tagEnd + gap + head + "<body" + tagEnd + gap
    let closing := gap + "</body\\s*>" + gap + "</html\\s*>" + gap

    method matches:escapedText:insideDiv: of: {^Boolean, Object, String, Boolean} [ actual expected insideDiv |
        (String matches: actual) && [
            let textPattern := "(?-i:" + (Regex quote: expected) + ")"
            let bodyPattern := insideDiv
                then: ["<div" + tagEnd + gap + textPattern + gap + "</div\\s*>"]
                else: [textPattern]
            (Regex from: (opening + bodyPattern + closing)) matches: actual
        ]
    ]
]

let HtmlBuildKoan := KoanLesson build: [
    named: "19a-html-build";
    presentsHTML;
    title: "Build and render a simple HTML document";
    prompt: "The document is rendered at the end, but its content is ignored. Replace noop: with the message that adds the Block to the document body.";
    hint: "Change noop: to body:.";
    starterBody: "[ greeting |
    let document := HTML new: \"hello-html\"
    document noop: [
        div: [text: greeting]
    ]
    document render
]";
    inputNamed: "greeting" value: "Hello, STreuth.";
    expected: "Hello, STreuth.";
    verificationCases: {
        KoanCase named: "different greeting" input: "Hello, builders." expected: "Hello, builders."
    };
    explanation: "HTML new: creates a document model. body: runs the builder Block. Inside it, div: adds an element and text: adds the supplied greeting to that element. Those messages add nodes to the document. render converts the built document into an HTML String.";
    acceptance: [ actual expected |
        KoanHtmlBody matches: actual escapedText: expected xml insideDiv: true
    ]
]

let HtmlEscapedTextKoan := KoanLesson build: [
    named: "19-html-escaped-text";
    presentsHTML;
    title: "Render escaped text with the HTML DSL";
    prompt: "The bare message is only the Block's value; it does not construct an HTML node. Turn it into text so render includes it safely escaped.";
    hint: "Change message inside the body Block to text: message.";
    starterBody: "[ message |
    let document := HTML new: \"escaped-text\"
    document body: [message]
    document render
]";
    inputNamed: "message" value: "<STreuth & friends>";
    expected: "&lt;STreuth &amp; friends&gt;";
    verificationCases: {
        KoanCase named: "markup-like text"
            input: "<b>Tea & toast</b>"
            expected: "&lt;b&gt;Tea &amp; toast&lt;/b&gt;"
    };
    explanation: "As in Build and render a simple HTML document, text: adds a text node to the builder. Here the node is directly in the body. render writes <, > and & as HTML entities so the preview still displays the original characters as text.";
    acceptance: [ actual expected |
        KoanHtmlBody matches: actual escapedText: expected insideDiv: false
    ]
]

// Match the small HTML and SVG documents in 20 and 21. Consume whole
// attributes and head elements so their contents cannot stand in for tags.
let KoanStyledMarkup := Object derive
KoanStyledMarkup define: [
    let gap := "(?:\\s++|<!--.*?-->)*+"
    let attributeName := "[A-Za-z_:][\\w:.-]*"
    let quotedValue := "\"[^\"]*\"|'[^']*'"
    let quotedAssignment := "\\s*=\\s*(?:" + quotedValue + ")"
    let htmlAssignment := "(?:\\s*=\\s*(?:" + quotedValue + "|[^\\s\"'=<>]+))?"
    let htmlTagEnd := "(?:\\s+" + attributeName + htmlAssignment + ")*\\s*>"
    let htmlHeadItem := "(?><title" + htmlTagEnd + ".*?</title\\s*>"
        + "|<style" + htmlTagEnd + ".*?</style\\s*>"
        + "|<script" + htmlTagEnd + ".*?</script\\s*>"
        + "|<(?:meta|link|base)" + htmlTagEnd + ")"
    let htmlHeadItems := "(?:" + htmlHeadItem + gap + ")*"
    let cssComment := "/\\*.*?\\*/"
    let cssGap := "(?:\\s++|" + cssComment + ")*+"
    let cssRuleText := "(?:[^{}<>\"'/]++|/(?!\\*)|" + quotedValue + "|" + cssComment + ")++"
    let cssRules := "(?:" + cssRuleText + "\\{(?:" + cssRuleText + ")?\\}" + cssGap + ")*?"
    let padding := "padding" + cssGap + ":" + cssGap + "1rem" + cssGap
    let background := "background" + cssGap + ":" + cssGap + "linen" + cssGap
    let declarations := "(?:" + padding + ";" + cssGap + background
        + "|" + background + ";" + cssGap + padding + ");?" + cssGap
    let classNeighbors := "(?:\\s+(?!class(?:\\s|=|>))" + attributeName + htmlAssignment + ")*"
    let svgAttributes := "(?:\\s+" + attributeName + quotedAssignment + ")*"
    let svgMetadata := "(?:<(title|desc)" + svgAttributes + "\\s*>[^<]*</\\1\\s*>" + gap + ")*"
    let fillNeighbors := "(?:\\s+(?!fill(?:\\s|=|/|>))" + attributeName + quotedAssignment + ")*"

    method styledArticleIn:classNamed: of: {^Boolean, Object, String} [ actual className |
        (String matches: actual) && [
            let classToken := "(?-i:" + (Regex quote: className) + ")"
            let classList := "\\s*(?:[^\\s\"']+\\s+)*" + classToken + "(?:\\s+[^\\s\"']+)*\\s*"
            let classAttribute := "\\s+class\\s*=\\s*(?:\"" + classList + "\"|'" + classList + "'|" + classToken + ")"
            let cardStyle := "<style" + htmlTagEnd + cssGap + cssRules
                + "\\." + classToken + cssGap + "\\{" + cssGap + declarations + "\\}"
                + cssGap + cssRules + "</style\\s*>"
            let document := "(?is)" + gap + "<!doctype\\s+html\\s*>" + gap
                + "<html" + htmlTagEnd + gap
                + "<head" + htmlTagEnd + gap + htmlHeadItems + cardStyle + gap + htmlHeadItems
                + "</head\\s*>" + gap + "<body" + htmlTagEnd + gap + "<main" + htmlTagEnd + gap
                + "<article" + classNeighbors + classAttribute + classNeighbors + "\\s*>" + gap
                + "<h1" + htmlTagEnd + gap + "(?-i:A small card)" + gap + "</h1\\s*>" + gap
                + "<p" + htmlTagEnd + gap + "(?-i:Nested HTML can carry its style name\\.)" + gap + "</p\\s*>" + gap
                + "</article\\s*>" + gap + "</main\\s*>" + gap + "</body\\s*>" + gap + "</html\\s*>" + gap
            (Regex from: document) matches: actual
        ]
    ]

    method circleIn:filledWith: of: {^Boolean, Object, String} [ actual color |
        (String matches: actual) && [
            let literal := Regex quote: color
            let fill := "\\s+fill\\s*=\\s*(?:\"" + literal + "\"|'" + literal + "')"
            let circle := "<circle" + fillNeighbors + fill + fillNeighbors
                + "\\s*(?:/>|>" + gap + "</circle\\s*>)"
            let drawing := "(?s)" + gap + "<svg" + svgAttributes + "\\s*>" + gap
                + svgMetadata + circle + gap + "</svg\\s*>" + gap
            (Regex from: drawing) matches: actual
        ]
    ]
]

let HtmlNestedStyleKoan := KoanLesson build: [
    named: "20-html-nested-style";
    presentsHTML;
    title: "Connect nested HTML to a style";
    prompt: "The document already defines the .card style and nests an article inside main. Give the article that class so the rendered structure uses the style.";
    hint: "Inside article:, add class: \"card\" before title:. Separate the two messages with a semicolon or a blank line.";
    starterBody: "[
    let document := HTML new: \"styled-card\"
    document
        head: [
            styleName: \".card\" list: {
                \"padding: 1rem\",
                \"background: linen\"
            };
        ]
        body: [
            main: [
                article: [
                    title: \"A small card\";
                    paragraph: \"Nested HTML can carry its style name.\"
                ]
            ]
        ]
    document render
]";
    expected: "card";
    explanation: "class: has one keyword part. styleName:list: has two parts and writes the CSS rule. head:body: is also one message, with one builder Block for the head and one for the body. Inside article:, a semicolon or a blank line separates class: from title:. The article uses the class name card, and the CSS rule selects that class with .card.";
    acceptance: [ actual expected |
        KoanStyledMarkup styledArticleIn: actual classNamed: expected
    ]
]

let SvgResultKoan := KoanLesson build: [
    named: "21-svg-result";
    presentsSVG;
    title: "Render a small SVG result";
    prompt: "The circle ignores the supplied colour. Use color for its fill so the rendered SVG contains a gold circle and also works for another colour.";
    hint: "Replace BasicColors white after fill: with color.";
    starterBody: "[ color |
    let image := Svg width: 120 height: 80 draw: [
        circle: (60 -> 40)
            radius: 24
            fill: BasicColors white
            stroke: BasicColors black
            width: 2
    ]
    image render
]";
    inputNamed: "color" value: BrightColors gold;
    expected: "gold";
    verificationCases: {
        KoanCase
            named: "blue fill"
            input: BasicColors blue
            expected: "blue"
    };
    explanation: "Svg width:height:draw: creates a drawing surface and runs the draw Block with that surface as its receiver. circle:radius:fill:stroke:width: is one message. Its first argument, (60 -> 40), is the circle's centre as an x and y Pair. render turns the drawing into SVG, with the supplied colour in the circle's fill attribute.";
    acceptance: [ actual expected |
        KoanStyledMarkup circleIn: actual filledWith: expected
    ]
]

let AssertionMessageKoan := KoanLesson build: [
    named: "22-assertion-message";
    title: "Express an expectation with an assertion";
    prompt: "Repair the assertion inside checkAnswer. It should accept 42 and stop with the supplied message for a different answer.";
    hint: "Compare the Block argument value with 42 inside Object assert:message:.";
    starterBody: "[ answer |
    let checkAnswer := [ value |
        Object assert: (value == 41) message: \"The answer should be 42\"
    ]
    checkAnswer value: answer
    checkAnswer
]";
    inputNamed: "answer" value: 42;
    expected: "an assertion that accepts 42 and explains a different answer";
    explanation: "A true condition lets the program continue. A false condition stops the call with the supplied message. The starter runs checkAnswer once so you can see that message. The runner then checks the returned Block with correct and incorrect answers.";
    acceptance: [ actual _ |
        (Block matches: actual) && [
            let correct := [actual value: 42] attempt
            (correct left && [correct right == true]) && [
                {41, 43} all: [ wrong |
                    let incorrect := [actual value: wrong] attempt
                    (incorrect left !) && [incorrect right message == "The answer should be 42"]
                ]
            ]
        ]
    ]
]

let HtmlFragmentKoan := KoanLesson build: [
    named: "22a-html-fragment";
    title: "Find one fragment in rendered HTML";
    prompt: "rendered holds the HTML String for an article. Change the final expression to check whether rendered contains the supplied fragment.";
    hint: "Send contains: to rendered. Use fragment as its argument.";
    starterBody: "[ fixture |
    let fragment := fixture right
    let document := HTML new: \"fixture-card\"
    document body: [
        article: [
            title: fixture left;
            paragraph: \"Expected body.\"
        ]
    ]
    let rendered := document render
// BEGIN STREUTH KOAN EDITABLE
fragment == rendered
// END STREUTH KOAN EDITABLE
]";
    inputNamed: "article title and fragment" value: ("Fixture card" -> "<h1>Fixture card</h1>");
    expected: true;
    verificationCases: {
        KoanCase named: "present paragraph"
            input: ("Fixture card" -> "<p>Expected body.</p>") expected: true,
        KoanCase named: "missing heading"
            input: ("Fixture card" -> "<h1>Missing title</h1>") expected: false,
        KoanCase named: "same fragment, different article"
            input: ("Other card" -> "<h1>Fixture card</h1>") expected: false
    };
    explanation: "The rendered document includes tags and text beyond the heading. String contains: asks whether the smaller String occurs inside it. The runner also checks the same heading fragment after changing the article's title.";
    acceptance: [ actual expected | actual == expected ]
]

let HtmlFixtureKoan := KoanLesson build: [
    named: "23-html-fixture";
    title: "Check rendered HTML with a focused fixture";
    prompt: "In Find one fragment in rendered HTML, you used contains: to check one fragment. Now fixture is a List. Replace the final comparison so it checks that every fragment occurs in rendered.";
    hint: "Send all: to fixture with a Block that asks rendered contains: fragment.";
    starterBody: "[ fixture |
    let document := HTML new: \"fixture-card\"
    document body: [
        article: [
            title: \"Fixture card\";
            paragraph: \"Expected body.\"
        ]
    ]
    let rendered := document render
    fixture == rendered
]";
    inputNamed: "fixture" value: {
        "<article>",
        "<h1>Fixture card</h1>",
        "<p>Expected body.</p>",
        "</article>"
    };
    expected: true;
    verificationCases: {
        KoanCase named: "missing HTML heading" input: {
            "<article>",
            "<h1>Missing title</h1>",
            "<p>Expected body.</p>",
            "</article>"
        } expected: false,
        KoanCase named: "missing HTML opening tag" input: {
            "<aside>",
            "<h1>Fixture card</h1>",
            "<p>Expected body.</p>",
            "</article>"
        } expected: false,
        KoanCase named: "missing HTML paragraph" input: {
            "<article>",
            "<h1>Fixture card</h1>",
            "<p>Missing body.</p>",
            "</article>"
        } expected: false,
        KoanCase named: "missing HTML closing tag" input: {
            "<article>",
            "<h1>Fixture card</h1>",
            "<p>Expected body.</p>",
            "</aside>"
        } expected: false,
        KoanCase named: "reversed HTML fixture" input: {
            "</article>",
            "<p>Expected body.</p>",
            "<h1>Fixture card</h1>",
            "<article>"
        } expected: true
    };
    explanation: "List all: runs your Block for each fragment and returns false as soon as one is missing. Each contains: check looks for the exact fragment anywhere in rendered, so the List order and whitespace between fragments can change.";
    acceptance: [ actual expected | actual == expected ]
]

let SvgFixtureKoan := KoanLesson build: [
    named: "24-svg-fixture";
    title: "Check rendered SVG with a focused fixture";
    prompt: "Reuse the earlier contains: check for a single HTML fragment and the all: pattern for the HTML fixture. Replace the final comparison so it checks that every SVG fragment occurs in rendered.";
    hint: "Send all: to fixture with a Block that asks rendered contains: fragment.";
    starterBody: "[ fixture |
    let image := Svg width: 120 height: 80 draw: [
        circle: (60 -> 40)
            radius: 24
            fill: BrightColors gold
            stroke: BasicColors black
            width: 2
    ]
    let rendered := image render
    fixture == rendered
]";
    inputNamed: "fixture" value: {
        "<circle",
        "cx=\"60\"",
        "cy=\"40\"",
        "r=\"24\"",
        "fill=\"gold\"",
        "stroke=\"black\"",
        "stroke-width=\"2\""
    };
    expected: true;
    verificationCases: {
        KoanCase named: "missing SVG fill" input: {
            "<circle",
            "cx=\"60\"",
            "cy=\"40\"",
            "r=\"24\"",
            "fill=\"blue\"",
            "stroke=\"black\"",
            "stroke-width=\"2\""
        } expected: false,
        KoanCase named: "missing SVG shape" input: {
            "<ellipse",
            "cx=\"60\"",
            "cy=\"40\"",
            "r=\"24\"",
            "fill=\"gold\"",
            "stroke=\"black\"",
            "stroke-width=\"2\""
        } expected: false,
        KoanCase named: "missing SVG x coordinate" input: {
            "<circle",
            "cx=\"59\"",
            "cy=\"40\"",
            "r=\"24\"",
            "fill=\"gold\"",
            "stroke=\"black\"",
            "stroke-width=\"2\""
        } expected: false,
        KoanCase named: "missing SVG y coordinate" input: {
            "<circle",
            "cx=\"60\"",
            "cy=\"39\"",
            "r=\"24\"",
            "fill=\"gold\"",
            "stroke=\"black\"",
            "stroke-width=\"2\""
        } expected: false,
        KoanCase named: "missing SVG radius" input: {
            "<circle",
            "cx=\"60\"",
            "cy=\"40\"",
            "r=\"23\"",
            "fill=\"gold\"",
            "stroke=\"black\"",
            "stroke-width=\"2\""
        } expected: false,
        KoanCase named: "missing SVG stroke" input: {
            "<circle",
            "cx=\"60\"",
            "cy=\"40\"",
            "r=\"24\"",
            "fill=\"gold\"",
            "stroke=\"white\"",
            "stroke-width=\"2\""
        } expected: false,
        KoanCase named: "missing SVG stroke width" input: {
            "<circle",
            "cx=\"60\"",
            "cy=\"40\"",
            "r=\"24\"",
            "fill=\"gold\"",
            "stroke=\"black\"",
            "stroke-width=\"3\""
        } expected: false,
        KoanCase named: "reversed SVG fixture" input: {
            "stroke-width=\"2\"",
            "stroke=\"black\"",
            "fill=\"gold\"",
            "r=\"24\"",
            "cy=\"40\"",
            "cx=\"60\"",
            "<circle"
        } expected: true
    };
    explanation: "The same all: check works on the rendered SVG String. Each attribute fragment can occur anywhere, so the order of attributes can change. The text within each fragment, including its quote characters, has to match exactly.";
    acceptance: [ actual expected | actual == expected ]
]

// Keep the receiver for verification and show only the rendered HTML in the preview.
let KoanCounterRun := Object derive
KoanCounterRun define: [
    field counter of: Object
    field article of: String

    method for:rendered: of: {^KoanCounterRun, Object, String} [ application html |
        let run := self new
        run counter: application
        run article: html
        run
    ]

    method asString of: {^String} [KoanRunner displayTextFor: self article]
]

KoanResult method: "presentation:" of: {^String, KoanCounterRun} [ run |
    self presentation: run article
]

let StatefulHtmlApplicationKoan := KoanLesson build: [
    named: "25-stateful-html-application";
    presentsHTML;
    title: "Render an application's changed state";
    prompt: "Use a generated field writer inside an ordinary method. Repair increment so the article renders the counter's new value.";
    hint: "Send inc to the current count before writing it back.";
    starterBody: "[ startingCount |
    let CounterCard := Object derive
    CounterCard define: [
        field count of: Number := 0

        method increment [
            count: count
        ]

        method render [
            let displayedCount := count
            let document := HTML new: \"counter-card\"
            document body: [
                article: [
                    title: \"Counter\";
                    paragraph: \"Count: \\[displayedCount]\"
                ]
            ]
            document render
        ]
    ]

    let application := CounterCard new
    application count: startingCount
    application increment
    KoanCounterRun for: application rendered: application render
]";
    inputNamed: "starting count" value: 0;
    expected: 1;
    verificationCases: {
        KoanCase named: "different starting count" input: 4 expected: 5
    };
    explanation: "increment writes the new count to the application. render captures that count before entering the article Block, where self is the article builder. The runner checks the stored count and the rendered paragraph after starting from 0 and from 4.";
    acceptance: [ actual expected |
        (KoanCounterRun matches: actual) && [
            let stored := [[slot count] callOn: (actual counter)] attempt
            (stored left && [stored right == expected]) && [
                let gap := "(?:\\s++|<!--.*?-->)*+"
                let tagEnd := "(?:\\s+(?:[^<>\"']++|\"[^\"]*\"|'[^']*')*+)?>"
                let headItem := "(?:<(title|style|script)" + tagEnd + ".*?</\\1\\s*>|<(?:meta|link|base)" + tagEnd + ")"
                let head := "(?:<head" + tagEnd + gap + "(?:" + headItem + gap + ")*+</head\\s*>" + gap + ")?"
                let countText := "(?-i:" + (Regex quote: ("Count: " + expected asIntegerString)) + ")(?:\\.0)?"
                let document := "(?is)" + gap + "<!doctype\\s+html\\s*>" + gap + "<html" + tagEnd + gap
                    + head + "<body" + tagEnd + gap + "<article" + tagEnd + gap
                    + "<h1" + tagEnd + gap + "(?-i:Counter)" + gap + "</h1\\s*>" + gap
                    + "<p" + tagEnd + gap + countText + gap + "</p\\s*>" + gap
                    + "</article\\s*>" + gap + "</body\\s*>" + gap + "</html\\s*>" + gap
                (Regex from: document) matches: actual article
            ]
        ]
    ]
]

let SlotAccessorKoan := KoanLesson build: [
    named: "26-slot-accessor";
    title: "Reach backing storage with slot";
    prompt: "The field accessor Koan used a generated writer to store a supplied value. Here a concrete name: method takes its place and validates the input. Use slot to write the validated value into the same field.";
    hint: "Use slot name: value as the final expression. It stores the String and returns it.";
    starterBody: "[ replacement |
    let Person := Object derive
    Person define: [
        field name of: String := \"\"
        method asString [name asStreuthLiteral]
    ]

    let person := Person new
    let initialResult := person name: \"Mark\"
    person assert: (initialResult == \"Mark\")

    Person method: \"name:\" of: {^String, String} [ value |
        assert: (value isEmpty !) message: \"Name must not be empty\"
        // Preserve the generated setter contract: return the stored value, not self.
        value
    ]

    let result := person name: replacement
    {result, person}
]";
    inputNamed: "replacement name" value: "Sky";
    expected: "Sky";
    verificationCases: {
        KoanCase named: "different replacement" input: "River" expected: "River"
    };
    explanation: "A field declaration installs name and name:. A concrete name: method takes precedence. Inside it, slot name: value writes the same backing field and returns the stored value. Sending name: again would call the override recursively. The runner checks the return value and the stored name. It then tries an empty name and checks that rejection leaves the stored name intact.";
    acceptance: [ actual expected |
        ((List matches: actual) && [actual size == 2] && [actual first == expected]) && [
            let person := actual at: 2
            let stored := [[slot name] callOn: person] attempt
            (stored left && [stored right == expected]) && [
                let invalid := [person name: ""] attempt
                (invalid left !) && [invalid right message == "Name must not be empty"] &&
                    [([slot name] callOn: person) == expected]
            ]
        ]
    ]
]

let ResendKoan := KoanLesson build: [
    named: "27-resend";
    title: "Extend inherited behavior with resend";
    prompt: "Employee overrides the description it inherits from PersonDescription. Reuse the inherited description for this employee, then append \" (employee)\".";
    hint: "Return (resend description) + \" (employee)\" from Employee's method.";
    starterBody: "[ fixture |
    let employeeName := fixture first
    let descriptionLabel := fixture at: 2
    let PersonDescription := Object derive
    PersonDescription define: [
        field name of: String := \"\"

        method description [
            \"\\[descriptionLabel]: \\[name]\"
        ]
    ]

    let Employee := PersonDescription derive
    Employee method: \"description\" [
        \"Employee\"
    ]

    let employee := Employee new
    employee name: employeeName
    employee description
]";
    inputNamed: "employee name and inherited label" value: {"Sky", "Person"};
    expected: "Person: Sky (employee)";
    verificationCases: {
        KoanCase named: "different employee name"
            input: {"River", "Person"} expected: "Person: River (employee)",
        KoanCase named: "different inherited label"
            input: {"Sky", "Member"} expected: "Member: Sky (employee)"
    };
    explanation: "The ordinary method Koan used self to read the receiving instance. The guarded overload Koan chose among methods on one object, and the slot Koan installed an override. resend starts lookup above the object that supplied the running method and keeps the original receiver as self. PersonDescription's method therefore reads the employee's name. Sending description directly to the parent prototype would use that prototype as self.";
    acceptance: [ actual expected | actual == expected ]
]

let FirstKoans := {
    VisibleValueKoan,
    UnaryMessageKoan,
    BindingKoan,
    BinaryMessageKoan,
    KeywordMessageKoan,
    BinaryGroupingKoan,
    ZeroArgumentBlockKoan,
    BlockArgumentKoan,
    BooleanChoiceKoan,
    StringAppendKoan,
    StringEscapesKoan,
    StringInterpolationKoan,
    JsonStringKoan,
    LexicalCaptureKoan,
    BlockArgumentRetrievalKoan,
    ListLiteralKoan,
    ListAddKoan,
    ListQueriesKoan,
    ListEachKoan,
    ResultCardinalityKoan,
    ResultAsListKoan,
    ListMapKoan,
    ListFilterKoan,
    ListChainKoan,
    DeriveAndNewKoan,
    FieldAccessorsKoan,
    OrdinaryMethodKoan,
    GuardMatchesKoan,
    GuardedOverloadKoan,
    EnumBasicsKoan,
    EnumDispatchKoan,
    HtmlBuildKoan,
    HtmlEscapedTextKoan,
    HtmlNestedStyleKoan,
    SvgResultKoan,
    AssertionMessageKoan,
    HtmlFragmentKoan,
    HtmlFixtureKoan,
    SvgFixtureKoan,
    StatefulHtmlApplicationKoan,
    SlotAccessorKoan,
    ResendKoan
}

FirstKoans withIndex: [ position lesson |
    let number := position asIntegerString
    lesson displayNumber: ((position < 10) then: ["0" + number] else: [number])
]
