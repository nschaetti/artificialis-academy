#import "theme.typ"

// =========================================================
// THE ARTIFICIALIS ACADEMY
// Exercise book cover template
// =========================================================

#let exercise-book-cover(

  // Course information
  course: "",
  course-title: "",
  title: "Exercise Book 1",
  subtitle: none,

  // Academy identity
  academy: theme.academy-name,
  logo: theme.logo-light(),

  // Greyscale palette
  top-color: rgb("#2A2A2A"),
  header-color: rgb("#111111"),
  separator-color: rgb("#D9D9D9"),
  body-color: rgb("#CFCFCF"),

  // Text colours
  header-text-color: white,
  title-text-color: white,
  subtitle-text-color: rgb("#F0F0F0"),
  line-color: rgb("#BEBEBE"),

  // Typography
  font: theme.font-family,

  academy-size: theme.size-academy,
  course-size: theme.size-course,
  course-title-size: theme.size-course-title,
  title-size: theme.size-cover-title,
  subtitle-size: theme.size-subtitle,

  // Layout
  top-height: 13mm,
  header-height: 89mm,
  separator-height: 16mm,

  // Logo
  logo-x: 10mm,
  logo-y: 19mm,
  logo-width: 28mm,
  logo-height: 28mm,

  // Academy name
  academy-x: theme.academy-x,
  academy-y: 67mm,

  // Course block
  course-x: 49mm,
  course-y: 18mm,
  course-block-width: 147mm,
  course-spacing: 5mm,

  // Exercise-book title inside black zone
  title-x: 122mm,
  title-y: 56mm,
  title-block-width: 74mm,
  subtitle-spacing: 3mm,

) = {
  let page-width = 210mm
  let page-height = 297mm

  let header-y = top-height
  let separator-y = header-y + header-height
  let body-y = separator-y + separator-height
  let body-height = page-height - body-y

  set text(font: font)
  set par(leading: 0.4em, spacing: 0pt)
  set block(spacing: 0pt)

  page(
    paper: "a4",
    margin: 0pt,
    header: none,
    footer: none,
    numbering: none,
    background: none,
    foreground: none,

    block(
      width: page-width,
      height: page-height,
      spacing: 0pt,
      inset: 0pt,
      breakable: false,
      clip: true,
      [

        // ===============================================
        // 1. TOP STRIP
        // ===============================================
        #place(
          top + left,
          rect(
            width: page-width,
            height: top-height,
            fill: top-color,
            stroke: none,
          )
        )

        // ===============================================
        // 2. BLACK HEADER ZONE
        // ===============================================
        #place(top + left, dy: header-y,
          block(
            width: page-width,
            height: header-height,
            fill: header-color,
            inset: 0pt,
            [

              // Top horizontal rule
              #place(top + left, dy: 11mm,
                line(
                  length: page-width,
                  stroke: 0.4pt + line-color,
                )
              )

              // Bottom horizontal rule
              #place(
                top + left,
                dy: header-height - 10mm,
                line(
                  length: page-width,
                  stroke: 0.4pt + line-color,
                )
              )

              // Logo
              #if logo != none {
                place(
                  top + left,
                  dx: logo-x,
                  dy: logo-y,
                  image(
                    logo,
                    width: logo-width,
                    height: logo-height,
                    fit: "contain",
                  )
                )
              }

              // Academy name
              #place(
                top + left,
                dx: academy-x,
                dy: academy-y,
                text(
                  size: academy-size,
                  fill: header-text-color,
                  academy,
                )
              )

              // Course code and title
              #place(
                top + left,
                dx: course-x,
                dy: course-y,
                block(
                  width: course-block-width,
                  align(right)[
                    #text(
                      size: course-size,
                      fill: header-text-color,
                      course,
                    )

                    #v(course-spacing)

                    #text(
                      size: course-title-size,
                      fill: header-text-color,
                      course-title,
                    )
                  ]
                )
              )

              // Exercise-book title in black zone
              #place(
                top + left,
                dx: title-x,
                dy: title-y,
                block(
                  width: title-block-width,
                  align(right)[
                    #text(
                      size: title-size,
                      weight: "medium",
                      fill: title-text-color,
                      title,
                    )

                    #if subtitle != none {
                      v(subtitle-spacing)

                      text(
                        size: subtitle-size,
                        fill: subtitle-text-color,
                        subtitle,
                      )
                    }
                  ]
                )
              )
            ]
          )
        )

        // ===============================================
        // 3. LIGHT SEPARATOR BAND
        // ===============================================
        #place(top + left, dy: separator-y,
          rect(
            width: page-width,
            height: separator-height,
            fill: separator-color,
            stroke: none,
          )
        )

        // ===============================================
        // 4. LOWER GREY BODY
        // ===============================================
        #place(top + left, dy: body-y,
          rect(
            width: page-width,
            height: body-height,
            fill: body-color,
            stroke: none,
          )
        )
      ]
    )
  )
}