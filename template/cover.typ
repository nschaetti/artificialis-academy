#import "theme.typ"

// =========================================================
// THE ARTIFICIALIS ACADEMY
// Unit cover template
// =========================================================

#let unit-cover(

  // Course information
  course: "",
  course-title: "",
  unit-number: 1,
  unit-label: none,
  title: "",
  subtitle: none,

  // Academy identity
  academy: theme.academy-name,
  logo: theme.logo-light(),

  // Artwork
  artwork: none,
  thumbnail: auto,

  // Colours
  top-color: theme.cover-top,
  header-color: theme.cover-header,
  separator-color: theme.cover-separator,
  title-color: theme.cover-title,
  image-color: theme.cover-image,

  // Text colours
  header-text-color: theme.cover-ink,
  title-text-color: theme.cover-ink,
  subtitle-text-color: theme.cover-muted,
  line-color: theme.cover-rule,

  // Typography
  font: theme.font-family,

  academy-size: theme.size-academy,
  course-size: theme.size-course,
  course-title-size: theme.size-course-title,
  unit-size: theme.size-unit,
  title-size: theme.size-cover-title,
  subtitle-size: theme.size-subtitle,

  // Layout
  top-height: 13mm,
  header-height: 89mm,
  separator-height: 16mm,
  title-height: 47mm,

  // Logo dimensions
  logo-x: 8mm,
  logo-y: 19mm,
  logo-width: 28mm,
  logo-height: 48mm,

) = {
  // Format A4
  let page-width = 210mm
  let page-height = 297mm

  // Positions verticales calculées automatiquement
  let header-y = top-height
  let separator-y = header-y + header-height
  let title-y = separator-y + separator-height
  let image-y = title-y + title-height
  let image-height = page-height - image-y

  // Par défaut, la miniature utilise l'image principale
  let thumb = if thumbnail == auto {
    artwork
  } else {
    thumbnail
  }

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
        // 1. BANDE SUPERIEURE
        // ===============================================

        #place(top + left,
          rect(
            width: page-width,
            height: top-height,
            fill: top-color,
            stroke: none,
          )
        )

        // ===============================================
        // 2. BANDEAU ACADEMIQUE
        // ===============================================

        #place(top + left, dy: header-y,
          block(
            width: page-width,
            height: header-height,
            fill: header-color,
            inset: 0pt,
            [

              // Ligne horizontale supérieure
              #place(top + left, dy: 11mm,
                line(
                  length: page-width,
                  stroke: 0.4pt + line-color,
                )
              )

              // Ligne horizontale inférieure
              #place(
                top + left,
                dy: header-height - 10mm,
                line(
                  length: page-width,
                  stroke: 0.4pt + line-color,
                )
              )

              // --- Logo de l'Academy ---
              #if logo != none {
                place(
                  top + left,
                  dx: 10mm,
                  dy: 19mm,
                  image(
                    logo,
                    width: 28mm,
                    height: 28mm,
                    fit: "contain",
                  )
                )
              }

              // --- Nom horizonale de l'Academy ---
              #place(
                top + left,
                dx: theme.academy-x,
                dy: 67mm,
                text(
                  size: academy-size,
                  fill: header-text-color,
                  academy,
                )
              )

              // --- Code et nom du cours ---
              #place(
                top + left,
                dx: 49mm,
                dy: 15mm,
                block(
                  width: 99mm,
                  align(right)[
                    #text(
                      size: course-size,
                      fill: header-text-color,
                      course,
                    )

                    #v(5mm)

                    #text(
                      size: course-title-size,
                      fill: header-text-color,
                      course-title,
                    )
                  ]
                )
              )

              // --- Numéro de l'unité ---
              #place(
                top + left,
                dx: 49mm,
                dy: header-height - 25mm,
                block(
                  width: 99mm,
                  align(right,
                    text(
                      size: unit-size,
                      weight: "medium",
                      fill: header-text-color,
                      if unit-label == none { "Unit " + str(unit-number) } else { unit-label },
                    )
                  )
                )
              )

              // --- Miniature ---
              #if thumb != none {
                place(
                  top + left,
                  dx: 155mm,
                  dy: 15mm,
                  block(
                    width: 44mm,
                    height: header-height - 30mm,
                    stroke: 0.6pt + line-color,
                    clip: true,
                    image(
                      thumb,
                      width: 100%,
                      height: 100%,
                      fit: "cover",
                    )
                  )
                )
              }
            ]
          )
        )

        // ===============================================
        // 3. BANDE DE SEPARATION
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
        // 4. TITRE ET SOUS-TITRE
        // ===============================================

        #place(top + left, dy: title-y,
          block(
            width: page-width,
            height: title-height,
            fill: title-color,
            inset: (
              left: 28mm,
              right: 12mm,
              top: 5mm,
              bottom: 5mm,
            ),
            align(right + horizon)[

              #text(
                size: title-size,
                weight: "medium",
                fill: title-text-color,
                title,
              )

              #if subtitle != none {
                v(3mm)

                text(
                  size: subtitle-size,
                  fill: subtitle-text-color,
                  subtitle,
                )
              }
            ]
          )
        )

        // ===============================================
        // 5. IMAGE PRINCIPALE
        // ===============================================

        #place(top + left, dy: image-y,
          block(
            width: page-width,
            height: image-height,
            fill: image-color,
            clip: true,

            if artwork != none {
              image(
                artwork,
                width: 100%,
                height: 100%,
                fit: "cover",
              )
            },
          )
        )
      ]
    )
  )
}