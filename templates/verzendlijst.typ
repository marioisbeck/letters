#let label-formats = (
  "105x35": (width: 105mm, height: 35mm),
  "a8": (width: 52mm, height: 74mm),
  "a7": (width: 74mm, height: 105mm),
  "a6": (width: 105mm, height: 148mm),
)

#let country-names-default = (
  "Duitsland": "Deutschland",
  "Verenigde Staten": "United States",
  "Spanje": "España",
  "Denemarken": "Danmark",
  "Zwitserland": "Schweiz",
)

#let address-lines(entry, country-names: country-names-default) = {
  let street = entry.at("street", default: "")
  let postcode = entry.at("postcode", default: "")
  let city = entry.at("city", default: "")
  let region = entry.at("region", default: "")
  let country = entry.at("country", default: "")
  if country in country-names {
    country = country-names.at(country)
  }
  let place = if region != "" {
    city + ", " + region + " " + postcode
  } else if postcode != "" and city != "" {
    postcode + " " + city
  } else {
    postcode + city
  }
  (street, place, country).filter(line => line != "")
}

#let verzendlijst(
  addresses,
  format: "105x35",
  bleed: 3mm,
  safe: 5mm,
  marks: true,
  font: "Hoefler Text",
  name-size: 10.5pt,
  text-size: 9.5pt,
  name-weight: "bold",
  line-gap: 0.8mm,
  left-inset: 7mm,
  right-inset: 5mm,
  top-inset: 5mm,
  bottom-inset: 5mm,
  country-names: country-names-default,
) = {
  assert(format in label-formats, message: "unknown label format: " + format)
  assert(
    left-inset >= safe and right-inset >= safe and top-inset >= safe and bottom-inset >= safe,
    message: "label insets must be at least the safety margin",
  )

  let dims = label-formats.at(format)
  let w = dims.width
  let h = dims.height
  let page-w = w + 2 * bleed
  let page-h = h + 2 * bleed

  set page(width: page-w, height: page-h, margin: 0mm, fill: white, numbering: none)
  set text(font: font, fill: black, lang: "nl")
  set par(justify: false, leading: 0.65em)

  let mark-offset = 0.5mm
  let mark-length = bleed - mark-offset
  let mark-stroke = 0.25pt + black

  for (i, entry) in addresses.enumerate() {
    if i > 0 { pagebreak() }

    block(width: page-w, height: page-h, {
      if marks and mark-length > 0mm {
        let x0 = bleed
        let y0 = bleed
        let x1 = bleed + w
        let y1 = bleed + h
        place(top + left, dx: 0mm, dy: y0, line(length: mark-length, stroke: mark-stroke))
        place(top + left, dx: x0, dy: 0mm, line(angle: 90deg, length: mark-length, stroke: mark-stroke))
        place(top + left, dx: x1 + mark-offset, dy: y0, line(length: mark-length, stroke: mark-stroke))
        place(top + left, dx: x1, dy: 0mm, line(angle: 90deg, length: mark-length, stroke: mark-stroke))
        place(top + left, dx: 0mm, dy: y1, line(length: mark-length, stroke: mark-stroke))
        place(top + left, dx: x0, dy: y1 + mark-offset, line(angle: 90deg, length: mark-length, stroke: mark-stroke))
        place(top + left, dx: x1 + mark-offset, dy: y1, line(length: mark-length, stroke: mark-stroke))
        place(top + left, dx: x1, dy: y1 + mark-offset, line(angle: 90deg, length: mark-length, stroke: mark-stroke))
      }

      place(top + left, dx: bleed, dy: bleed, block(width: w, height: h, {
        pad(left: left-inset, right: right-inset, top: top-inset, bottom: bottom-inset, {
          align(left + horizon, stack(
            dir: ttb,
            spacing: line-gap,
            text(size: name-size, weight: name-weight, entry.at("name")),
            ..address-lines(entry, country-names: country-names).map(line => text(size: text-size, line)),
          ))
        })
      }))
    })
  }
}
