#import "header.typ" :*

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  footer: self => box(fill:white)[ #self.info.author  - #self.info.institution],
  footer-right: self => {context utils.slide-counter.display() },
  config-info(
    title: [Theory overview of FCC],
    subtitle: [and Australian connections],
   author: [Michael Schmidt, Peter Skands],
   date: [10 December 2026], 
   institution: [UNSW Sydney, Monash University],
//    contact: [m.schmidt\@unsw.edu.au],
   // logo: [#image("assets/unsw.png")],
  ),
)

#let mbold(x)= text(weight:"bold",x)
#let full-slide(body,page:1) = slide(
  title: none,
  config: config-page(header: none, 
  margin: 0pt),
)[
  #image(width: 100%, height: 100%, fit: "contain", page: page,body)
]
#title-slide()
// = Precision neutrino physics 

== Overview
#image("assets/runplan.png")
#place(bottom+right,dy:-5mm,link("https://indico.cern.ch/event/1582427/",text(cl)[Grojean, FCC physics manifesto, 2025-09-16]))


//#full-slide("assets/Grojean_CERN_ATC_1.pdf",page:44)  

== Electroweak physics

// #grid(columns:(10cm,1fr),gutter:1em)[
// #image("assets/EWprecision.png")
// #place(bottom+right,dy:5mm,sciteA("Tab 2", "2505.00272"))
// ][
// #show table.cell: it => {
//   if it.x == 0 or it.y == 0 {
//     set text(white)
//     strong(it)
//   } else if it.body == [] {
//     // Replace empty cells with 'N/A'
//     pad(..it.inset)[_N/A_]
//   } else {
//     it
//   }
// }
#grid(columns:2, gutter:1em,align:top,box(fill:hl1b,inset:10pt,radius:10pt)[- $6 times 10^12$ Z bosons, $2 times 10^8$ W bosons
 
 - Z pole lineshape, WW threshold scan 
- #text(blue)[improvements in precision by $cal(O)(10^2)$ ]

- requires 
  - control of systematic uncertainties, \ e.g abs. luminosity to $cal(O)(10^(-4))$

  - improved theory calculations
  ],[
 #image("assets/Gabi-Zpole.png",width: 15cm)
#align(right)[#sciteA("Lichtenstein, MS, Valencia, Volkas","2312.09409")]
#place(top+left,[bilepton example])
])

// electroweak precision https://arxiv.org/pdf/2312.09409
// ]

#table(columns: 6,inset:10pt, stroke: none, align: horizon,fill: (x, y) =>
    if x == 0 or y == 0 { luma(240) },
table.header(text(red)[uncertainty ],[$m_Z$ (keV)],[$Gamma_Z$ (keV)],[$sin^2 theta_(w,ell)^("eff") (10^(-6))$], [$m_W$ (MeV)],[ $delta g_R^mu (10^(-4))$ ]),
[current], [$2000$], [$2300$], [$160$],[$9.9$],[$13.0$],
[FCCee stat (syst)], [$4.0 (101)$], [$4.0 (12)$], [$1.2(1.2)$],[$0.18 (0.16)$],[$0.18$]
)
#place(bottom+right,dy:5mm,
[
  #sciteA("", "2505.00272")
  #sciteA("", "hep-ex/0509008")
  #sciteA("", "2209.08078")
]
)


== Electroweak physics - new physics reach

#grid(columns:2,gutter:2em,[
  #image("assets/EWPO-op.png")
  #place(bottom+right,dy:-1mm,sciteA("Maura+", "2412.14241"))
],[
  #pause
  Indirect reach for SUSY scale $M$:

#text(18pt)[$frac(delta Gamma_(Z arrow.r ell ell),Gamma_(Z arrow.r ell ell))  prop g^2/(16pi^2) (m_Z/M)^2 thick 
   arrow.r thick M tilde 1 "TeV" (frac(delta Gamma \/Gamma,10^(-5)))^(-1/2)$]
  
  #box([
    #image("assets/susy.png",width:11cm)
  #text(hl1)[$delta Gamma_Z tilde 25$ keV probes $M tilde 1$ TeV]
  #place(top+right,sciteA("Knapen+","2407.13815"))
  #place(top+right,dy:10mm,dx:-1cm,text(12pt)[Wino + LH slepton] )
  ])
])


== Higgs physics 
#grid(columns:(1.2fr,1fr),gutter:1em,[
#box([
#image("assets/HiggsProduction.png",width:12cm)
#place(top+center,dx:-1.5cm,dy:2.5cm,image("assets/HZ.png",width:2.2cm))
#place(center+horizon,dx:2cm,dy:10mm,image("assets/VBF.png",width:2.2cm))])
- 3y at $sqrt(s)=240$ GeV, 5y at $sqrt(s)=365$ GeV

