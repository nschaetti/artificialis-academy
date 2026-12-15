#import "theme.typ"

// =========================================================
// THE ARTIFICIALIS ACADEMY
// Inner title page
// =========================================================

#let unit-front-page(

  // Academy identity
  academy: theme.academy-name,
  logo: theme.logo-dark(),

  // Course information
  course: "",
  course-title: "",
  unit-label: "Unit 1",
  title: "",
  subtitle: none,

  // Typography
  font: theme.font-family,
  academy-size: theme.size-academy,
  course-size: theme.size-course,
  course-title-size: theme.size-course-title,
  unit-size: theme.size-unit,
  title-size: theme.size-front-title,
  subtitle-size: theme.size-subtitle,

  // Colours
  background-color: theme.paper,
  ink: theme.ink,
  muted: theme.muted,
  rule-color: theme.rule,
  rule-width: theme.rule-width,

  // Page layout
  margin-x: 18mm,

  // Horizontal rules
  top-rule-y: 25mm,
  bottom-rule-y: 89mm,

  // Course information
  course-y: 30mm,
  course-block-width: 115mm,

  // Unit number
  unit-y: 72mm,

  // Main title
  title-y: 130mm,
  title-block-width: 145mm,

) = {

  let content-width = theme.page-width - 2 * margin-x

  // -------------------------------------------------------
  // Typography
  // -------------------------------------------------------

  set text(
    font: font,
    fill: ink,
    weight: theme.weight-body,
  )

  set par(
    justify: false,
    leading: 0.5em,
    spacing: 0pt,
  )

  let label(
    size,
    body,
    weight: "regular",
    color: ink,
  ) = text(
    font: font,
    size: size,
    weight: weight,
    fill: color,
    body,
  )

  // -------------------------------------------------------
  // Page
  // -------------------------------------------------------

  page(
    paper: "a4",
    margin: (x: margin-x, y: 0mm),
    fill: background-color,

    header: none,
    footer: none,
    numbering: none,
    background: none,
    foreground: none,

    block(
      width: 100%,
      height: 270mm,
      spacing: 0pt,
      inset: 0pt,
      breakable: false,

      [

        // =================================================
        // TOP HORIZONTAL RULE
        // =================================================

        #place(
          top + left,
          dy: top-rule-y,
          line(
            length: content-width,
            stroke: rule-width + rule-color,
          )
        )


        // =================================================
        // ACADEMY LOGO
        //
        // Size is controlled directly by front-logo-size
        // in template/theme.typ.
        // =================================================

        #if logo != none {
          place(
            top + left,
            dx: theme.front-logo-x,
            dy: theme.front-logo-y,

            image(
              logo,
              width: theme.front-logo-size,
              height: theme.front-logo-size,
              fit: "contain",
            )
          )
        }


        // =================================================
        // VERTICAL ACADEMY NAME
        // =================================================

        #place(
          top + left,
          dx: theme.front-academy-x,
          dy: theme.front-academy-y,

          rotate(
            // 90deg,
            reflow: true,

            label(
              academy-size,
              academy,
              weight: theme.weight-label,
            )
          )
        )


        // =================================================
        // COURSE CODE AND TITLE
        // =================================================

        #place(
          top + right,
          dy: course-y,

          block(
            width: course-block-width,
            spacing: 0pt,

            align(right)[

              #label(course-size, course)

              #v(5mm)

              #label(course-title-size, course-title)

            ]
          )
        )


        // =================================================
        // UNIT NUMBER
        // =================================================

        #place(
          top + right,
          dy: unit-y,

          label(
            unit-size,
            unit-label,
          )
        )


        // =================================================
        // BOTTOM HORIZONTAL RULE
        // =================================================

        #place(
          top + left,
          dy: bottom-rule-y,

          line(
            length: content-width,
            stroke: rule-width + rule-color,
          )
        )


        // =================================================
        // MAIN UNIT TITLE
        // =================================================

        #place(
          top + right,
          dy: title-y,

          block(
            width: title-block-width,
            spacing: 0pt,

            align(right)[

              #label(
                title-size,
                title,
                weight: theme.weight-title,
              )

              #if subtitle != none {

                v(5mm)

                label(
                  subtitle-size,
                  subtitle,
                  color: muted,
                )
              }

            ]
          )
        )

      ]
    )
  )
}