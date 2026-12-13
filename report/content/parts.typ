#import "/base/const.typ": text-size, leading-one, indent, leading-one-and-a-half

// Методичка требует центрировать заголовки и нумеровать иллюстрации по разделам.
#let head(title, level: 1, num: false, contents: true) = {
  if level == 1 { pagebreak(weak: true) }
  show heading: it => {
    set par(first-line-indent: 0pt, leading: leading-one, justify: false)
    block(width: 100%, sticky: true, breakable: false, above: if level == 1 {0pt} else {10pt}, below: 10pt)[
      #align(center)[#text(weight: "bold", size: text-size.default)[#if num { context counter(heading).display("1.1") + h(.38em) }#it.body]]
    ]
  }
  heading(level: level, outlined: contents, numbering: if num {"1.1"} else {none}, title)
}
#let section(title) = head(title, level: 2, num: true)
#let chapter(title) = {
  head(title, num: true)
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
}
#let endnote(title) = head(title, level: 2)

#let diagrams(part) = (name, cap) => {
  figure(
    image("../artifacts/"+name+".svg",width:100%),
    numbering: n => str(part)+"."+str(n),
    caption: cap,
  )
}
#let tables(part) = (caption, cols, ..cells) => {
  figure(
    table(columns: cols, inset: (x: 4pt, y: 4pt), ..cells),
    numbering: n => str(part)+"."+str(n),
    caption: caption,
  )
}
// По ГОСТ 7.32 записи располагаются по первому упоминанию.
#let cited() = query(<source-key>).map(item => item.value).dedup()
#let src(key) = {
  [#metadata(key) <source-key>]
  context {
    let n = cited().position(x => x == key) + 1
    link(label("b-" + key), box[#[#sym.bracket.l#n#sym.bracket.r]])
  }
}
#let list-sources(items) = context {
  let keys = cited()
  assert.eq(keys.sorted(), items.keys().sorted())
  for (i,key) in keys.enumerate() {
    block(breakable: false, above: leading-one-and-a-half, below: leading-one-and-a-half)[
      #set par(first-line-indent: 0pt)
      #metadata(key)#label("b-" + key)#h(indent)#(i+1).~#items.at(key)
    ]
  }
}
