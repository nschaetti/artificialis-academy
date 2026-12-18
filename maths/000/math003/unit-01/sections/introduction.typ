#import "../../../../../template/unit.typ": *
#import "../../../../../template/headings.typ": h1

#with-margin-notes(enabled:false)[
  #h1(numbered:false,new-page:false)[Introduction]

  A teacher puts six cards on a desk. Each carries a mathematical expression. She asks the class, “How many different numbers can you see?”

  #align(center,grid(columns:6,gutter:3mm,
    ..([$2$],[$1+1$],[$sqrt(4)$],[$-2$],[$4/2$],[$(-1) times 2$]).map(it=>block(width:21mm,height:15mm,stroke:0.8pt+rgb("#2D6A4F"),radius:2pt,align(center+horizon,it)))))

  One student counts six. Another says two. Before reading on, decide what each student might have counted. Could both counts be useful to the teacher?

  There are six cards and six different inscriptions. Evaluating each expression leaves just two numbers, 2 and $-2$. The distinction matters if the teacher asks someone to collect all the cards showing a value of 2. One number is specified, but four cards must be collected.

  In MATH001 you learnt how to calculate with numbers and solve equations. For instance, the equation $x^2=4$ has two real solutions. The cards give several ways of writing them. How could you record all the solutions once each, without suggesting that one must be written first?

  In MATH002 you studied functions and geometry. A point on the graph of $y=x^2$ has two coordinates. Swapping them usually changes the point. Why should order matter in a pair of coordinates if it does not matter in a collection of solutions?

  In this unit you will use sets to describe collections, relations to connect objects and logic to make precise claims about them. A sentence such as “a card has a positive value” can mean that at least one card does, or that every card does. For the six cards above, the first claim is true and the second is false. The difference comes from just a few words.

  #panel([How to work through this unit])[
    Keep a pencil and paper nearby. When you meet a symbol, read the whole statement aloud in words. Try an example and look for a case where the statement would fail. Later in the unit you will see how Lean checks a short proof. All the activities and exercises in this book can be completed on paper.
  ]
]
