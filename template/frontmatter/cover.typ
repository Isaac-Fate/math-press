#import "@preview/fauxreilly:0.1.1": orly
#import "../book-meta.typ": book-title, book-author, book-accent

#orly(
  color: book-accent,
  title: book-title,
  top-text: "",
  subtitle: "",
  pic: image("../assets/images/cover.png", width: 100%, height: 30em, fit: "cover"),
  signature: book-author,
  publisher: none,
  publisher-font: "Arial Rounded MT",
)
