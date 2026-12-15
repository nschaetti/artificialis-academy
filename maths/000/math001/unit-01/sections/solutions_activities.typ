#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1, h2, h3
#import "../../../../../template/theme.typ"

#with-margin-notes(enabled: false)[

  #h1(numbered: false)[Solutions to Activities]

  #columns(
    theme.solutions-columns,
    gutter: theme.solutions-column-gap,
  )[

    #include "solutions/01.typ"
    #include "solutions/02.typ"
    #include "solutions/03.typ"
    #include "solutions/04.typ"

  ]

]