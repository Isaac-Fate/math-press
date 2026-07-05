#include "frontmatter/cover.typ"
#pagebreak()

#counter(heading).update(0)
#counter(page).update(1)
#set page(numbering: "i")
#set heading(numbering: none)

#include "frontmatter/preface.typ"

= Table of Contents
#outline(title: none, depth: 2)

#set page(numbering: "1")
#counter(page).update(1)
#set heading(numbering: "1.1")

#include "chapters/01-chapter.typ"

#set heading(numbering: none)

#include "backmatter/index.typ"

#bibliography("references.bib")
