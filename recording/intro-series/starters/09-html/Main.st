let document := HTML new: "hello-html"
document body: [
    div: [ text: "Hello, STreuth." ]
]
let rendered := document render
HTMLViewer show: rendered
