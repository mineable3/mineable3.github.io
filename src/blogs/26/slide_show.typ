#import "template.typ" as slides

#set page(
  // This is the 16:9 ratio
  width: 1920pt,
  height: 1080pt,

  // Shows up as white, but is "transparent" when printing (uses no ink)
  fill: none,

  // Numbering the pages
  //numbering: "1",
  footer: [
    #set align(right)

    #set text(
      font: "Libertinus Serif",
      style: "normal",
      fill: black,
      size: 48pt,
      weight: "regular",
    )

    #place(
      right,
      dx: 5%,
      dy: -50pt,
      context [
        #counter(page).display(
          "1/1",
          both: true,
        )
      ]
    )
  ],

  margin: (
    y: 2.0cm,
  )
)

#slides.title_slide(
    [100 lockers problem],
    subtitle: [Solving a combinatorics interview question],
    author: [Emmet Spaeth],
)

#slides.image_only_slide("./slide1.png")
#slides.image_only_slide("./slide2.png")
#slides.image_only_slide("./slide3.png")
#slides.image_only_slide("./slide4.png")
#slides.image_only_slide("./slide5.png")
#slides.image_only_slide("./slide6.png")

#slides.section_slide("How many servers are on at the end?")
#pagebreak()
#slides.text_slide([What do you recognize],
    [
        - All servers are turned on by engineer 1. \ \
        - All servers get pressed one more time by their number. \ \
        - Servers with an odd number of presses will be on at the end. \ \
        - What patterns are there? \ \
        - Primes? Powers of two? Parity? \ \
    ]
)
#pagebreak()
#slides.section_slide("A quick detour for a code example")
#pagebreak()
#slides.section_slide("Answer: 10 servers, but why?")
#pagebreak()
#slides.image_only_slide("./prime_factors.png")
#slides.image_only_slide("./factors_of_10.png")
#slides.image_only_slide("./factors_of_16.png")
#slides.text_slide([End of the video],
    [
        - Thank you for watching \ \
        - Like and subscribe \ \
        - Stay positive \ \
    ]
)