#text(blue)[- sensitivity to 2nd gen. quark couplings]

- $cal(O)(<1%)$ precision for couplings to EW gauge bosons, gluons, b, c, $tau$, $Gamma_H$ and $sigma_(Z H)$

// - Higgs mass $delta m_H tilde cal(O)(4 "MeV")$


 ],[
  #image("assets/HiggsCouplingsExp.png")
#place(bottom+right,dy:5mm,sciteA("", "2505.00272"))
])
- #text(blue,20pt)[$sigma_(Z H)$ sensitive to 3rd gen squarks #sciteA("Craig+","1411.0676"), and heavy neutral leptons #sciteA("Felkl,Lackner,MS","2211.15954")]



== Precise measurements of the top quark

run at $sqrt(s) =365$ GeV \ 
$arrow.r$ precision measurement of the *top quark*, the heaviest SM fermion

#align(center,box([
  #image("assets/top.png",width:20cm)
  #place(bottom+left,dy:3mm,scite("Prospects in Electroweak, Higgs and Top physics at FCC"))
]))
  
  // ])

// #grid(columns: (14cm,1fr),gutter:1em,align:top,[
//   #image("assets/top.png",width:14cm)
//   #place(bottom+left,dy:3mm,scite("Prospects in Electroweak, Higgs and Top physics at FCC"))
//   ],[
//   *top quark* \ has special role as heaviest SM fermion

  
//   ])
// // #v(1fr)
// #v(-1.5em)
// #grid(columns:(1fr,17cm),gutter:1em,[
//   #v(1fr)
//   #set text(gray)
//   Individual limits (solid) \
//   marginalised limits (shaded) 
// ],[
//   #image("assets/topEFT.png",width:17cm)
//   #place(bottom+right,dy:3mm,sciteA("","2503.11518"))
// ])





== What can we learn from precise Higgs measurements? - fermion mass generation

Does the Higgs generate the *masses of light fermions*? \ Is the Higgs coupling related to the mass $y_f = sqrt(2) m_f/v$?

#grid(columns:(1.5fr,1fr),gutter:1em,[
radiative mass generation for $b$ and $tau$ 
  #image("assets/FermionMassGeneration.png",width:100%)
$
  cal(L) supset -y_phi overline(L) phi^dagger psi_R -y_eta overline(psi) eta tau_R - a H eta^dagger phi -m_psi overline(psi) psi_R
$

],[#image("assets/Class1TauFig4L.png")
])

#place(top+right,sciteA("Baker, Cox, Volkas","2012.10458"))
#text(hl2)[Radiative origin for $tau$ and $b$ consistent with current observations]


== What can we learn from precise Higgs measurements? - electroweak phase transition

#grid(columns:(1fr,1fr),gutter:1em,[
*Higgs potential*
$
  V = m_h^2/2 h^2 + lambda_3/(3!) v h^3 + lambda_4/(4!) h^4
$
#image("assets/higgs_potential.pdf")
],[
Real scalar singlet model 
#sciteA("Huang+","1608.06619")
#text(16pt)[$
  cal(L) supset -m_s^2/2 S^2 - kappa/2 S^2 H^dagger H - lambda_s/4 S^4
$]

#image("assets/RealScalarModelEWPT.png")
#place(bottom+right,dy:-4cm,dx:-1cm,
text(orange,16pt)[First-order phase transition])

#place(bottom+right,sciteA("","2505.00272"))

])



  

== What can we learn from precise Higgs measurements? - exotic Higgs decays

#grid(columns:(1fr,1fr),gutter:1em,[
  Real scalar field extension - dark sector field 
$ cal(L) supset -kappa/2 S^2 H^dagger H $
#align(center,image("assets/darksector.png"))
  
],[
  #image("assets/darksector-result.png")
  #place(bottom+right,dy:4mm,sciteA("Ripllino+","2412.10141"))
])
  
 
// #grid(columns:2,[
// ],[
// #text(gray,16pt)[background free for decay lengts 1mm - 10m]

// ])

== Flavour physics 

#grid(columns: (15cm,1fr),gutter:1em,
[*Yields of heavy flavour* with $6 times 10^(12)$ $Z$ bosons

  #image("assets/HeavyFlavorYields.png")],[
      - about $10 times "Belle-II"$
  - lower than LHCb, but very clean
  - $b$/$tau$ boosted at FCCee with $expval(beta gamma) tilde 6$
  // no trigger loss, initial state flavour-tagging, 
])
#align(right,image("assets/BphysicsChannels.png"))

