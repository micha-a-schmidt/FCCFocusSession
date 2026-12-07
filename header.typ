#import "@preview/touying:0.7.4": *
// #import themes.metropolis: *
#import themes.metropolis: *
#import "@preview/pinit:0.2.2": *
#import "@preview/numbly:0.1.0": numbly
#set heading(numbering: numbly("{1}.", default: "1.1"))
#import "@preview/cetz:0.5.2" as cetz: canvas, draw, decorations

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "@preview/physica:0.9.8" : *
#import "@preview/showybox:2.0.4": *
#import "@preview/feyndrawgram:1.0.0": feyndrawgram
//#import "@preview/inknertia:0.1.0": feynman
//#import feynman: *

//#import themes.aqua: *

//#import "unsw.typ": * 
//#import themes.university: *
//#import themes.simple: *
// cetz and fletcher bindings for touying
#let cetz-canvas = touying-reduce.with(cetz) // new syntax for packages that expose their name
#let fletcher-diagram = touying-reduce.with(fletcher)

#let hc = "h.c."
#let diag = "diag"


#let cl=oklch(48.08%, 0.215, 333.96deg)
//#let cl=gray.darken(50%)

#let hl1=oklch(57.69%, 0.18, 145.1deg)
#let hl1b=oklch(57.69%, 0.18, 145.1deg,20%)
#let hl2=oklch(31.98%, 0.216, 266.54deg)
#let hl2b=oklch(31.98%, 0.216, 266.54deg,20%)
#let hl3=oklch(48.08%, 0.215, 333.96deg)
#let hl3b=oklch(48.08%, 0.215, 333.96deg,20%)
//#set box(inset: 8pt, radius: 5pt)






#let slashed(x,shift:-2.5mm) = $#x #h(shift)slash$
#let nobel(x) = [ 
  #box(image("nobel.png", height: 18pt, fit: "contain"), baseline: 2pt) 
  #x 
  ]

// #let arxiv(num) = { 
//   link("https://arxiv.org/abs/"+num)[#num] 
// }

// #let arxiv2(num, tt) ={
//   link("https://arxiv.org/abs/"+num)[#tt \[#num\]]
// }

// #let imagecite(arxiv,..im) = {
//   image(..im)
//   set text(12pt,cl)
//   place(bottom + right,link("https://arxiv.org/abs/"+arxiv)[\[#arxiv\]])
// }

#let imagecite(name,arxiv,..im) = {
  image(..im)
  set text(12pt,cl)
  place(bottom + right,link("https://arxiv.org/abs/"+arxiv)[#name \[#arxiv\]])
}

#let note = (
  title-color: gray,
  border-color: gray,
  body-color: white
  )
#let cnote(c) = (
    border-color: gray, //.darken(50%),
    title-color: c.darken(60%),
    body-color: gray.lighten(80%)
    )

#let cbox(c) = (
    border-color: c.darken(60%), //.darken(50%),
//    title-color: c.darken(60%),
    body-color: c.lighten(80%)
    )
 

#let notebox(..im) = {
  showybox(frame: (
  title-color: gray,
  border-color: gray,
  body-color: white
  ),
..im)
}

// #let doi(num) = {
//   link("https://doi.org/"+num)[#num]
// }
#let cite(name) = {
  set text(cl)
  name
} 
#let scite(name) = {
  set text(12pt,cl)
  name
} 



#let sciteA(name,arxiv) = {
  set text(12pt,cl)
  link("https://arxiv.org/abs/"+arxiv)[#name \[#arxiv\]]
} 
#let sciteAw(name,arxiv) = {
  set text(12pt,white)
  link("https://arxiv.org/abs/"+arxiv)[#name \[#arxiv\]]
} 

#let citeAw(name,arxiv) = {
  set text(white)
  link("https://arxiv.org/abs/"+arxiv)[#name \[#arxiv\]]
} 

#let sciteD(name,doi) = {
  set text(12pt,cl)
  link("https://doi.org/"+doi)[#name]
}
#let citeA(name,arxiv) = {
  set text(cl)
  link("https://arxiv.org/abs/"+arxiv)[#name \[#arxiv\]]
} 

#let citeD(name,doi) = {
  set text(cl)
  link("https://doi.org/"+doi)[#name]
}

#let fmslash(body) = math.cancel(angle: 15deg, body)

// #let hel(x) = {
//  canvas(length: 1cm, {
//   import draw:*
//   line((0,0),(2,0),stroke: (paint:black,thickness: 2pt),mark: (end:">"))
//   if x < 0 { line((1.5,0.3),(0.5,0.3),stroke: (paint:red,thickness: 3pt),mark: (end:">")) } else { 
//   line((0.5,0.3),(1.5,0.3),stroke: (paint:blue,thickness: 3pt),mark: (end:">"))
//   }
// })
// }


#let mnode(pos, txt, lit:[], litshift:(2,0), color: orange, black-text: false, size: 1.0) = {
  import draw: circle, content
  circle(pos, radius: size, fill: color, stroke: 2pt + white)
  content(pos,anchor: "mid", text(
    fill: if black-text { black } else { white },
    size: if size > 1.2 { 11pt } else  { 9pt },
   // weight: "bold",
    align(center, txt)
  ))
  content((pos.at(0)+litshift.at(0),pos.at(1)+litshift.at(1)),anchor: "text", text(
 //   fill: if black-text { black } else { white },
    size: if size > 1.2 { 11pt } else  { 9pt },
//    weight: "bold",
    align(left, lit ))
    )
}

#let mconnect(from, to, color) = {
  import draw: on-layer, line
  on-layer(-1, line(from, to, stroke: 3pt + color))
}

#let todo(body) = { 
  set text(blue) 
  [TODO:]
  body
}