== Flavour physics - illustration with $b arrow.r s nu nu$ 
#grid(columns: (1fr,1.2fr),gutter:1em,align:top,[
Belle-II observed excess in $B^+ arrow.r K^+ nu overline(nu)$
#align(right,sciteA("Belle-II","2311.14647"))
Effective Hamiltonian for $b arrow.r s nu overline(nu)$
$
  cal(H) &= -frac(alpha G_F V_(t b) V_(t s)^*,sqrt(2) pi) (C_L cal(O)_L + C_R cal(O)_R) \
  cal(O)_L &= (overline(s) gamma_mu P_L b)(overline(nu) gamma^mu (1-gamma_5) nu)
$


],[
  #image("assets/BKnunu.png")
  #place(top+right,dy:-3mm,[#sciteA("Amhis+","2309.11353")#sciteA("","2505.00272")])
  ])
#pause
#set text(luma(120),18pt)
#v(-2em)Other examples include
- LFV heavy particle decays: $Z arrow.r ell ell'$ #sciteA("Calibbi+","2107.10273"); #h(1em) $h arrow.r ell ell'$ #sciteA("","2505.00272")
- scattering: $e e arrow.r ell ell'$ #sciteA("Li, MS","1809.07924"); #h(1em) $e e arrow.r ell ell' phi$ #sciteA("Li, MS","1907.06963")#sciteA("+Yao,Yuan","2104.04494")
- ...

== BSM searches - heavy neutral leptons
#grid(columns: (1fr,15cm), gutter: 3em,[
Heavy neutral leptons (HNLs) produce neutrino masses via seesaw mechanism
 $
  #image("assets/SS1.png",width:4cm)&  
  arrow.double & #image("assets/WeinbergDiagram.png",width:3cm)
  $
  $ m_nu =  - m_D M_N^(-1) m_D^T $ 
  #align(right,text(gray)[with $m_D= (y v)/sqrt(2)$])
],
box([
  #grid(columns:2,gutter:1em,[
    HNL mass $M_N$
    
    HNL mixing $|U_(mu N)| tilde m_D/M_N$
   
    ],image("assets/Nproduction.png"))

  #image("assets/HNLmu.png",width:15cm)

#place(bottom+right,sciteA("","2505.00272"))]))


== BSM searches - axion-like particles
#grid(columns: (17cm,1fr),gutter:1em,
[
  #image("assets/ALPphoton.png")
  #place(bottom+right,dy:5mm,sciteA("", "2505.00272"))
],[
  - FCC sensitive to heavy axion-like particles (ALPs)
// #pause 

  - Constraints model dependent
#image("assets/ALPbb.png")
#place(bottom+right,dy:5mm,
sciteA("Li, Qian, MS, Yuan","2402.14232"))
// ALP Fig 7 - https://arxiv.org/pdf/2402.14232
])


// #full-slide("assets/26-AIP-FCC-ee.pdf",page:1)  
== QCD at FCC-ee
#grid(columns: (34%, 66%), gutter: 10pt,
  [Though #text(rgb("#B22222"))[QCD] is not the driving force for FCC-ee, it is crucial for a huge range of studies.
#v(1em)

  #text(rgb("#B22222"))[▸ 70–80% of H, Z, W decays] have fully hadronic final states!
#v(1em)

  #box(image("assets/AU.png",width:1cm)) TH $arrow.l.r$ PH $arrow.l.r$ EXP connections? ],
  image("assets/qcd-diagram.png", width: 96%),
)
// #full-slide("assets/26-AIP-FCC-ee.pdf",page:2)  

== Some Main Aspects of QCD at FCC-ee
 #set enum(spacing: 35pt)
+ #text(rgb("#B22222"),weight:"bold")[Precise $alpha_s$ determination:] needed to accurately & precisely predict all SM cross sections & decay rates #text(luma(100))[(Higgs, top, EWPOs, …)]

+ #text(rgb("#B22222"),weight:"bold")[Higher-order ($"N"^n$LO, $"N"^n$LL) calculations (+ MC realisations!):] crucial to gain precise control over hadronic final states & jets

+ #text(rgb("#B22222"),weight:"bold")[Heavy/light quark & gluon separation:] key for multiple SM measurements #text(luma(100))[(flavour tagging — incl ML methodologies — substructure, Higgs Yukawas, …)] + BSM searches ($X → j j$, …)

+ #text(rgb("#B22222"))[#text(weight:"bold")[Non-perturbative QCD] (fragmentation, colour reconnection, …):]\ impacts hadronic final states: $e^+ e^- arrow.r W W, t overline(t)$ ($arrow.r$ jets), $m_W$, $m_"top"$


// #full-slide("assets/26-AIP-FCC-ee.pdf",page:3)  

== Meanwhile — Upcycling LEP data
// #set text(size: 15pt)
// #grid(columns: (70%, 30%), gutter: 5pt,
  // [
#v(-0.6cm)
    #text(weight:"bold")[Recent example:] #text(fill: rgb("#B22222"))[hot strings that cool down] #h(2em) #box(width:10cm,baseline:horizon,text(size: 10pt, fill: blue)[Berges, Floerchinger, Venugopalan (2018): Dynamics of entanglement in expanding quantum fields; Hunt-Smith, PS (2020): String fragmentation with a time-dependent tension])
// )

#text(fill: blue, weight: "bold")[Early string breaks ➤ more violent] than later string breaks

#text(fill: blue, weight: "bold")[➤ Higher $p_T$ & more strange] #text(luma(100))[(PhD project of  #text(weight:"bold",black)[J. Abidi]:  thermal & excited strings)]
#grid(columns: (53%, 47%), gutter: 10pt, align:top,
  image("assets/string-diagram2.png", width: 96%),
  [#set text(17pt)
  #text(weight:"bold")[Oct 2026:] Showed this to some people \@ MIT (#text(weight:"bold")[IAIFI, ee Alliance]):

  P. Harris, A. Novak, S. Rothman, Y. Zhao

  Two weeks later they sent back a (heavily AI-driven) preliminary measurement on archival LEP data!],
)
#place(bottom+right,dy:-2mm,dx:-4cm,grid(columns:(12cm,3cm),[
  #set align(center)
  #set text(17pt)
  #set par(spacing: 5mm)
  #text(fill: rgb("#B22222"), weight: "bold")[Great prospects for TH/EXP interplay!] \
  Proposals for new measurements ➤ archived $e^+ e^-$ data ➤ projections to FCC-ee!],image("assets/ee-logo.png", width: 100%)))

#place(bottom+center,dy:-2.5cm,dx:-2cm,text(15pt)[#set par(spacing:5mm) 
Example:
$
  kappa/kappa_0 prop 1+ sqrt(kappa_0)/tau
$])

// #full-slide("assets/26-AIP-FCC-ee.pdf",page:4)  

== Some points for discussion?
// #set text(size: 15pt)
// #set list(spacing: 4pt)
- #text(weight:"bold")[Jet Flavour Tagging]
  - #text(rgb("#B22222"))[Central \@ FCC-ee] + strong connections with LHC & precision QCD phenomenology.
  - E.g.: Quark/gluon discrimination (and — related — ML training on pure samples).
  - $H arrow.r g g \/ s s \/ c c$ & strange tagging, jet substructure (perturbative & hadrochemistry), …

- #text(weight:"bold")[B Physics (& $tau$ physics?)]
  - B-hadron fractions at Tera-Z; Opposite-side B tagging
  - Connections with Belle II $arrow.l.r$ LHC $arrow.l.r$ MC Modelling (Pythia, EvtGen, …)

- #text(weight:"bold")[Fragmentation from Belle II continuum to the Z pole] #text(rgb("#B22222"))[(+ archival LEP data)]
  - $arrow.l.r$ Precision hadronic physics & measurements, effects of colour reconnections, …

- #text(weight:"bold")[BSM searches:] neutrino mass mechanism, long-lived particle searches, ...

- #text(weight:"bold")[Higgs physics:] uncover mechanism of fermion mass generation, ...

- #text(weight:"bold")[Other theory / pheno connections? (Not intended to be exhaustive!)]
  - E.g.: Lattice $arrow.l.r$ MCs; #h(0.5em) QCD $arrow.l.r$ string theory; #h(0.5em) Amplitudes; #h(0.5em) Conformal EECs $arrow.l.r$ pQCD

#v(1fr)
#pause
#place(bottom+right,dy:2mm,text(hl1,size:24pt)[
//#set text(font: ("Libertinus Serif", "Noto Serif CJK SC"), fallback: false)

//ありがと!
// 谢谢！
 Thank you!]) 



#show: appendix

= Backup slides


== Higgs - HEPfit
// #grid(columns:(2fr,1fr),gutter:1em)[
#image("assets/HiggsCouplings.png")
#place(bottom+right,dy:5mm,sciteA("", "2505.00272"))
// ][

== Top quark EFT - HEPfit 

   #image("assets/topEFT.png",width:24cm)
   #place(bottom+right,dy:3mm,sciteA("","2503.11518"))

  