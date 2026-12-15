#import "/template.typ": *

#show: chapter.with(18)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
// A reaction arrow with a condition (Δ, electrolysis, catalyst) written over it, stretched to fit the condition.
#let over(c) = context {
  let w = measure(text(size: 7.5pt, c)).width
  box(inset: (x: 0.35em), $attach(stretch(arrow.r, size: #calc.max(2.2em.to-absolute(), w + 0.8em.to-absolute())), t: #text(size: 7.5pt, c))$)
}
#let rxnc(l, c, r) = align(center, block(above: 1.2em, below: 1.2em, box[#ce(l) #over(c) #ce(r)]))

= Representative Metals, Metalloids, and Nonmetals

This chapter is different from the last few. There aren't many equations to memorize or problems to grind. It's more of a tour of the periodic table, group by group, where we take everything we've learned so far (electron configurations, bonding, redox, acids and bases, equilibrium) and use it to explain how real elements actually behave. Why is sodium stored under oil? Why can't you put out a magnesium fire with a #ce("CO2") extinguisher? Why does nitrogen just sit there in the air and do nothing?

First we sort the representative elements into metals, metalloids and nonmetals and look at the trends within each group. Then we look at how the metals are pulled out of their ores, the structures of the metalloids and nonmetals, and then one element (or one family of compounds) at a time: hydrogen, carbonates, nitrogen, phosphorus, oxygen, sulfur, the halogens and the noble gases.

A lot of this chapter is *reactions*. Don't try to memorize every single one. The goal is to see the patterns, like "active metal + water gives hydroxide + #ce("H2")" or "nonmetal oxide + water gives an acid", so you can predict the reactions instead of memorizing them.

== Periodicity

- *Representative elements* - elements where the last electron goes into an s or p orbital. That's groups 1, 2 and 13-18, plus group 12
- *Transition elements* - elements where d orbitals are filling (groups 3-11). These are Chapter 19

Group 12 (zinc, cadmium, mercury) is a little weird. Its d subshell is already full ($(n-1)d^10$), and the last electron goes into an s orbital, so we count it as representative even though it sits in the middle of the d block.

The representative elements split into three kinds, as shown in @fig18-ptable:

- *Metals* - shiny, conduct electricity and heat, and tend to *lose* electrons to make cations. These are on the left and bottom
- *Metalloids* - look metallic but conduct electricity much worse than metals. They're *semiconductors*. They sit on the staircase between the metals and the nonmetals: B, Si, Ge, As, Sb and Te
- *Nonmetals* - don't conduct well and tend to *gain* electrons (making anions) or share them (making molecular compounds). These are on the upper right

#fig("figures/ptable-classes.svg", [The representative elements sorted into metals, metalloids and nonmetals. Group 12 counts as representative because its last electron goes into an s orbital. The transition metals (gray) are Chapter 19], width: 96%) <fig18-ptable>

When a metal reacts with a nonmetal, we usually get a *salt*, which is an ionic compound made of a cation and an anion (like NaCl). There are 20 representative metals that aren't radioactive, and most of them are too reactive to be found as the pure element in nature. They react with water and oxygen. The ones we *can* keep around as pure metals (Be, Mg, Zn, Cd, Hg, Al, Sn and Pb) mostly survive because they make a thin oxide coating that protects the rest of the metal.

- *Passivation* - when a thin oxide layer forms on a metal's surface and keeps the metal underneath from reacting any further

The trends inside each metal group are summed up in @tab18-groups, and the rest of this section goes through them one group at a time.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, left, center, left),
    [*Group*], [*Elements*], [*Usual ion*], [*Reactivity and notes*],
    [1, alkali metals], [Li, Na, K, Rb, Cs, Fr], [1+], [most reactive metals, reactivity goes *up* down the group],
    [2, alkaline earth metals], [Be, Mg, Ca, Sr, Ba, Ra], [2+], [less reactive than group 1, reactivity goes *up* down the group],
    [12], [Zn, Cd, Hg], [2+ (also #ce("Hg2^2+"))], [reactivity goes *down* down the group, Zn most and Hg least],
    [13], [(B), Al, Ga, In, Tl], [3+ (Tl: 1+)], [B is a metalloid, Al and Ga are amphoteric],
    [14], [(C, Si, Ge), Sn, Pb], [2+ or 4+], [only Sn and Pb are metals, the 2+ ion gets more stable down the group],
    [15], [(N, P, As, Sb), Bi], [3+], [only Bi is a metal, it reaches 5+ only with strong oxidizers],
  ),
  caption: [The representative metal groups. Elements in parentheses are in the group but aren't metals],
) <tab18-groups>

=== Group 1: The Alkali Metals

The alkali metals are lithium, sodium, potassium, rubidium, cesium and francium. Hydrogen is drawn at the top of group 1, but it's a nonmetal, so it gets its own section later.

Every alkali metal has one electron in its outer s orbital ($n s^1$). That one electron is really easy to lose, so:

- They have the *biggest atomic radii* and the *lowest first ionization energies* in their periods
- They always make *1+ ions*
- They're the most reactive metals, and reactivity goes *up* as you go down the group, since the outer electron is farther from the nucleus and easier to pull off

They're also soft (you can cut sodium with a knife) and really light. Lithium has the lowest density of any metal, 0.5 g/cm³, so it floats on paraffin oil!

They all react with water to make a hydroxide and hydrogen gas:

#rxn("2 Li(s) + 2 H2O(l) -> 2 LiOH(aq) + H2(g)")

Lithium does this calmly, sodium fizzes and skates around, and potassium and below can catch fire or explode. Because they react with water and air, alkali metals are stored under mineral oil, and they're made by electrolysis (next section).

Each one gives a flame a different color: lithium is *crimson*, sodium is *yellow* and the rest are *pale violet*. Sodium's yellow is also what's in sodium vapor street lights, which shine through fog better than most other lights.

=== Group 2: The Alkaline Earth Metals

The alkaline earth metals are beryllium, magnesium, calcium, strontium, barium and radium. They have two outer electrons ($n s^2$), so they make *2+ ions*.

Compared to the group 1 metal in the same period, they're smaller and have higher ionization energies (they have one more proton pulling on the electrons), so they're *less reactive*. But the trend inside the group is the same: reactivity goes *up* going down. Be and Mg are small enough that their compounds have some covalent character, so they don't act completely ionic.

- *Flame colors* - calcium and strontium are red, barium is green. This is where firework colors come from
- *Solubility* - a lot of alkaline earth salts are insoluble in water (carbonates, sulfates, phosphates)

Magnesium is the lightest metal we use for building things. It's protected by its oxide coating (passivation again), which is why a magnesium part doesn't just corrode away. But once it's lit, magnesium burns with a really bright white flame, which is why it's in flares and fireworks.

Careful! You can't put out a magnesium fire with a #ce("CO2") extinguisher. Burning magnesium is hot and reactive enough to pull the oxygen right off of #ce("CO2"):

#rxn("2 Mg(s) + CO2(g) -> 2 MgO(s) + C(s)")

So the "extinguisher" is actually feeding the fire. Water doesn't work either, since hot Mg reacts with water to make #ce("H2"). Mg fires get smothered with dry sand or a special powder.

=== Group 12

Group 12 is zinc, cadmium, mercury and copernicium. They all end in $n s^2 (n-1) d^10$ and make 2+ ions. When they lose those two s electrons, what's left is a *pseudo-noble gas configuration*, an 18-electron outer shell ($n s^2 n p^6 n d^10$) that's stable. Mercury can also make the #ce("Hg2^2+") ion, which is two #ce("Hg^+") stuck together by a Hg–Hg bond.

Unlike groups 1 and 2, the reactivity in group 12 goes *down* as you go down the group. Zinc is the most reactive and mercury is the least.

- *Zinc* - reacts with acids to make #ce("H2"). In air it coats itself with a protective layer of basic zinc carbonate. About half of all zinc made is used to protect other metals from corrosion (galvanized steel is steel coated in zinc). It's also in batteries and brass
- *Mercury* - the only metal that's a liquid at 25 °C. It's not active enough to react with HCl, but nitric acid (a strong oxidizer) dissolves it:

#rxn("3 Hg(l) + 8 HNO3(aq) -> 3 Hg(NO3)2(aq) + 4 H2O(l) + 2 NO(g)")

Cadmium and mercury compounds are both really toxic.

==== Sacrificial Anodes

Zinc protecting steel is an example of *cathodic protection*. We attach a more active metal to the metal we want to protect. The more active metal is easier to oxidize, so *it* gets oxidized (corrodes) instead, and the protected metal becomes the cathode, which doesn't corrode.

- *Sacrificial anode* - the more active metal that corrodes on purpose to save the other one. It has to be replaced eventually

The common ones are magnesium, aluminum and zinc. Magnesium has the most negative reduction potential, so it's the strongest driver and works best in fresh water, which doesn't conduct well. Zinc and aluminum work better in salt water. Aluminum is lighter and holds more charge, but its own oxide coating can passivate it and stop it from working. It doesn't have to be one of these three. Any metal that's more active works, so iron can protect copper.

==== Amalgams

- *Amalgam* - an alloy of mercury with another metal

Most metals dissolve in mercury. The main ones that don't are iron, platinum, tungsten and tantalum. Dental fillings used to be an amalgam that's about 50% mercury by weight. They're used less now because of worries about mercury, but the FDA, EPA and CDC all consider them safe for adults and kids over six, with allergy being the only real concern.

=== Group 13

Group 13 is boron, aluminum, gallium, indium and thallium. Boron is a metalloid that makes covalent compounds, so it's in the next section. The rest are metals.

- *Aluminum and gallium* - are *amphoteric*, so their oxides and hydroxides react with both acids and bases
- *Indium and thallium* - only act as bases
- *Gallium* - melts at about 30 °C, so it melts in your hand!

Aluminum is a great example of being amphoteric. It dissolves in acid like a normal metal, and it *also* dissolves in a strong base:

#rxn("2 Al(s) + 6 HCl(aq) -> 2 AlCl3(aq) + 3 H2(g)")
#rxn("2 Al(s) + 2 NaOH(aq) + 6 H2O(l) -> 2 Na[Al(OH)4](aq) + 3 H2(g)")

Aluminum usually makes 3+ ions. Thallium is the exception, where #ce("Tl^+") is more stable than #ce("Tl^3+"). That's from the *inert pair effect*.

- *Inert pair effect* - for the heavy elements at the bottom of groups 13, 14 and 15, the two outer s electrons tend to stay put. So these elements often make an ion with a charge *2 less* than the group number

Aluminum is so reactive that the only reason an aluminum can survives is its oxide coating. If you rub a little mercury on aluminum, the amalgam breaks up the oxide film, and the aluminum underneath corrodes fast. That's why you're not allowed to bring mercury on airplanes, which are mostly aluminum.

=== Group 14

In group 14, carbon is a nonmetal, silicon and germanium are metalloids, and only tin, lead and flerovium are metals.

Both tin and lead make 2+ and 4+ ions. The inert pair effect makes 2+ more stable as you go down, so #ce("Pb^2+") is the common lead ion. The 4+ compounds aren't really ionic. #ce("SnCl4") and #ce("PbCl4") are covalent liquids that boil at low temperatures, while #ce("SnCl2") is an ionic solid. So the higher the charge on the metal, the more covalent its compounds get.

Lead is a lot less reactive than tin. It only dissolves in hot concentrated acids.

Tin has two forms. White tin is the normal shiny metal, stable above 13.2 °C. Below 13.2 °C, gray tin is more stable, and it's a crumbly powder. If tin sits in the cold for a long time, it slowly turns into gray tin and falls apart. This is called *tin pest*.

Uses:

- *Tin* - tin plate (the coating on "tin" cans), bronze (Cu + Sn), and solder (Sn + Pb)
- *Lead* - lead storage batteries (car batteries)

=== Group 15

Bismuth is the only metal in group 15. It has five valence electrons, but it usually only loses three of them to make #ce("Bi^3+") (the inert pair effect again). It only gets to the full group oxidation state of 5+ with a really strong oxidizer.

== Occurrence and Preparation of the Representative Metals

Since most representative metals are too reactive to be found as the pure element, we have to make them from their compounds. Here's where they come from:

- *Li, Na, K* - silicate and phosphate minerals, and huge salt deposits (NaCl, KCl)
- *Group 2* - silicates, and (except beryllium) carbonates and sulfates. Beryllium comes from the mineral beryl, #ce("Be3Al2Si6O18")
- *Magnesium* - also from seawater
- *Aluminum* - clays and bauxite
- *Tin* - mostly cassiterite, #ce("SnO2")
- *Lead and thallium* - sulfide ores, or what those ores turn into when they weather

Getting a metal out of its compound means turning the metal ion back into the neutral metal, which means adding electrons. So making a metal is always a *reduction*. There are two ways to do it: use electricity (electrolysis) or use a chemical that's a good reducing agent (chemical reduction). @tab18-prep sums up which metals get made which way.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, left, left, left),
    [*Metal*], [*Starting compound*], [*Method*], [*Key reaction*],
    [Na], [molten NaCl], [electrolysis (Downs cell)], [#ce("2 NaCl(l) -> 2 Na(l) + Cl2(g)")],
    [Al], [#ce("Al2O3") (from bauxite)], [electrolysis (Hall–Héroult)], [#ce("Al2O3") in molten cryolite, Al at the cathode],
    [Mg], [#ce("MgCl2") (from seawater)], [electrolysis], [#ce("MgCl2(l) -> Mg(l) + Cl2(g)")],
    [Mg], [MgO], [chemical reduction (Pidgeon)], [#ce("Si(s) + 2 MgO(s) -> SiO2(s) + 2 Mg(g)")],
    [K, Rb, Cs], [molten chlorides], [chemical reduction], [Na reduces the chloride, metal vapor is boiled off],
    [Zn], [ZnS or #ce("ZnCO3")], [chemical reduction], [#ce("ZnO(s) + C(s) -> Zn(g) + CO(g)")],
    [Sn], [#ce("SnO2")], [chemical reduction], [#ce("SnO2(s) + 2 C(s) -> Sn(s) + 2 CO(g)")],
  ),
  caption: [How the main representative metals are made. The most reactive metals (hardest to reduce) need electrolysis],
) <tab18-prep>

=== Electrolysis

The ions of the group 1 and group 2 metals, and aluminum, are *really* hard to reduce. No cheap chemical reducing agent is strong enough. So we use electrolysis.

- *Electrolysis* - using electrical energy to force a reaction that wouldn't happen on its own

==== The Preparation of Sodium

Sodium is made by electrolyzing *molten* sodium chloride in a *Downs cell*, shown in @fig18-downs.

#rxnc("2 NaCl(l)", "electrolysis, 600 °C", "2 Na(l) + Cl2(g)")

The two half-reactions are:

- *Cathode (reduction)* - #ce("2 Na^+ + 2 e^- -> 2 Na(l)")
- *Anode (oxidation)* - #ce("2 Cl^- -> Cl2(g) + 2 e^-")

#fig("figures/downs-cell.svg", [A Downs cell. Chlorine gas bubbles off the central anode and goes up the middle, liquid sodium forms at the cathodes and floats up the sides, and an iron screen keeps the two apart so they can't react again], width: 90%) <fig18-downs>

Pure NaCl melts at 801 °C, which is really hot to keep running. So #ce("CaCl2") gets mixed in, which lowers the melting point to about 600 °C. That's just freezing point depression from Chapter 11! The liquid sodium is less dense than the molten salt, so it floats up and gets collected, and the #ce("Cl2") gas goes up the middle into storage. They have to be kept apart, because sodium and chlorine would just react right back into NaCl (violently).

Careful! You can't make sodium by electrolyzing *salt water*. In water, #ce("H^+") (really water itself) is way easier to reduce than #ce("Na^+"), so you just get #ce("H2") gas at the cathode instead of sodium. That's why the salt has to be molten, with no water around.

*Ex.* How many kilograms of chlorine gas does a Downs cell make while producing 1.00 kg of sodium?

*Solution*

+ From the equation, 2 mol Na come out with 1 mol #ce("Cl2"). Chain it from grams of Na to grams of #ce("Cl2"):
  $ 1000 #x("g Na") times (1 #x("mol Na"))/(22.99 #x("g Na")) times (1 #x("mol Cl2"))/(2 #x("mol Na")) times (70.90 "g Cl"_2)/(1 #x("mol Cl2")) = 1542 "g Cl"_2 $

#align(center, ans[1.54 kg #ce("Cl2")])

So for every kilogram of sodium, we get even more chlorine than sodium by mass. Both are useful, so nothing goes to waste.

==== The Preparation of Aluminum

Aluminum is made with the *Hall–Héroult process*. Charles Martin Hall came up with it in 1886 while he was a student at Oberlin College, and Paul Héroult came up with the same thing in France a month or two later, completely on his own.

The ore is bauxite, which is mostly AlO(OH) with a bunch of impurities. First it gets purified using the fact that aluminum is amphoteric. The bauxite dissolves in NaOH (the iron oxide impurities don't), then acid is added to bring back pure aluminum hydroxide:

#rxn("AlO(OH)(s) + NaOH(aq) + H2O(l) -> Na[Al(OH)4](aq)")
#rxn("Na[Al(OH)4](aq) + H3O^+(aq) -> Al(OH)3(s) + Na^+(aq) + 2 H2O(l)")

Heating the #ce("Al(OH)3") drives off water and leaves #ce("Al2O3"). The problem is that #ce("Al2O3") melts at 2050 °C, which is way too hot. So it's dissolved in molten *cryolite* (#ce("Na3AlF6")) with some #ce("CaF2"), which melts a lot lower. Then electrolysis makes aluminum metal at the cathode, and the oxide ions get oxidized at the carbon anodes, which makes #ce("O2"), CO and #ce("CO2") (the anodes slowly burn away).

==== The Preparation of Magnesium

Seawater is about 0.5% magnesium chloride, so the ocean is basically an endless magnesium mine. First we add calcium hydroxide (cheap, made from seashells) to precipitate the magnesium as #ce("Mg(OH)2"):

#rxn("MgCl2(aq) + Ca(OH)2(aq) -> Mg(OH)2(s) + CaCl2(aq)")

Then we filter it out, turn it back into pure #ce("MgCl2") with HCl, dry it, melt it and electrolyze it:

#rxn("Mg(OH)2(s) + 2 HCl(aq) -> MgCl2(aq) + 2 H2O(l)")
#rxnc("MgCl2(l)", "electrolysis", "Mg(l) + Cl2(g)")

A lot of plants don't do it this way anymore though. They use the Pidgeon process, which is in the next part.

=== Chemical Reduction

Electricity is expensive, so if there's a chemical reducing agent strong enough to do the job, that's the cheaper way.

Potassium, rubidium and cesium are made by reducing their molten chlorides with sodium metal. Wait, how can sodium reduce potassium if potassium is *more* reactive? The trick is that K, Rb and Cs boil at lower temperatures than Na, so their vapors escape. The reaction is an equilibrium, and pulling the metal vapor out shifts it to make more metal. That's Le Châtelier's principle from Chapter 13. For potassium:

#rxn("Na(l) + KCl(l) <=> NaCl(l) + K(g)")

==== The Preparation of Magnesium

The *Pidgeon process* reduces MgO with silicon at high temperature:

#rxnc("Si(s) + 2 MgO(s)", "Δ", "SiO2(s) + 2 Mg(g)")

This reaction is actually unfavorable, but the magnesium comes off as a vapor, and removing it keeps pulling the reaction forward (Le Châtelier again). Over 75% of the world's magnesium is made this way now, mostly in China.

*Ex.* How many grams of silicon does the Pidgeon process use to make 1.00 kg of magnesium?

*Solution*

+ The mole ratio is 1 mol Si : 2 mol Mg:
  $ 1000 #x("g Mg") times (1 #x("mol Mg"))/(24.31 #x("g Mg")) times (1 #x("mol Si"))/(2 #x("mol Mg")) times (28.09 "g Si")/(1 #x("mol Si")) = 577.8 "g Si" $

#align(center, ans[578 g Si])

==== The Preparation of Zinc

Zinc ores are usually zinc sulfide or zinc carbonate. Step one is getting them into zinc oxide. The sulfide gets *roasted* (heated in air), and the carbonate just gets heated:

#rxnc("2 ZnS(s) + 3 O2(g)", "Δ", "2 ZnO(s) + 2 SO2(g)")
#rxnc("ZnCO3(s)", "Δ", "ZnO(s) + CO2(g)")

Then carbon reduces the oxide. It's hot enough that zinc comes out as a gas:

#rxn("ZnO(s) + C(s) -> Zn(g) + CO(g)")

The zinc vapor still has some other metals in it, so it gets purified by distilling it, which separates by boiling point. Zinc boils at 907 °C. Arsenic (613 °C) and cadmium (767 °C) boil lower, so they come off first and get removed. Lead (1750 °C) and iron (2862 °C) boil way higher, so they stay behind when the zinc is boiled off.

==== The Preparation of Tin

Tin is made by heating cassiterite (#ce("SnO2")) with carbon, which is a pretty normal reduction. First the ore is roasted to get rid of volatile stuff like arsenic and sulfur, and washed with HCl to remove the other metal oxides. Then:

#rxnc("SnO2(s) + 2 C(s)", "above 1000 °C", "Sn(s) + 2 CO(g)")

The molten tin collects at the bottom of the furnace and gets poured out.

== Structure and General Properties of the Metalloids

The metalloids are boron, silicon, germanium, arsenic, antimony and tellurium. They look like metals (shiny, grayish) but they conduct electricity a lot worse than metals do. That makes them *semiconductors*, which is why silicon and germanium are what computer chips are made of.

Each one has its own personality, based on its electron configuration:

- *Boron* ($2s^2 2p^1$) - has 3 valence electrons but 4 valence orbitals, so it's always one short. It's usually +3, but it can have weird fractional oxidation states in compounds like the boron hydrides
- *Silicon* ($3s^2 3p^2$) - usually sp³ hybridized and tetrahedral, with an oxidation state of +4. Silicon has empty 3d orbitals, so it can accept electron pairs (act as a Lewis acid)
- *Arsenic and antimony* - mostly +3 or +5. Arsenic can also be −3 in arsenides. Antimony makes trihalides ($"SbX"_3$) with just enough halogen, and #ce("SbF5") or #ce("SbCl5") with extra #ce("F2") or #ce("Cl2"). With sulfur it makes #ce("Sb2S3") and #ce("Sb2S5")
- *Tellurium* - makes tellurides (#ce("Te^2-")) with metals. It's usually +2 or +4. It *can* be +6 (#ce("TeF6")), but it doesn't like to be

=== Structures of the Metalloids

In a metal, the atoms are just packed together in a sea of electrons. In the metalloids, the atoms are held together by actual *covalent bonds*, and each one has a specific structure, listed in @tab18-metalloids.

#figure(
  placement: top,
  table(
    columns: (auto, 1fr, auto),
    align: (left, left, center),
    [*Metalloid*], [*Structure*], [*Bonds per atom*],
    [Si, Ge], [diamond structure: each atom at the center of a tetrahedron of 4 others], [4],
    [As, Sb], [puckered (wavy) layers stacked on top of each other], [3],
    [Te], [long spiral chains], [2],
    [B], [#ce("B12") icosahedra (20 triangle faces, 12 corners) packed together], [5 in the icosahedron, plus bonds between icosahedra],
  ),
  caption: [The structures of the metalloids. The number of covalent bonds each atom makes goes down as the group number goes up],
) <tab18-metalloids>

Notice the pattern: Si and Ge (group 14) make 4 bonds, As and Sb (group 15) make 3, and Te (group 16) makes 2. That's just the number each one needs to fill its octet ($8 - "valence electrons"$).

Boron's structure is the strangest. Its crystals are built from icosahedra, a shape with 20 triangle faces and 12 corners, with a boron atom at every corner. All the B–B bonds in one icosahedron are the same length, about 176 pm. In the most common form of boron, the icosahedra are packed together kind of like cubic closest packing. Pure crystalline boron is transparent.

=== Occurrence, Preparation, and Compounds of Boron and Silicon

*Boron* is rare. It's less than 0.001% of the earth's crust, and it's only found combined with oxygen, mostly as boric acid, #ce("B(OH)3"), and borax, #ce("Na2B4O7·10H2O").

Pure boron doesn't do much at room temperature. It reacts with #ce("F2") (to make #ce("BF3")) and with #ce("O2") (to make #ce("B2O3")), and hot concentrated nitric or sulfuric acid oxidizes it to #ce("B2O3"). It doesn't react with acids that aren't oxidizers.

To make boron, we reduce boron oxide with magnesium:

#rxn("B2O3(s) + 3 Mg(s) -> 2 B(s) + 3 MgO(s)")

That gives a brown, amorphous (non-crystalline) powder that's about 95-98.5% boron. The MgO gets washed out with HCl. For really pure boron, we reduce boron trichloride with hydrogen at high temperature:

#rxnc("2 BCl3(g) + 3 H2(g)", "1500 °C", "2 B(s) + 6 HCl(g)")

This one is endothermic ($Delta H degree = 253.7$ kJ), which is part of why it needs such a high temperature.

*Silicon* is the opposite of rare. It's about a quarter of the earth's crust by mass, second only to oxygen. The name comes from the Latin word _silex_, for flint. It's never found as the pure element. Almost every rock is made of #ce("SiO4") tetrahedra, with silicon in the middle bonded to four oxygens, and Si–O–Si bonds holding them together.

To make silicon, we reduce silicon dioxide (sand) with carbon or magnesium:

#rxnc("SiO2(s) + 2 C(s)", "Δ", "Si(s) + 2 CO(g)")
#rxnc("SiO2(s) + 2 Mg(s)", "Δ", "Si(s) + 2 MgO(s)")

For computer chips and solar cells, the silicon has to be *crazy* pure, so it gets *zone refined*. A heater makes a thin molten band in a rod of silicon and slowly moves it from one end to the other. Impurities would rather stay dissolved in the liquid than freeze into the solid, so the molten zone drags them along to one end. Then that end is cut off. After this there's no more than one impurity atom for every million silicon atoms.

Silicon is protected by a thin #ce("SiO2") film (passivation), so it doesn't react with much. A hot, strong base gets through it though:

#rxn("Si(s) + 4 OH^-(aq) -> SiO4^4-(aq) + 2 H2(g)")

Silicon also reacts with all the halogens at high temperatures to make volatile tetrahalides like #ce("SiF4"). Unlike carbon, silicon basically doesn't make double or triple bonds.

Since silicon has empty d orbitals, it can act as a Lewis acid and take in more than four electron pairs. For example, #ce("SiF4") grabs two more fluoride ions:

#rxn("2 NaF(s) + SiF4(g) -> Na2SiF6(s)")

The #ce("SiF6^2-") ion is octahedral, with sp³d² silicon in the middle (we did sp³d² hybrids in Chapter 8).

==== Boron and Silicon Halides

All four boron trihalides (#ce("BF3"), #ce("BCl3"), #ce("BBr3"), #ce("BI3")) are sp² hybridized and trigonal planar, so they're nonpolar. Going down the halogens they go from gas to solid: #ce("BF3") and #ce("BCl3") are colorless gases, #ce("BBr3") is a liquid and #ce("BI3") is a white solid. That's just London forces getting stronger as the molecules get bigger (Chapter 10).

All of them except #ce("BF3") react with water to make boric acid and the hydrogen halide:

#rxn("BCl3(g) + 3 H2O(l) -> B(OH)3(aq) + 3 HCl(aq)")

Boron in these only has 6 electrons around it, so it really wants an electron pair. #ce("BF3") is a classic Lewis acid. It grabs a fluoride ion from HF to make the tetrafluoroborate ion:

#rxn("BF3(aq) + HF(aq) + H2O(l) -> H3O^+(aq) + BF4^-(aq)")

Silicon makes all four tetrahalides ($"SiX"_4$). Silicon tetrachloride is made by heating sand and carbon in chlorine:

#rxnc("SiO2(s) + 2 C(s) + 2 Cl2(g)", "Δ", "SiCl4(g) + 2 CO(g)")

#ce("SiCl4") is covalent, tetrahedral and nonpolar. It's a colorless liquid that boils at 57 °C. Every silicon tetrahalide except #ce("SiF4") reacts hard with water. #ce("SiCl4") makes #ce("Si(OH)4") (also written #ce("H4SiO4")), which isn't stable and slowly loses water to become #ce("SiO2").

Hydrogen fluoride is special because it reacts with silicon dioxide:

#rxn("SiO2(s) + 4 HF(g) -> SiF4(g) + 2 H2O(l)")

This is exothermic ($Delta H degree = -191.2$ kJ). The Si–F bond is even stronger than the Si–O bond, so HF can steal silicon away from oxygen. That makes HF the only common acid that eats glass (glass is mostly #ce("SiO2")). Every other acid can be stored in glass bottles, but HF has to go in plastic.

==== Boron and Silicon Oxides and Derivatives

Boron burns in oxygen at 700 °C to make boron oxide, #ce("B2O3"). Its main use is in *borosilicate glass* (like Pyrex), which doesn't crack when it heats up or cools down quickly. Boron oxide reacts with water to make boric acid:

#rxn("B2O3(s) + 3 H2O(l) -> 2 B(OH)3(aq)")

Boric acid is planar, with sp² boron and 120° bond angles. The weird thing about it is that it's an acid *without* giving up one of its own H's. It's a Lewis acid. The boron grabs an #ce("OH^-") from a water molecule, and that water's leftover #ce("H^+") is what makes the solution acidic:

#rxn("B(OH)3(aq) + 2 H2O(l) <=> B(OH)4^-(aq) + H3O^+(aq)")

$K_a = 5.8 times 10^(-10)$, so it's a really weak acid. Weak enough that it's used as an eyewash.

*Ex.* What is the pH of 0.10 _M_ boric acid?

*Solution*

+ Set up the equilibrium. Let $x = [#ce("H3O^+")] = [#ce("B(OH)4^-")]$. Since $K_a$ is so tiny, $x$ is way smaller than 0.10, so $0.10 - x approx 0.10$:
  $ K_a = x^2 / 0.10 = 5.8 times 10^(-10) $
+ Solve for x:
  $ x = sqrt((5.8 times 10^(-10))(0.10)) = 7.6 times 10^(-6) M $
+ Check the assumption: $(7.6 times 10^(-6))\/0.10 = 0.0076%$, way under 5%, so it's fine. Then:
  $ "pH" = -log(7.6 times 10^(-6)) = 5.12 $

#align(center, ans[pH = 5.12])

That's barely acidic for a 0.10 _M_ acid. For comparison, 0.10 _M_ acetic acid has a pH around 2.9.

When boric acid is heated, it loses water in steps. At about 100 °C it turns into metaboric acid, #ce("HBO2"). At about 150 °C it turns into tetraboric acid, #ce("H2B4O7"). Heat it even more and all the water leaves, so you end up back at #ce("B2O3").

- *Borates* - salts of the boron oxyacids. They go from the simple #ce("BO3^3-") ion all the way to long chains and rings of B and O, like #ce("CaB2O4") (an infinite chain), #ce("KB5O8·4H2O") and #ce("Na2B4O7·10H2O")

The most important one commercially is *borax*, which is more accurately written #ce("Na2[B4O5(OH)4]·8H2O"). It's used in some laundry detergents. It comes from dry lake beds (like Searles Lake in California) or from the mineral kernite, #ce("Na2B4O7·4H2O").

*Silicon dioxide*, #ce("SiO2"), is called *silica*. Its crystal form is quartz, which is hard, brittle and colorless. Amethyst is just quartz with a tiny bit of #ce("Fe^3+") in it that makes it purple. Opal is silica that's amorphous instead of crystalline.

Quartz melts at about 1600 °C. When it cools, it doesn't go back into a crystal. It turns into *glass*, which is a random network of #ce("SiO4") tetrahedra with no long-range order. Pure silica glass lets UV light through really well, and it barely expands when it's heated, so it doesn't crack from quick temperature changes.

Here's a question though. Carbon and silicon are in the same group, so why is #ce("CO2") a gas while #ce("SiO2") is a rock? It comes down to π bonds:

- *#ce("CO2")* - carbon is small and makes strong π bonds, so it makes two C=O double bonds and that's it. Each #ce("CO2") is a separate small molecule, held to the others only by weak London forces, so it's a gas
- *#ce("SiO2")* - silicon is too big to make good π bonds with oxygen. So instead of two double bonds, each Si makes four *single* bonds to four different O atoms. Every O bridges two Si atoms, and the whole crystal is one giant covalent network. Breaking it means breaking strong Si–O bonds, so it melts really high

- *Silicates* - compounds where silicon sits in #ce("SiO4") tetrahedra linked in different ways (chains, sheets, 3D networks), with metal cations in between. Most minerals and ceramics are silicates

== Structure and General Properties of the Nonmetals

The nonmetals are hydrogen, carbon, nitrogen, phosphorus, oxygen, sulfur, selenium, the halogens and the noble gases. They act pretty much the opposite of metals:

- When a nonmetal reacts with a *metal*, the compound is usually *ionic*
- When a nonmetal reacts with another *nonmetal*, the compound is *covalent* and molecular. These tend to be gases, liquids or solids that evaporate easily
- Nonmetals don't make simple cations. They make simple *anions*, like #ce("Cl^-"), #ce("N^3-") and #ce("Se^2-")

The oxidation states each nonmetal can have are shown in @fig18-oxstates. A few patterns pop out. The most positive state is the group number minus 10 (like +5 for N and +7 for Cl), and the most negative state is the group number minus 18 (like −3 for N and −1 for Cl). Fluorine is the most electronegative element, so it's always −1. Oxygen is almost always −2 or −1 (the one exception is #ce("OF2"), where it's +2, since F is the only thing that can pull electrons away from O).

#fig("figures/oxidation-states.svg", [The common oxidation states of the nonmetals. The top of each line is the group number minus 10, and the bottom is the group number minus 18. F and O are missing their positive states because almost nothing is more electronegative than them], width: 90%) <fig18-oxstates>

Why does nitrogen only make #ce("NF3"), while phosphorus makes both #ce("PF3") and #ce("PF5")? The first element in each group is different from the rest:

- *No expanded octets* - the first element only has four valence orbitals (one 2s and three 2p). It can't use d orbitals, so it can't go over 8 electrons. Phosphorus has empty 3d orbitals, so it can
- *Lots of π bonds* - the first element is small, so its p orbitals overlap really well side to side. That's why C, N and O make double and triple bonds easily, and Si, P and S mostly don't

The nonmetals do a lot of *redox* chemistry. They act as oxidizing agents with metals and with each other:

#rxn("4 Fe(s) + 3 O2(g) -> 2 Fe2O3(s)")
#rxn("S(s) + O2(g) -> SO2(g)")
#rxn("Cl2(g) + 2 I^-(aq) -> I2(s) + 2 Cl^-(aq)")
#rxn("2 As(s) + 3 Br2(l) -> 2 AsBr3(s)")
#rxn("2 F2(g) + 2 OH^-(aq) -> OF2(g) + 2 F^-(aq) + H2O(l)")

Most nonmetal oxides are *acidic oxides*, meaning they react with water to make acids. (Metal oxides do the opposite and make bases.)

#rxn("SO2(g) + H2O(l) -> H2SO3(aq)")
#rxn("N2O5(s) + H2O(l) -> 2 HNO3(aq)")

Sometimes it's a little more complicated, like with #ce("NO2"). The nitrogen is +4, and when it reacts with water, some of it goes up to +5 (in #ce("HNO3")) and some goes down to +2 (in NO). This is a *disproportionation*:

#rxn("3 NO2(g) + H2O(l) -> 2 HNO3(aq) + NO(g)")

- *Disproportionation* - a redox reaction where the same element is both oxidized and reduced

A few nonmetal oxides don't make acids at all: CO, #ce("N2O") and NO.

Nonmetals also make compounds with hydrogen, like HCl, #ce("H2S") and #ce("NH3"). Out of all of those, only HCl, HBr and HI are strong acids. The acidity of these binary hydrogen compounds goes *up* going across a period (#ce("NH3") < #ce("H2O") < HF) and *up* going down a group (HF < HCl < HBr < HI), just like we saw in Chapter 14.

=== Structures of the Nonmetals

Metals are just atoms packed tightly together, with their electrons spread out over the whole solid (delocalized). That's why they conduct. Nonmetals have their electrons *localized* in covalent bonds, and a lot of them are made of separate molecules. That's why they don't conduct.

- *Noble gases* - single atoms (monatomic)
- *H₂, N₂, O₂, F₂, Cl₂* - diatomic gases
- *Br₂* - a diatomic liquid
- *I₂* - a diatomic solid

The halogens go from gas to liquid to solid going down the group because the molecules get bigger, which means more electrons and stronger London forces (Chapter 10).

Some nonmetals come in more than one form. Oxygen can be #ce("O2") or #ce("O3") (ozone). Phosphorus is usually described as white, red or black phosphorus. These are called *allotropes*.

- *Allotropes* - different forms of the same element, with the atoms bonded together in different ways

Nonmetals reach an octet by sharing electrons, and the number of bonds they make is $8 - "valence electrons"$. So group 15 makes three bonds, group 16 makes two and group 17 makes one. That's the same pattern we saw for the metalloids.

=== Carbon

Carbon has a bunch of allotropes. The two classic ones are diamond and graphite, shown in @fig18-carbon.

#fig("figures/diamond-graphite.svg", [Diamond (left) is a 3D network where every carbon is bonded to four others in a tetrahedron. Graphite (right) is flat sheets of six-membered rings, where every carbon is bonded to three others, and the sheets are only held together by weak London forces], width: 92%) <fig18-carbon>

- *Diamond* - every carbon is sp³ hybridized and bonded to four others in a tetrahedron. That makes one huge 3D covalent network. To melt it you'd have to break tons of strong C–C bonds, so it melts around 4400 °C, and it's the hardest natural substance
- *Graphite* - every carbon is sp² hybridized and bonded to three others in a flat sheet of hexagons. The leftover p orbital on each carbon overlaps with its neighbors to make delocalized π bonds over the whole sheet, so electrons can move along the sheet and graphite *conducts electricity*. The sheets are stacked and only held together by weak London forces, so they slide past each other easily. That's why graphite is soft and slippery, and why pencil "lead" (it's actually graphite) rubs off onto paper

There are also some impure, mostly amorphous forms of carbon, made by heating things without enough air:

- *Carbon black* - from burning methane with too little oxygen. Used in ink and tires
- *Charcoal* - from heating wood without air
- *Coke* - from heating coal without air. Used to reduce metal ores

In 1985, chemists found a whole new allotrope: *buckminsterfullerene*, #ce("C60"). It's 60 carbon atoms arranged in a hollow ball of hexagons and pentagons, just like a soccer ball. It's named after Buckminster Fuller, the architect who designed geodesic domes that look the same.

==== Nanotubes and Graphene

- *Graphene* - one single layer of graphite, only one atom thick

Graphene was first isolated in 2003, and Andre Geim and Konstantin Novoselov got the 2010 Nobel Prize in Physics for it. Their method was amazingly simple: they peeled layers off a chunk of graphite with tape until there was only one layer left. Now it's also made by depositing carbon on metal surfaces like ruthenium, iridium or copper, or by growing it on silicon carbide. It's a hexagon network of sp² carbons, and the resonance (delocalized π electrons) is why it conducts so well.

- *Carbon nanotube* - a graphene sheet rolled up into a tube

Depending on exactly how the sheet is rolled, a nanotube can be a conductor or a semiconductor. Nanotubes are super strong for how light they are and are already used in some sporting goods and mixed into plastics to make them stronger.

=== Phosphorus

The name phosphorus comes from Greek words meaning "light bringing", because white phosphorus glows in the dark as it slowly reacts with air.

- *White phosphorus* - a waxy solid made of separate #ce("P4") molecules, where the four P atoms are at the corners of a tetrahedron. It melts at 44.2 °C and boils at 280 °C. It's the most reactive form, it's very toxic, and it catches fire in air on its own, so it has to be stored under water
- *Red phosphorus* - made by heating white phosphorus to 270-300 °C without air. It's the same #ce("P4") tetrahedra, but one P–P bond in each is broken and they link up into long polymer chains. That makes it much less reactive, basically nontoxic, and it melts around 600 °C

Why is white phosphorus so reactive? In a #ce("P4") tetrahedron the P–P–P bond angles are only 60°, which is *way* smaller than the normal angle. The bonds are strained, so they break easily. Red phosphorus has less strain.

=== Sulfur

Sulfur is a yellow solid, and it's made of #ce("S8") molecules: rings of eight sulfur atoms shaped like a crown.

- *Rhombic sulfur* - the stable form at room temperature
- *Monoclinic sulfur* - the stable form from 96 °C up to its melting point of 119 °C. When it cools back to room temperature, it slowly turns back into rhombic sulfur

Rhombic sulfur melts at 113 °C if you heat it fast enough that it doesn't have time to turn into the monoclinic form first.

@fig18-sulfur shows what happens when you keep heating sulfur. At first the liquid is runny and yellow, since it's still just #ce("S8") rings sliding past each other. Then, above about 230 °C, the rings break open and the pieces link up into long chains. Long chains get tangled up in each other, so the liquid turns dark and gets super thick (viscous). If you pour this hot liquid into cold water, the chains get frozen in place before they can turn back into rings, and you get rubbery *plastic sulfur*.

#fig("figures/sulfur-heating.svg", [What sulfur does as it's heated. The weird part is in the middle: the liquid gets *thicker* as it gets hotter, because the #ce("S8") rings break open and the pieces join into long tangled chains], width: 92%) <fig18-sulfur>

Sulfur boils at 445 °C, and the vapor has #ce("S2"), #ce("S6") and #ce("S8") molecules in it. By about 1000 °C it's almost all #ce("S2"). Just like #ce("O2"), #ce("S2") has unpaired electrons, so it's paramagnetic.

== Occurrence, Preparation, and Compounds of Hydrogen

Hydrogen is the most abundant element in the universe. About 90% of all the atoms in the universe are hydrogen! On Earth, almost all of it is tied up in compounds, and water is the most common one.

Hydrogen has three isotopes, and they're the only isotopes with their own names:

- *Protium* (#super[1]H) - one proton, no neutrons. This is basically all hydrogen
- *Deuterium* (#super[2]H or D) - one proton, one neutron. About 1 out of every 7000 H atoms
- *Tritium* (#super[3]H or T) - one proton, two neutrons. It's radioactive, and only about 1 out of every $10^18$ H atoms

Deuterium is made by electrolyzing water over and over. #ce("H2O") gets electrolyzed a little faster than #ce("D2O"), so the heavy water (#ce("D2O")) slowly builds up in what's left. Tritium mostly comes from nuclear reactions. The heavier isotopes also have lower vapor pressures, so when liquid hydrogen evaporates, D and T get concentrated in the last bit of liquid left.

=== Preparation of Hydrogen

Hydrogen in nature is always bonded to something, so to get #ce("H2") we have to break bonds. There are four main ways.

==== From Steam and Carbon or Hydrocarbons

If we blow steam over red-hot coke (carbon) at 1000 °C, we get a mix of CO and #ce("H2") called *water gas*:

#rxnc("C(s) + H2O(g)", "1000 °C", "CO(g) + H2(g)")

To get even more hydrogen, the water gas gets reacted with more steam over a catalyst. This turns the CO into #ce("CO2") and makes more #ce("H2"), and it's called the *water gas shift reaction*:

#rxn("CO(g) + H2O(g) -> CO2(g) + H2(g)")

Most hydrogen is actually made from natural gas or petroleum reacting with steam over a nickel catalyst. For propane:

#rxnc("C3H8(g) + 3 H2O(g)", "catalyst, 900 °C", "3 CO(g) + 7 H2(g)")

==== Electrolysis

Passing a direct current through water that has an electrolyte in it (like a little #ce("H2SO4"), so it conducts) splits it into hydrogen at the cathode and oxygen at the anode:

#rxnc("2 H2O(l)", "electrolysis", "2 H2(g) + O2(g)")

Since the equation makes 2 mol #ce("H2") for every 1 mol #ce("O2"), you get *twice the volume* of hydrogen as oxygen (equal moles of gas take up equal volumes, from Chapter 9).

==== Reaction of Metals with Acids

This is the easiest way to make a little hydrogen in a lab. Any metal that's more active than hydrogen (lower reduction potential) can reduce the #ce("H^+") in a dilute acid. For iron in hydrochloric acid:

#rxn("Fe(s) + 2 H3O^+(aq) + 2 Cl^-(aq) -> Fe^2+(aq) + 2 Cl^-(aq) + H2(g) + 2 H2O(l)")

The chloride ions are spectators, so the net ionic equation is just:

#rxn("Fe(s) + 2 H3O^+(aq) -> Fe^2+(aq) + H2(g) + 2 H2O(l)")

==== Reaction of Ionic Metal Hydrides with Water

The really active metals make *ionic hydrides*, where hydrogen is the #ce("H^-") anion (hydride). Hydride is a super strong base, so it rips an #ce("H^+") off of water and makes #ce("H2"):

#rxn("CaH2(s) + 2 H2O(l) -> Ca^2+(aq) + 2 OH^-(aq) + 2 H2(g)")

Metal hydrides are expensive, but they pack a lot of hydrogen into a small, light solid. That makes them perfect when space and weight matter, like for inflating life jackets, life rafts and military balloons.

*Ex.* A life raft uses #ce("CaH2") to fill itself with hydrogen. What volume of #ce("H2") does 10.0 g of #ce("CaH2") make at 25 °C and 1.00 atm?

*Solution*

+ Moles of #ce("H2"). The molar mass of #ce("CaH2") is $40.08 + 2(1.008) = 42.09$ g/mol, and each mol of #ce("CaH2") makes 2 mol #ce("H2"):
  $ 10.0 #x("g CaH2") times (1 #x("mol CaH2"))/(42.09 #x("g CaH2")) times (2 "mol H"_2)/(1 #x("mol CaH2")) = 0.4752 "mol H"_2 $
+ Volume from the ideal gas law (Chapter 9), with T = 298.15 K:
  $ V = (n R T)/P = ((0.4752 #x("mol"))(0.08206 "L" dot #x("atm") \/ (#x("mol") dot #x("K")))(298.15 #x("K")))/(1.00 #x("atm")) = 11.6 "L" $

#align(center, ans[11.6 L #ce("H2")])

So 10 g of solid, about two teaspoons, turns into more than 11 liters of gas.

=== Reactions

Hydrogen doesn't do much at room temperature, but it reacts with a lot of things when it's heated. About two-thirds of all the hydrogen made goes into making ammonia (for fertilizer and nitric acid). Another big use is *hydrogenation*, adding #ce("H2") to the double bonds in vegetable oils to make solid fats like margarine.

Hydrogen is also a really clean fuel, because the only thing it makes when it burns is water. Burning it gives off 286 kJ for every mole of water formed, and an oxygen-hydrogen torch gets up to 2800 °C.

Where does hydrogen belong on the periodic table? It has one valence electron like group 1, so it can lose it to make #ce("H^+"). But it's also one electron short of a full shell like group 17, so it can gain one to make #ce("H^-") or share one in a single covalent bond. It acts like both, depending on what it reacts with.

==== Reactions with Elements

@tab18-h2 shows how hydrogen reacts with different elements. When hydrogen reacts with a nonmetal, the reaction gets *more exothermic* as the nonmetal gets more electronegative. With fluorine it explodes, even in the dark.

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    [*Reaction*], [*Comments*],
    [#ce("H2 + 2 M -> 2 MH") and #ce("H2 + M -> MH2")], [ionic hydrides of group 1 and Ca, Sr, Ba. They react with water: #ce("MH + H2O -> MOH + H2")],
    [#ce("H2 + C ->") no reaction], [],
    [#ce("3 H2 + N2 -> 2 NH3")], [needs high pressure and temperature, and the yield is low],
    [#ce("2 H2 + O2 -> 2 H2O")], [really exothermic, can explode],
    [#ce("H2 + S -> H2S")], [needs heat, and the yield is low],
    [#ce("H2 + X2 -> 2 HX")], [X = F, Cl, Br or I. Explodes with #ce("F2"), low yield with #ce("I2")],
  ),
  caption: [How hydrogen reacts with other elements],
) <tab18-h2>

==== Reaction with Compounds

Hydrogen is a reducing agent, so it can pull the oxygen off of a lot of hot metal oxides, leaving the metal and making water vapor. For example, hot copper(II) oxide turns into copper metal:

#rxnc("CuO(s) + H2(g)", "Δ", "Cu(s) + H2O(g)")

Sometimes the metal only gets partly reduced. Manganese goes from +4 to +2, not all the way to 0:

#rxnc("MnO2(s) + H2(g)", "Δ", "MnO(s) + H2O(g)")

=== Hydrogen Compounds

Every nonmetal except the noble gases makes compounds with hydrogen. Here are the important ones.

==== Nitrogen Hydrogen Compounds

*Ammonia*, #ce("NH3"), is by far the most important. In the lab, it's made by heating an ammonium salt with a strong base (like #ce("NH4Cl + NaOH")), or by reacting a nitride with water:

#rxn("Mg3N2(s) + 6 H2O(l) -> 3 Mg(OH)2(s) + 2 NH3(g)")

In industry, it's made with the *Haber process*, which combines nitrogen and hydrogen directly:

#rxnc("N2(g) + 3 H2(g)", "catalyst", "2 NH3(g)")

The arrow should really be an equilibrium arrow. This reaction is exothermic ($Delta H degree = -92$ kJ), so Le Châtelier says lower temperatures give more ammonia, but then it's too slow. So the Haber process uses high pressure (fewer moles of gas on the product side), a catalyst, and a temperature that's a compromise.

Ammonia is a colorless gas with a sharp smell. It boils at −33 °C, and it has a high enthalpy of vaporization, which is why it's used as a refrigerant. It's crazy soluble in water: 658 L of ammonia gas (at STP) dissolves in just 1 L of water! It's a Brønsted base (Chapter 14), and it's a much weaker acid than water. It burns in air to make NO and water, and hot ammonia and #ce("NH4^+") are reducing agents.

Two other nitrogen-hydrogen compounds come from ammonia:

- *Chloramine*, #ce("NH2Cl") - made from ammonia and hypochlorite (bleach):

#rxn("NH3(aq) + OCl^-(aq) -> NH2Cl(aq) + OH^-(aq)")

Careful! This is why you never mix bleach with ammonia cleaners. The chloramine fumes are toxic.

- *Hydrazine*, #ce("N2H4") - made by reacting chloramine with a lot of extra ammonia at low temperature:

#rxn("NH2Cl(aq) + NH3(aq) + OH^-(aq) -> N2H4(aq) + Cl^-(aq) + H2O(l)")

Hydrazine is weird. Making it from the elements is really unfavorable ($Delta G degree_f = 149.2$ kJ/mol, so it's positive), but once you have it, it's pretty stable. It's a colorless liquid that fumes in air. It melts at 2 °C, boils at 113.5 °C and has a density of 1.00 g/mL. It's a weaker base than ammonia and makes salts with #ce("N2H5^+") and #ce("N2H6^2+") ions. When it burns, it gives off a *ton* of energy, which is why some rockets use it as fuel:

#rxn("N2H4(l) + O2(g) -> N2(g) + 2 H2O(l)")

That's $Delta H degree = -621.5$ kJ per mole of hydrazine.

==== Phosphorus Hydrogen Compounds

*Phosphine*, #ce("PH3"), is the phosphorus version of ammonia. Unlike ammonia, we can't make it by just combining the elements. Instead, it's made from a phosphide and acid, or from white phosphorus and hot concentrated base:

#rxn("AlP(s) + 3 H3O^+(aq) -> PH3(g) + Al^3+(aq) + 3 H2O(l)")
#rxn("P4(s) + 4 OH^-(aq) + 2 H2O(l) -> 2 HPO3^2-(aq) + 2 PH3(g)")

That second one is another disproportionation. Phosphorus starts at 0, and half of it goes down to −3 (in #ce("PH3")) and half goes up to +3 (in #ce("HPO3^2-")).

Phosphine is a colorless, really poisonous gas that smells like fish. It burns in air, and heat breaks it apart (#ce("4 PH3 -> P4 + 6 H2")). It's used to fumigate grain and in making semiconductors. It's a much weaker base than ammonia. It does make phosphonium salts like #ce("PH4Cl") and #ce("PH4I"), but they fall apart in water.

==== Sulfur Hydrogen Compounds

*Hydrogen sulfide*, #ce("H2S"), is a colorless gas that smells like rotten eggs. It's as toxic as hydrogen cyanide! And it's extra dangerous because breathing it numbs your sense of smell, so you stop smelling it right when the concentration is getting deadly.

Making it directly from #ce("H2") and S has a low yield, so it's made by reacting a metal sulfide with acid:

#rxn("FeS(s) + 2 H3O^+(aq) -> Fe^2+(aq) + H2S(g) + 2 H2O(l)")

Sulfur in #ce("H2S") is −2, which is as low as it goes, so #ce("H2S") can only be oxidized. That makes it a good *reducing agent*. It reduces #ce("Fe^3+") to #ce("Fe^2+"), #ce("MnO4^-") to #ce("Mn^2+"), #ce("Cr2O7^2-") to #ce("Cr^3+"), and #ce("HNO3") to #ce("NO2"). Usually the sulfur ends up as elemental sulfur, but with a lot of oxidizer it can go all the way to sulfite or sulfate. Burning it with a limited amount of oxygen gives sulfur:

#rxn("2 H2S(g) + O2(g) -> 2 S(s) + 2 H2O(l)")

This is how #ce("H2S") gets removed from natural gas, and it's probably how some of the sulfur deposits around volcanoes formed.

#ce("H2S") is a weak diprotic acid (hydrosulfuric acid). That means sulfide ions are pretty strong bases, so solutions of soluble sulfides are basic:

#rxn("S^2-(aq) + H2O(l) <=> HS^-(aq) + OH^-(aq)")
#rxn("HS^-(aq) + H2O(l) <=> H2S(g) + OH^-(aq)")

==== Halogen Hydrogen Compounds

The hydrogen halides (HF, HCl, HBr, HI) are all gases at room temperature. There are two ways to make them.

+ *Directly from the elements* - #ce("F2"), #ce("Cl2") and #ce("Br2") react straight with #ce("H2"). This is how HCl and HBr are made commercially
+ *A metal halide plus a strong acid that won't evaporate* - the hydrogen halide gas escapes, which pulls the reaction forward:

#rxn("CaF2(s) + H2SO4(aq) -> CaSO4(s) + 2 HF(g)")
#rxn("H3PO4(l) + Br^-(aq) -> HBr(g) + H2PO4^-(aq)")

Careful! For HBr and HI we have to use phosphoric acid, not sulfuric. Hot concentrated sulfuric acid is an oxidizing agent, and it would just oxidize #ce("Br^-") and #ce("I^-") into #ce("Br2") and #ce("I2"). Phosphoric acid isn't an oxidizer, so it works.

HF is also made as a by-product of making fertilizer from fluorapatite, #ce("Ca5(PO4)3F"), with sulfuric acid. HCl usually starts from NaCl, since it's the cheapest chloride there is.

The hydrogen halides are all super soluble in water, and the solutions are the *hydrohalic acids*. HCl, HBr and HI are strong acids. HF is a weak acid because the H–F bond is so strong (Chapter 14).

Most chlorides are soluble. The only common exceptions are AgCl, #ce("PbCl2") and #ce("Hg2Cl2").

Halide ions can be oxidized to the halogen. How easily depends on the halogen, and we can see this from the reduction potentials (these come up in Chapter 17):

- #ce("Cl2(aq) + 2 e^- -> 2 Cl^-(aq)") #h(1fr) $E degree = 1.36 "V"$
- #ce("Br2(aq) + 2 e^- -> 2 Br^-(aq)") #h(1fr) $E degree = 1.09 "V"$
- #ce("I2(aq) + 2 e^- -> 2 I^-(aq)") #h(1fr) $E degree = 0.54 "V"$

The bigger $E degree$ is, the more the halogen wants to be reduced, so the stronger it is as an oxidizing agent. And the smaller it is, the easier the halide ion is to oxidize. So #ce("I^-") is the easiest halide to oxidize, and any halogen above it on the list can do it. For example, bromine oxidizes HI:

#rxn("Br2(aq) + 2 HI(aq) -> 2 HBr(aq) + I2(aq)")

$E degree = 1.09 - 0.54 = 0.55$ V, which is positive, so this reaction happens on its own.

Hydrofluoric acid is the one that eats glass and sand, like we saw with silicon:

#rxn("SiO2(s) + 4 HF(aq) -> SiF4(g) + 2 H2O(l)")
#rxn("CaSiO3(s) + 6 HF(aq) -> CaF2(s) + SiF4(g) + 3 H2O(l)")

Uses:

- *HF* - making refrigerants, plastics and propellants, making cryolite (#ce("Na3AlF6")) for aluminum production, and making #ce("BF3") catalysts
- *HCl* - making metal chlorides, dyes, glue and glucose, "activating" oil wells (dissolving rock to open up the well), and *pickling* iron and steel (cleaning the rust off before coating it)

== Occurrence, Preparation, and Properties of Carbonates

This section is just about the carbonate ion (#ce("CO3^2-")) and its relatives. Organic carbon chemistry gets its own chapter (Chapter 20).

The group 1 and group 2 metals, zinc, cadmium, mercury and lead(II) all make ionic *carbonates* with the #ce("CO3^2-") ion. The group 1 metals, magnesium, calcium, strontium and barium also make *hydrogen carbonates* (also called bicarbonates) with the #ce("HCO3^-") ion.

#heading(level: 4)[Making carbonates]

Carbonates of groups 1 and 2 (except magnesium) can be made by reacting carbon dioxide with the metal oxide or hydroxide. #ce("CO2") is an acidic oxide, and metal oxides are basic, so this is basically an acid-base reaction:

#rxn("Na2O(s) + CO2(g) -> Na2CO3(s)")
#rxn("Ca(OH)2(s) + CO2(g) -> CaCO3(s) + H2O(l)")

The carbonates that are insoluble (like the group 2 metals and lead(II)) can be made by precipitation, mixing a soluble carbonate like #ce("Na2CO3") with a soluble salt of the metal:

#rxn("Ca^2+(aq) + CO3^2-(aq) -> CaCO3(s)")
#rxn("Pb^2+(aq) + CO3^2-(aq) -> PbCO3(s)")

Pearls and most seashells are calcium carbonate that the animal precipitates this way.

Not every metal can do this though. If you mix a carbonate with #ce("Sn^2+"), #ce("Al^3+") or #ce("Sn^4+"), you don't get a carbonate at all. You get #ce("CO2") gas and the metal oxide (or hydroxide) instead. These ions are acidic enough to turn the carbonate into #ce("CO2").

The alkali metal hydrogen carbonates, like #ce("NaHCO3") and #ce("CsHCO3"), are made by bubbling #ce("CO2") through a hydroxide solution until it's saturated, then evaporating off the water:

#rxn("OH^-(aq) + CO2(aq) -> HCO3^-(aq)")

#heading(level: 4)[Caves]

The alkaline earth carbonates are insoluble in pure water, but they *do* dissolve in water that has #ce("CO2") in it, because they turn into soluble hydrogen carbonates:

#rxn("CaCO3(s) + CO2(aq) + H2O(l) -> Ca^2+(aq) + 2 HCO3^-(aq)")

Rainwater picks up #ce("CO2") from the air and soil, so over thousands of years it dissolves limestone (#ce("CaCO3")) underground. That's how caves and sinkholes form. The hydrogen carbonates are only stable while they're dissolved though. When a drip of this water hangs from a cave ceiling, some of the water evaporates and some #ce("CO2") escapes, and the reaction goes backwards, leaving a little bit of #ce("CaCO3") behind. Drip by drip, that builds stalactites (hanging from the ceiling) and stalagmites (growing up from the floor).

#heading(level: 4)[Sodium carbonate and calcium carbonate]

The two carbonates used the most are sodium carbonate and calcium carbonate. In the US, sodium carbonate comes from the mineral *trona*, #ce("Na3(CO3)(HCO3)(H2O)2"). The trona is dissolved, filtered to clean it up, and then heated:

#rxnc("2 Na3(CO3)(HCO3)(H2O)2(s)", "Δ", "3 Na2CO3(s) + 5 H2O(l) + CO2(g)")

#heading(level: 4)[Carbonates as bases]

The carbonate ion is a moderately strong base (it's the conjugate base of the weak acid #ce("HCO3^-")), so carbonate solutions are basic:

#rxn("CO3^2-(aq) + H2O(l) <=> HCO3^-(aq) + OH^-(aq)")

Carbonates react with acids to make a salt, #ce("CO2") and water. This is how antacids like Tums (calcium carbonate) work on stomach acid:

#rxn("CaCO3(s) + 2 HCl(aq) -> CaCl2(aq) + CO2(g) + H2O(l)")

Carbonates also get used to make glass, where the carbonate breaks down and supplies oxide ions, and to make metal oxides.

Hydrogen carbonates are *amphoteric*, since #ce("HCO3^-") can give up its H (act as an acid) or take another one (act as a base). With a hydroxide it acts as an acid:

#rxn("KHCO3(aq) + KOH(aq) -> K2CO3(aq) + H2O(l)")

With an acid it acts as a base and makes #ce("CO2"). Baking powder uses this. It's a mix of baking soda (#ce("NaHCO3")) and cream of tartar (#ce("KHC4H4O6"), a weak acid). Dry, the two just sit there. Once water is added, they react:

#rxn("HC4H4O6^-(aq) + HCO3^-(aq) -> C4H4O6^2-(aq) + CO2(g) + H2O(l)")

The #ce("CO2") bubbles get trapped in the dough, and when it's baked they expand and make it rise. That's what makes cakes and biscuits fluffy.

== Occurrence, Preparation, and Properties of Nitrogen

Almost all pure nitrogen comes from the *fractional distillation of liquid air*. Air is cooled until it liquefies, then warmed up slowly, and the different gases boil off at different temperatures. Nitrogen boils at 77 K, and oxygen boils at 90 K, so the nitrogen comes off first. The atmosphere is 78% nitrogen by volume, which is more than 20 million tons of nitrogen above every square mile of the earth's surface.

#ce("N2") is colorless, odorless and tasteless. It boils at 77 K and freezes at 63 K. Liquid nitrogen is a really cheap way to keep things cold.

The most important thing about #ce("N2") is that it's *really unreactive*. That's because of the super strong N≡N triple bond (Chapter 7). At room temperature, it only reacts with lithium (to make #ce("Li3N")), some transition metal complexes, and with hydrogen or oxygen through nitrogen-fixing bacteria. Because it's so unreactive, #ce("N2") is used as an *inert atmosphere*. Canned foods and lunch meat sealed in nitrogen instead of air keep their flavor and color longer and spoil more slowly, since there's no oxygen to react with the food.

Nitrogen compounds have oxidation states all the way from −3 to +5. The active metals (groups 1 and 2) reduce nitrogen to −3 to make metal *nitrides*, like #ce("Mg3N2").

==== Nitrogen Fixation

All living things need nitrogen to make proteins and DNA, but almost nothing can use the #ce("N2") in the air directly, because that triple bond is too hard to break.

- *Nitrogen fixation* - turning #ce("N2") from the air into nitrogen compounds that living things can use

The only living things known to do this are microorganisms. They use enzymes called *nitrogenases*, which have iron and molybdenum in them. Many of them live together with plants. The best known are the rhizobia bacteria in the root nodules of legumes (beans, peas, clover), which is why farmers rotate in legume crops to put nitrogen back in the soil. The fixed nitrogen gets passed around as ammonium (#ce("NH4^+")), nitrite (#ce("NO2^-")) and nitrate (#ce("NO3^-")), and other bacteria eventually turn it back into #ce("N2"), which closes the *nitrogen cycle*.

Humans fix nitrogen too, on a huge scale, with the Haber process. Ammonia is the starting material for almost every other nitrogen compound we make.

==== Oxides of Nitrogen

Nitrogen makes oxides in every positive oxidation state from +1 to +5, listed in @tab18-noxides.

#figure(
  placement: top,
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, center, left, left),
    [*Oxide*], [*N ox. state*], [*Appearance*], [*Notes*],
    [#ce("N2O"), nitrous oxide], [+1], [colorless gas], [laughing gas, a mild anesthetic. Strong oxidizer],
    [NO, nitric oxide], [+2], [colorless gas], [has an unpaired electron. Forms in car engines and lightning],
    [#ce("N2O3"), dinitrogen trioxide], [+3], [blue liquid], [only exists cold, as a liquid or solid. Anhydride of #ce("HNO2")],
    [#ce("NO2") / #ce("N2O4")], [+4], [brown gas / colorless], [unpaired electron, dimerizes: #ce("2 NO2 <=> N2O4")],
    [#ce("N2O5"), dinitrogen pentoxide], [+5], [white solid], [falls apart above room temperature. Anhydride of #ce("HNO3")],
  ),
  caption: [The oxides of nitrogen. The oxidation state of N goes up by one each row],
) <tab18-noxides>

*Nitrous oxide* (#ce("N2O")) is made by gently heating ammonium nitrate:

#rxnc("NH4NO3(s)", "gentle heat", "N2O(g) + 2 H2O(g)")

Careful! If you heat ammonium nitrate *strongly*, it breaks down all the way to #ce("N2"), #ce("O2") and water vapor, and that can explode. Huge amounts of stored ammonium nitrate (it's a fertilizer) have blown up in disasters like Texas City, Texas in 1947 and West, Texas in 2013, along with almost 30 others around the world in the last 100 years.

#ce("N2O") is a colorless gas with a mild, sweet smell. It's used as an anesthetic for small procedures, mostly at the dentist. It's also a strong oxidizer. When it breaks down, about one-third of the gas released is #ce("O2"), compared to about one-fifth for air, so things burn better in #ce("N2O") than in air.

*Nitric oxide* (NO) forms in small amounts when #ce("N2") and #ce("O2") are heated together, which happens in car engines and during lightning. Commercially it's made by burning ammonia, and in the lab it's made by reducing nitric acid. Copper with *dilute* nitric acid mainly gives NO:

#rxn("3 Cu(s) + 8 HNO3(aq) -> 2 NO(g) + 3 Cu(NO3)2(aq) + 4 H2O(l)")

NO has an odd number of electrons (5 + 6 = 11), so it has an unpaired electron. It's actually the simplest stable molecule with an unpaired electron. It's colorless because the light it absorbs isn't in the visible range. As a liquid or solid, it pairs up into #ce("N2O2").

NO can go either way in redox. It's an oxidizer with phosphorus and a reducer with chlorine:

#rxn("P4(s) + 6 NO(g) -> P4O6(s) + 3 N2(g)")
#rxn("Cl2(g) + 2 NO(g) -> 2 ClNO(g)")

*Dinitrogen trioxide* (#ce("N2O3")) is made by cooling equal amounts of NO and #ce("NO2") to −21 °C. It's a blue liquid, and it only exists as a liquid or solid. When it warms up, it goes back to NO and #ce("NO2").

*Nitrogen dioxide* (#ce("NO2")) is made in the lab by heating a heavy metal nitrate or by reducing *concentrated* nitric acid with copper. Commercially it's made by oxidizing NO with air. Like NO, it has an unpaired electron, which makes it colored (brown) and paramagnetic. Two #ce("NO2") molecules can pair up their unpaired electrons into a bond, making colorless #ce("N2O4"):

#rxn("2 NO2(g) <=> N2O4(g)")

At room temperature, $K_P = 6.86$.

*Ex.* A flask of #ce("NO2") and #ce("N2O4") is at equilibrium at room temperature, and the partial pressure of #ce("NO2") is 0.20 atm. What is the partial pressure of #ce("N2O4")?

*Solution*

+ Write $K_P$ (Chapter 13) and solve for $P_(#ce("N2O4"))$:
  $ K_P = P_(#ce("N2O4")) / (P_(#ce("NO2")))^2 quad arrow.r.double quad P_(#ce("N2O4")) = K_P (P_(#ce("NO2")))^2 = 6.86 (0.20)^2 = 0.274 "atm" $

#align(center, ans[$P_(#ce("N2O4")) = 0.27$ atm])

So there's more #ce("N2O4") than #ce("NO2") here, even though #ce("NO2") is the one you can see.

#ce("NO2") (or #ce("N2O4")) is a good oxidizing agent:

#rxn("NO2(g) + CO(g) -> NO(g) + CO2(g)")
#rxn("NO2(g) + 2 HCl(aq) -> NO(g) + Cl2(g) + H2O(l)")

*Dinitrogen pentoxide* (#ce("N2O5")) is a white solid. It's made by pulling water out of nitric acid with #ce("P4O10") (a really strong drying agent):

#rxn("P4O10(s) + 4 HNO3(l) -> 4 HPO3(s) + 2 N2O5(s)")

It's not stable above room temperature and breaks down into #ce("N2O4") and #ce("O2").

The nitrogen oxides react with water like normal acidic oxides:

- *#ce("N2O5")* - is the anhydride of nitric acid: #ce("N2O5(s) + H2O(l) -> 2 HNO3(aq)")
- *#ce("N2O3")* - is the anhydride of nitrous acid, #ce("HNO2")
- *#ce("NO2")* - there's no stable acid with N in the +4 state, so #ce("NO2") disproportionates instead. In cold water it makes #ce("HNO2") and #ce("HNO3"), and in warm water it makes #ce("HNO3") and NO

== Occurrence, Preparation, and Properties of Phosphorus

Phosphorus never shows up free in nature, since it's way too reactive. It's found as phosphate minerals, mostly *phosphate rock*, which is calcium phosphate, #ce("Ca3(PO4)2"), and fluorapatite, #ce("Ca5(PO4)3F"). Phosphorus is also in every living thing: it's in DNA, in ATP, and bones and teeth are mostly calcium phosphate.

To make the element, phosphate rock is heated with sand (#ce("SiO2")) and coke (C) in an electric furnace. The phosphate gets reduced, and the phosphorus comes off as a vapor that's collected under water:

#rxnc("2 Ca3(PO4)2(s) + 6 SiO2(s) + 10 C(s)", "Δ", "6 CaSiO3(l) + 10 CO(g) + P4(g)")

The sand turns the calcium into liquid calcium silicate (slag), which is drained out of the bottom of the furnace.

*Ex.* How much #ce("P4") can be made from 1.00 kg of #ce("Ca3(PO4)2")?

*Solution*

+ Molar masses: #ce("Ca3(PO4)2") is 310.18 g/mol and #ce("P4") is 123.90 g/mol. From the equation, 2 mol #ce("Ca3(PO4)2") makes 1 mol #ce("P4"):
  $ 1.00 #x("kg") times (1000 #x("g Ca3(PO4)2"))/(1 #x("kg")) times (1 #x("mol Ca3(PO4)2"))/(310.18 #x("g Ca3(PO4)2")) times (1 #x("mol P4"))/(2 #x("mol Ca3(PO4)2")) times (123.90 "g P"_4)/(1 #x("mol P4")) = 199.7 "g P"_4 $

#align(center, ans[$2.00 times 10^2$ g #ce("P4")])

Most of the phosphorus made this way gets turned into phosphoric acid. Phosphorus compounds are used in fertilizers, detergents, matches (red phosphorus on the side of the box, and #ce("P4S3") in strike-anywhere matches), and some insecticides and nerve agents.

Phosphorus shows up in oxidation states −3 (in phosphides and #ce("PH3")), +3 and +5. It can also bond to itself, like in diphosphine (#ce("H2P–PH2")) and the #ce("P4") tetrahedron.

=== Phosphorus Oxygen Compounds

Phosphorus makes two common oxides, and both are named from their empirical formulas, which is why they're sometimes called "phosphorus trioxide" and "phosphorus pentoxide".

- *#ce("P4O6")*, tetraphosphorus hexaoxide - made by burning phosphorus with a *limited* amount of oxygen. It's a colorless solid that smells like garlic and catches fire in air if it gets to 70 °C. With cold water it makes phosphorous acid: #ce("P4O6(s) + 6 H2O(l) -> 4 H3PO3(aq)")
- *#ce("P4O10")*, tetraphosphorus decaoxide - made by burning phosphorus with *plenty* of oxygen. It's a white powder, and making it gives off a huge amount of heat ($Delta H degree_f = -2984$ kJ/mol). It reacts with water really violently to make phosphoric acid: #ce("P4O10(s) + 6 H2O(l) -> 4 H3PO4(aq)")

#ce("P4O10") loves water so much that it's one of the best *drying agents* there is. It's even used to pull water out of other molecules, like we saw when it turned #ce("HNO3") into #ce("N2O5").

Both oxides are built off the #ce("P4") tetrahedron. In #ce("P4O6"), an oxygen sits in the middle of each of the six P–P edges. #ce("P4O10") is the same thing, plus one extra oxygen sticking out of each of the four phosphorus atoms.

=== Phosphorus Halogen Compounds

Phosphorus reacts with all of the halogens. The two most important halides are the chlorides.

- *#ce("PCl3")* - made by passing chlorine over melted phosphorus. It's a colorless liquid
- *#ce("PCl5")* - made by reacting #ce("PCl3") with more chlorine. It's a white solid

#rxn("P4(l) + 6 Cl2(g) -> 4 PCl3(l)")
#rxn("PCl3(l) + Cl2(g) <=> PCl5(s)")

That second one is an equilibrium: if you heat #ce("PCl5"), it breaks back down into #ce("PCl3") and #ce("Cl2").

Phosphorus halides react with water (hydrolysis) to make the oxyacid with phosphorus in the same oxidation state, plus the hydrogen halide:

#rxn("PCl3(l) + 3 H2O(l) -> H3PO3(aq) + 3 HCl(g)")
#rxn("PCl5(l) + 4 H2O(l) -> H3PO4(aq) + 5 HCl(g)")

Notice that phosphorus stays +3 in the first one and +5 in the second. Nothing gets oxidized or reduced.

#ce("PCl5") is a good example of how nitrogen and phosphorus are different. Nitrogen can't make #ce("NCl5"), because it would need 10 electrons around N and nitrogen has no d orbitals for an expanded octet. Phosphorus can do it. Phosphorus pentahalides can also be Lewis acids and grab another halide to make ions like #ce("PF6^-") and #ce("PCl6^-").

The solid pentahalides are weird. Solid #ce("PCl5") isn't made of #ce("PCl5") molecules at all. It's an ionic solid made of #ce("PCl4^+") and #ce("PCl6^-") ions. #ce("PBr5") is #ce("[PBr4^+][Br^-]") and #ce("PI5") is #ce("[PI4^+][I^-]"). Only #ce("PF5") stays as plain molecules.

== Occurrence, Preparation, and Compounds of Oxygen

Oxygen is the most abundant element on the surface of the earth. It makes up about 50% of the earth's crust by mass, about 20% of the air by volume, and 89% of water by mass. It's dissolved in water too, about 49 mL of #ce("O2") per liter of water at 0 °C, which is what fish breathe.

Almost all commercial oxygen comes from the fractional distillation of liquid air (the same process that gives us nitrogen). In the lab, it can be made by heating compounds that give it off, like potassium chlorate with a manganese dioxide catalyst (see the halogen oxyacid section below).

#ce("O2") is colorless and odorless as a gas. Liquid and solid oxygen are pale blue. It boils at 90 K, which is a little higher than nitrogen (77 K), and that difference is what lets them be separated. Like we saw in Chapter 8, #ce("O2") has two unpaired electrons, so liquid oxygen is *paramagnetic* and actually sticks between the poles of a magnet.

Oxygen's other allotrope is *ozone*, #ce("O3"). It's made when an electric discharge (or lightning) passes through oxygen, and it takes a lot of energy:

#rxn("3 O2(g) -> 2 O3(g)")

That's $Delta H degree = 287$ kJ, which is very endothermic, so ozone is unstable and a really strong oxidizing agent. Ozone has a sharp smell you can notice near electrical equipment and after thunderstorms. Down at ground level it's a harmful air pollutant, but in the stratosphere (about 10-50 km up) it protects us. Ozone up there absorbs UV light from the sun and breaks apart:

#rxnc("O3(g)", "UV light", "O(g) + O2(g)")

That absorbed UV light never reaches the surface, where it would damage skin and DNA.

Pretty much all the #ce("O2") in the atmosphere comes from *photosynthesis*, where plants use sunlight to turn #ce("CO2") and water into sugars and oxygen. Humans use oxygen to make steel, in medicine (for people who have trouble breathing), in welding torches, and in rocket fuel (liquid oxygen).

=== Reactions

#ce("O2") reacts directly with almost every other element (except the noble gases and a few unreactive metals like gold). Burning things in air is just reacting them with oxygen.

==== Reaction with Elements

When oxygen reacts with a metal, it usually makes an *oxide*, with oxygen as #ce("O^2-"). With nonmetals it makes covalent oxides:

#rxn("2 Mg(s) + O2(g) -> 2 MgO(s)")
#rxn("P4(s) + 5 O2(g) -> P4O10(s)")

Most of these reactions are exothermic, and a lot of them give off light too. Burning phosphorus or magnesium gives a really bright flame.

==== Reaction with Compounds

Oxygen also reacts with a lot of compounds. Compounds that have hydrogen and nonmetals usually burn to make water plus the oxide of the other element. For #ce("H2S"):

#rxn("2 H2S(g) + 3 O2(g) -> 2 H2O(g) + 2 SO2(g)")

Hydrocarbons work the same way (this is just combustion from Chapter 4): they burn to make #ce("CO2") and water, or CO and water if there isn't enough oxygen.

=== Oxides, Peroxides, and Hydroxides

The key difference between oxides, peroxides and superoxides is what form the oxygen is in, which is laid out in @tab18-oxspecies.

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, center, center, center, left),
    [*Type*], [*Ion*], [*O ox. state*], [*O–O bond order*], [*Example*],
    [oxide], [#ce("O^2-")], [−2], [no O–O bond], [MgO, #ce("Na2O")],
    [peroxide], [#ce("O2^2-")], [−1], [1], [#ce("Na2O2"), #ce("BaO2")],
    [superoxide], [#ce("O2^-")], [$-1/2$], [1½], [#ce("KO2"), #ce("RbO2"), #ce("CsO2")],
  ),
  caption: [Oxides, peroxides and superoxides. They're all oxygen anions, they just have different numbers of oxygen atoms and charges],
) <tab18-oxspecies>

==== Oxides

Most metals make oxides when they react with oxygen. Some oxides are easier to make indirectly though, by heating a hydroxide, carbonate or nitrate until it breaks down:

#rxnc("2 Al(OH)3(s)", "Δ", "Al2O3(s) + 3 H2O(g)")
#rxnc("CaCO3(s)", "Δ", "CaO(s) + CO2(g)")

Some of the alkali metal oxides can't really be made by burning the metal (you get the peroxide or superoxide instead), so they're made by reducing another compound with the metal:

#rxn("2 KNO3(s) + 10 K(s) -> 6 K2O(s) + N2(g)")
#rxn("2 LiOH(s) + 2 Li(s) -> 2 Li2O(s) + H2(g)")

A few metal oxides fall apart when they're heated. Mercury(II) oxide, HgO, is stable below about 500 °C, but above that it breaks down into mercury and oxygen. That's actually how Joseph Priestley discovered oxygen in 1774.

Representative metals that can have two oxidation states (because of the inert pair effect) can make two different oxides, like SnO and #ce("SnO2"), or PbO and #ce("PbO2"). Some other oxides of the heavier metals are #ce("Tl2O") and #ce("Bi2O3").

The ionic metal oxides are *basic* and react with acids to make a salt and water:

#rxn("Na2O(s) + 2 HNO3(aq) -> 2 NaNO3(aq) + H2O(l)")
#rxn("CaO(s) + 2 HCl(aq) -> CaCl2(aq) + H2O(l)")
#rxn("SnO(s) + 2 HClO4(aq) -> Sn(ClO4)2(aq) + H2O(l)")

The oxides of the most active metals react straight with water to make the hydroxide:

#rxn("Na2O(s) + H2O(l) -> 2 NaOH(aq)")
#rxn("CaO(s) + H2O(l) -> Ca(OH)2(aq)")
#rxn("Tl2O(s) + H2O(l) -> 2 TlOH(aq)")

Some useful metal oxides:

- *MgO* - lining furnaces (it melts really high), and in antacids
- *CaO* - called *quicklime* or *lime*. Used to make cement and steel, and to treat water
- *#ce("Al2O3")* - occurs naturally as the mineral *corundum*. It's super hard and melts at 2050 °C, so it's used in sandpaper and grinding wheels. Rubies and sapphires are just corundum with tiny bits of other metals in it
- *ZnO* - white paint pigment, sunscreen and some ointments
- *#ce("PbO2")* - the cathode in car batteries (Chapter 17)

==== Peroxides and Superoxides

When the alkali metals burn in plenty of oxygen, only lithium makes a normal oxide (#ce("Li2O")). Sodium makes a *peroxide*:

#rxn("2 Na(s) + O2(g) -> Na2O2(s)")

Peroxides can also be made by reacting an oxide with more oxygen:

#rxn("2 Na2O(s) + O2(g) -> 2 Na2O2(s)")
#rxn("2 SrO(s) + O2(g) -> 2 SrO2(s)")

Potassium, rubidium and cesium can go even further and make *superoxides*, especially with a lot of oxygen. With potassium, the amount of oxygen decides which one you get:

#rxn("2 K(s) + O2(g) -> K2O2(s)")
#rxn("K(s) + O2(g) -> KO2(s)")

So why do the bigger alkali metals make peroxides and superoxides but lithium doesn't? The peroxide and superoxide ions are big, and big anions are more stable next to big cations. Lithium is the smallest, so it just makes the oxide. The stability goes up with the size of the cation.

==== Hydroxides

- *Hydroxides* - compounds with the #ce("OH^-") ion. The hydroxides of the group 1 and group 2 metals (except Be) are ionic bases

We can make hydroxides by reacting the active metals with water, or the metal oxides with water. For the metals that don't do that, we can precipitate the hydroxide by adding a strong base to a soluble salt of the metal:

#rxn("2 Na(s) + 2 H2O(l) -> 2 NaOH(aq) + H2(g)")
#rxn("CaO(s) + H2O(l) -> Ca(OH)2(aq)")
#rxn("Mg^2+(aq) + 2 OH^-(aq) -> Mg(OH)2(s)")

A few metal hydroxides are *amphoteric*, so they dissolve in acids *and* in strong bases. With a lot of extra hydroxide, they make complex ions:

#rxn("Al(OH)3(s) + OH^-(aq) -> Al(OH)4^-(aq)")
#rxn("Zn(OH)2(s) + 2 OH^-(aq) -> Zn(OH)4^2-(aq)")

The same thing happens with gallium (#ce("Ga(OH)4^-")) and tin(II) (#ce("Sn(OH)3^-")).

Sodium hydroxide is crazy soluble. About 40 g of NaOH dissolves in just 60 g of water.

==== The Chlor-Alkali Process

Sodium hydroxide is made commercially by electrolyzing salt water (brine). This is called the *chlor-alkali process*, because it makes chlorine and an alkali (NaOH) at the same time.

At the anode, chloride ions get oxidized to chlorine gas:

#rxn("2 Cl^-(aq) -> Cl2(g) + 2 e^-")

At the cathode, water gets reduced instead of sodium. #ce("Na^+") is way harder to reduce than water, so water wins:

#rxn("2 H2O(l) + 2 e^- -> H2(g) + 2 OH^-(aq)")

Add the two half-reactions, put the spectator #ce("Na^+") ions back in, and we get the overall reaction:

#rxnc("2 Na^+(aq) + 2 Cl^-(aq) + 2 H2O(l)", "electrolysis", "2 Na^+(aq) + 2 OH^-(aq) + H2(g) + Cl2(g)")

So electrolyzing brine gives three useful things at once: #ce("Cl2"), #ce("H2") and a NaOH solution. The chlorine and hydrogen have to be kept apart, since they'd react explosively, and the chlorine has to be kept away from the hydroxide too (they react to make bleach, which we'll see in the halogen section).

=== Nonmetal Oxygen Compounds

Nonmetals make covalent oxides. Most of them are made by burning the element in oxygen or burning a compound of it. The bonds in these are covalent, and they're mostly molecular. A couple of exceptions are #ce("SiO2"), which is a covalent network solid (from 18.3), and #ce("OF2"), which isn't really an oxide at all, because F is more electronegative than O. In #ce("OF2"), oxygen is +2, so it's called *oxygen difluoride*, not fluorine oxide.

==== Sulfur Oxygen Compounds

The two common oxides of sulfur are #ce("SO2") and #ce("SO3").

*Sulfur dioxide* (#ce("SO2")) is made by burning sulfur or sulfur compounds (like #ce("H2S") or metal sulfide ores) in air. It also comes from burning coal and oil that have sulfur in them, and it's a big air pollutant. It's a colorless gas with a really sharp, choking smell. It's used to bleach things and as a food preservative (it's the "sulfites" on wine labels).

*Sulfur trioxide* (#ce("SO3")) is made by oxidizing #ce("SO2") with more oxygen, using a catalyst like platinum or vanadium(V) oxide, because the reaction is really slow on its own:

#rxnc("2 SO2(g) + O2(g)", "catalyst", "2 SO3(g)")

That's $Delta H degree = -197.8$ kJ. #ce("SO3") is a colorless liquid that freezes at 17 °C and boils at 43 °C, so it's a liquid around room temperature. Its main job is making sulfuric acid.

==== Halogen Oxygen Compounds

The halogens don't react with oxygen directly, but they do make some oxides indirectly. These are all unstable and tend to explode.

- *#ce("Cl2O")*, dichlorine oxide - Cl is +1
- *#ce("ClO2")*, chlorine dioxide - Cl is +4, and like #ce("NO2") it has an unpaired electron. It's a yellow gas that's used to bleach paper and flour and to purify water. It's made right where it gets used, because it's too explosive to ship

=== Nonmetal Oxyacids and Their Salts

Remember from Chapter 14 that nonmetal oxides are acidic and react with water to make *oxyacids* (acids with H, O and another element). They're the "anhydrides" of those acids, which just means the acid with the water taken out. #ce("SO3") is the anhydride of #ce("H2SO4"), #ce("N2O5") is the anhydride of #ce("HNO3"), and so on.

All the oxyacids have the acidic H bonded to an oxygen, not to the central atom (H–O–X). A couple of quick patterns from Chapter 14:

- For the same central atom, the acid gets *stronger* with *more oxygens*. The extra oxygens pull electron density away from the O–H bond, so the H comes off easier. So #ce("HNO3") > #ce("HNO2") and #ce("H2SO4") > #ce("H2SO3")
- For the same number of oxygens, the acid gets *stronger* when the central atom is *more electronegative*

The salts of the oxyacids are made by reacting the acid with a base (neutralization), or the nonmetal oxide with a metal oxide or hydroxide.

=== Nitrogen Oxyacids and Salts

*Nitric acid*, #ce("HNO3"), is a really important industrial chemical. Pure #ce("HNO3") is a colorless liquid. It can be made in the lab by heating sodium nitrate with sulfuric acid:

#rxnc("NaNO3(s) + H2SO4(l)", "Δ", "NaHSO4(s) + HNO3(g)")

Industrially, it's made with the *Ostwald process*, which takes ammonia from the Haber process and oxidizes it in three steps:

+ Burn ammonia over a platinum catalyst: #ce("4 NH3(g) + 5 O2(g) -> 4 NO(g) + 6 H2O(g)")
+ Oxidize the NO with more air: #ce("2 NO(g) + O2(g) -> 2 NO2(g)")
+ Dissolve the #ce("NO2") in water (the disproportionation from 18.4): #ce("3 NO2(g) + H2O(l) -> 2 HNO3(aq) + NO(g)")

The NO from step 3 gets recycled back into step 2. Commercial nitric acid is about 68% #ce("HNO3") in water.

Nitric acid is a strong acid, and it's also a strong *oxidizing agent*, since nitrogen is at its highest state (+5). That's what makes it different from HCl. It can oxidize nonmetals:

#rxn("S(s) + 6 HNO3(aq) -> H2SO4(aq) + 6 NO2(g) + 2 H2O(l)")
#rxn("C(s) + 4 HNO3(aq) -> CO2(g) + 4 NO2(g) + 2 H2O(l)")

It also dissolves metals like copper and silver that HCl can't touch. What the nitrogen gets reduced to depends on how concentrated the acid is and how active the metal is: concentrated acid usually gives #ce("NO2"), and dilute acid usually gives NO (like the copper reaction in 18.7).

Even nitric acid can't dissolve gold or platinum on its own. But a mix of 3 parts concentrated HCl and 1 part concentrated #ce("HNO3"), called *aqua regia* ("royal water"), can:

#rxn("Au(s) + 4 HCl(aq) + 3 HNO3(aq) -> HAuCl4(aq) + 3 NO2(g) + 3 H2O(l)")

The nitric acid oxidizes the gold, and the chloride grabs the #ce("Au^3+") as the #ce("AuCl4^-") complex ion, which pulls the reaction forward.

Nitric acid is used to make fertilizers (like ammonium nitrate), explosives (like nitroglycerin and TNT), plastics and dyes. Gunpowder is a mix of potassium nitrate (saltpeter), charcoal and sulfur, where the nitrate is the oxidizer.

*Nitrous acid*, #ce("HNO2"), is a weak acid and isn't stable enough to isolate pure. It's made in solution by adding a strong acid to a nitrite salt:

#rxn("NO2^-(aq) + H3O^+(aq) -> HNO2(aq) + H2O(l)")

Nitrite salts like sodium nitrite (#ce("NaNO2")) are used to preserve meat like hot dogs and bacon. They keep the meat red and stop bacteria from growing. The catch is that nitrites can react with other things in the meat to make *nitrosamines*, which can cause cancer, so the amount allowed is limited.

=== Phosphorus Oxyacids and Salts

*Phosphoric acid*, #ce("H3PO4"), is a white solid that melts at 42 °C. It's usually sold as an 82% solution, which is thick and syrupy. Pure phosphoric acid is made by burning phosphorus and dissolving the #ce("P4O10") in water. Cheaper, less pure phosphoric acid (for fertilizer) is made by treating phosphate rock with sulfuric acid:

#rxn("Ca3(PO4)2(s) + 3 H2SO4(aq) -> 2 H3PO4(aq) + 3 CaSO4(s)")

#ce("H3PO4") is a weak *triprotic* acid. It can lose all three of its H's, one at a time, so there are three families of salts: dihydrogen phosphates (like #ce("NaH2PO4")), hydrogen phosphates (like #ce("Na2HPO4")), and phosphates (like #ce("Na3PO4")). Phosphoric acid gives soft drinks their tartness, and phosphates show up in fertilizers, detergents and baking powder.

*Phosphorous acid*, #ce("H3PO3"), is made by the hydrolysis of #ce("PCl3") (or #ce("P4O6")):

#rxn("PCl3(l) + 3 H2O(l) -> H3PO3(aq) + 3 HCl(g)")

Even though it has three H's, phosphorous acid is only *diprotic*. One of the three H's is bonded straight to the phosphorus, not to an oxygen, so it can't come off as #ce("H^+"). That's why it only makes two kinds of salts, ones with #ce("H2PO3^-") and #ce("HPO3^2-"). When it's heated, it disproportionates (P goes from +3 to −3 and +5):

#rxnc("4 H3PO3(s)", "Δ", "PH3(g) + 3 H3PO4(l)")

=== Sulfur Oxyacids and Salts

*Sulfuric acid*, #ce("H2SO4"), is made in bigger amounts than any other chemical in the world. It's made with the *contact process*:

+ Burn sulfur to get #ce("SO2"): #ce("S(s) + O2(g) -> SO2(g)")
+ Oxidize the #ce("SO2") to #ce("SO3") with a catalyst (the reaction in the sulfur oxides section above)
+ Dissolve the #ce("SO3") in water to get the acid: #ce("SO3(g) + H2O(l) -> H2SO4(l)")

In practice, the #ce("SO3") is dissolved in concentrated sulfuric acid instead of water, since dissolving it straight in water makes a mist of acid that's really hard to collect.

Pure sulfuric acid is a thick, colorless, oily liquid that freezes at 10.5 °C. When it's heated, it loses #ce("SO3") until it reaches 98.33% #ce("H2SO4"), which then boils at 338 °C. Concentrated sulfuric acid is a great drying agent because it pulls water out of everything, even out of sugar and paper, leaving black carbon behind.

Careful! Mixing concentrated sulfuric acid with water gives off a *lot* of heat, which is why you always add the acid slowly to the water, never water to the acid.

#ce("H2SO4") is a strong acid for its first H, but #ce("HSO4^-") is only a moderately strong acid ($K_a = 1.2 times 10^(-2)$). So sulfuric acid makes two kinds of salts: hydrogen sulfates (#ce("HSO4^-")) and sulfates (#ce("SO4^2-")). Most sulfates are soluble. The important exceptions are the sulfates of barium, strontium, calcium and lead.

*Sulfurous acid*, #ce("H2SO3"), is what you get when #ce("SO2") dissolves in water. It's never been isolated pure. It's a moderately strong acid for the first H ($K_(a 1) = 1.2 times 10^(-2)$) and a weak acid for the second ($K_(a 2) = 6.2 times 10^(-8)$). Its salts are the hydrogen sulfites (#ce("HSO3^-")) and sulfites (#ce("SO3^2-")). Hydrogen sulfites break down when heated:

#rxnc("2 NaHSO3(s)", "Δ", "Na2SO3(s) + SO2(g) + H2O(l)")

Sulfur in sulfurous acid is +4, so it can be oxidized up to +6. That makes it a reducing agent. It slowly reacts with oxygen in the air to make sulfuric acid:

#rxn("2 H2SO3(aq) + O2(g) + 2 H2O(l) -> 2 H3O^+(aq) + 2 HSO4^-(aq)")

=== Halogen Oxyacids and Their Salts

Fluorine only makes one oxyacid, *hypofluorous acid* (HOF), and only barely. It's made by passing fluorine over ice:

#rxn("F2(g) + H2O(s) -> HOF(g) + HF(g)")

The other halogens make a whole family of oxyacids, with names that follow the same pattern we learned for naming acids in Chapter 2. They're listed in @tab18-oxyacids. The strength goes up with the number of oxygens, just like the rule from earlier. And the pK#sub[a] of the hypohalous acids goes up going down the group (HOCl < HOBr < HOI), since the halogen gets less electronegative.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, left, left, left),
    [*Name*], [*Halogen ox. state*], [*Fluorine*], [*Chlorine*], [*Bromine and iodine*],
    [hypohalous acid, HOX], [+1], [HOF], [HOCl (pK#sub[a] 7.5)], [HOBr (8.7), HOI (11)],
    [halous acid, #ce("HXO2")], [+3], [], [#ce("HClO2") (2.0)], [],
    [halic acid, #ce("HXO3")], [+5], [], [#ce("HClO3")], [#ce("HBrO3"), #ce("HIO3") (0.8)],
    [perhalic acid, #ce("HXO4")], [+7], [], [#ce("HClO4")], [#ce("HBrO4"), #ce("HIO4") (1.6)],
    [paraperiodic acid], [+7], [], [], [#ce("H5IO6") (1.6)],
  ),
  caption: [The halogen oxyacids. A lower pK#sub[a] means a stronger acid. #ce("HClO3"), #ce("HBrO3"), #ce("HClO4") and #ce("HBrO4") are strong acids, so they have no pK#sub[a] listed],
) <tab18-oxyacids>

*Hypochlorous acid* and its salts are the main ones we see in everyday life. When chlorine is bubbled through a *cold* base, the chlorine disproportionates (it goes from 0 to +1 and −1):

#rxn("Cl2(g) + 2 OH^-(aq) -> OCl^-(aq) + Cl^-(aq) + H2O(l)")

That's how household bleach is made. Bleach is a solution of sodium hypochlorite, NaOCl. It kills germs and bleaches things because hypochlorite is a strong oxidizing agent.

If the base is *hot*, the hypochlorite disproportionates even further and you get chlorate (Cl is +5) instead:

#rxn("3 Cl2(g) + 6 OH^-(aq) -> ClO3^-(aq) + 5 Cl^-(aq) + 3 H2O(l)")

Chlorates are strong oxidizers and are used in matches and fireworks. When potassium chlorate is heated with a little #ce("MnO2") as a catalyst, it gives off oxygen. This is a classic way to make oxygen in the lab:

#rxnc("2 KClO3(s)", "MnO2, Δ", "2 KCl(s) + 3 O2(g)")

*Perchloric acid*, #ce("HClO4"), is one of the strongest acids there is. Cold and dilute, it's pretty safe, but hot concentrated perchloric acid is a really powerful oxidizer and can explode when it touches organic stuff. Perchlorate salts are used in rocket fuel.

== Occurrence, Preparation, and Properties of Sulfur

Sulfur is found both as the free element and in compounds. The free element is found in big underground deposits, especially along the Gulf Coast in Texas and Louisiana, and around volcanoes. In compounds, sulfur shows up in sulfide ores (like #ce("FeS2"), #ce("PbS") and #ce("ZnS")), sulfate minerals (like gypsum, #ce("CaSO4·2H2O")), in natural gas and petroleum as #ce("H2S"), and in coal.

The underground deposits are mined with the *Frasch process*, shown in @fig18-frasch. Three pipes, one inside the other, are drilled down into the sulfur. Superheated water (about 170 °C, kept liquid by a pressure of about 10 atm) is pumped down the outer pipe. That's hot enough to melt the sulfur (remember it melts around 113-119 °C). Then compressed air is pumped down the innermost pipe. The air mixes with the melted sulfur and makes a foam that's light enough to get pushed up the middle pipe to the surface.

#fig("figures/frasch.svg", [The Frasch process. Superheated water goes down the outer pipe and melts the sulfur, compressed air goes down the inner pipe, and the foamy mix of melted sulfur and air comes back up the middle pipe], width: 62%) <fig18-frasch>

The sulfur that comes up is 99.5-99.9% pure and doesn't need any more cleaning. Today, though, more sulfur comes from cleaning #ce("H2S") out of natural gas and petroleum (using the #ce("H2S") + #ce("O2") reaction from 18.5) than from mining it.

Sulfur exists as #ce("S8") rings, like we saw in 18.4, but chemists usually just write it as S in equations to keep things simple.

Sulfur reacts with most metals to make metal sulfides (with #ce("S^2-")), and with nonmetals to make covalent compounds. It burns in air to make #ce("SO2") (with a blue flame). Hot concentrated nitric acid oxidizes it all the way to sulfate:

#rxn("S(s) + 6 HNO3(aq) -> 2 H3O^+(aq) + SO4^2-(aq) + 6 NO2(g)")

Most sulfur is used to make sulfuric acid. It's also used to vulcanize rubber (connect the rubber chains with sulfur bridges, which makes tires tough), and in matches, fireworks and fungicides.

== Occurrence, Preparation, and Properties of Halogens

The halogens are way too reactive to be found free in nature. They show up as halide ions in minerals and in seawater.

=== Occurrence and Preparation

- *Fluorine* - in minerals like fluorite (#ce("CaF2")), cryolite (#ce("Na3AlF6")) and fluorapatite
- *Chlorine* - mostly as #ce("Cl^-") in seawater (about 0.54 M) and in big underground salt deposits (NaCl)
- *Bromine and iodine* - as bromides and iodides in seawater, salt lakes and brine wells. Some iodine is also found as sodium iodate, #ce("NaIO3"), in deposits in Chile

To make the free halogens, we have to *oxidize* the halide ions.

*Fluorine* is the strongest oxidizing agent there is, so nothing chemical can oxidize #ce("F^-"). The only way is electrolysis. And it can't be done in water, since water would get oxidized instead. So it's done by electrolyzing a melted mixture of potassium hydrogen fluoride (#ce("KHF2")) and HF:

#rxnc("2 HF(l)", "electrolysis", "H2(g) + F2(g)")

*Chlorine* is made commercially by electrolyzing salt water (the chlor-alkali process from 18.9) or molten NaCl (the Downs cell from 18.2). In the lab, it can be made by oxidizing chloride with manganese dioxide in acid:

#rxn("MnO2(s) + 2 Cl^-(aq) + 4 H3O^+(aq) -> Mn^2+(aq) + Cl2(g) + 6 H2O(l)")

*Bromine* is made by bubbling chlorine through brine that has bromide in it. Chlorine is a stronger oxidizing agent than bromine (bigger $E degree$, from 18.5), so it kicks the bromide out:

#rxn("2 Br^-(aq) + Cl2(g) -> Br2(l) + 2 Cl^-(aq)")

*Iodine* can be made the same way, with chlorine oxidizing iodide. Iodine from the Chilean sodium iodate deposits goes the other way: the iodate (I is +5) gets *reduced* with hydrogen sulfite:

#rxn("2 IO3^-(aq) + 5 HSO3^-(aq) -> 3 HSO4^-(aq) + 2 SO4^2-(aq) + H2O(l) + I2(s)")

=== Properties of the Halogens

Fluorine is the most reactive nonmetal. Each halogen gets *less* reactive going down the group, as @tab18-halogens shows. The halogens all exist as diatomic molecules (#ce("X2")), and they get darker and go from gas to liquid to solid going down the group, since the bigger molecules have stronger London forces.

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    align: (left, left, left, center),
    [*Halogen*], [*At 25 °C*], [*Appearance*], [*$E degree$ for #ce("X2 + 2 e^- -> 2 X^-")* (V)],
    [#ce("F2")], [gas], [pale yellow], [2.87],
    [#ce("Cl2")], [gas], [greenish-yellow], [1.36],
    [#ce("Br2")], [liquid], [reddish-brown, with a red-brown vapor], [1.09],
    [#ce("I2")], [solid], [grayish-black and shiny, with a violet vapor], [0.54],
  ),
  caption: [The halogens. Going down the group they get darker, go from gas to solid, and get worse at oxidizing (smaller $E degree$)],
) <tab18-halogens>

Look at the $E degree$ column. Fluorine has the biggest reduction potential by far, so it's the strongest oxidizing agent of all the elements. Any halogen can oxidize the halide ions *below* it, but not the ones above it. That's how chlorine pulls bromine out of brine.

Fluorine is so reactive that it reacts with almost everything, even glass and some noble gases. Xenon only reacts directly with fluorine. Look at what happens with sulfur and each halogen, and you can really see the reactivity drop:

- *#ce("F2")* - makes #ce("SF6"), with sulfur all the way up to +6
- *#ce("Cl2")* - makes #ce("SCl2") (S is +2)
- *#ce("Br2")* - makes #ce("S2Br2") (S is only +1)
- *#ce("I2")* - doesn't react at all

The halogens react with phosphorus too. With plenty of chlorine:

#rxn("P4(s) + 10 Cl2(g) -> 4 PCl5(s)")

Iodine isn't very soluble in water, but it dissolves really well in a solution of iodide ions because it makes the triiodide ion:

#rxn("I2(s) + I^-(aq) -> I3^-(aq)")

Iodine and starch make a deep blue-black color together, which is the classic test for iodine (or for starch).

Chlorine reacts with water to make hypochlorous acid, which is how chlorine kills germs in swimming pools and drinking water:

#rxn("Cl2(g) + 2 H2O(l) -> HOCl(aq) + H3O^+(aq) + Cl^-(aq)")

In sunlight, hypochlorous acid slowly breaks down and gives off oxygen. That's why pools need chlorine added over and over:

#rxnc("2 HOCl(aq) + 2 H2O(l)", "sunlight", "2 H3O^+(aq) + 2 Cl^-(aq) + O2(g)")

=== Halides of the Representative Metals

Thousands of salts of the representative metals have been made. Most metal halides are ionic, with the metal as a cation and the halogen as #ce("X^-"). The exceptions are the halides of mercury, the group 13 elements in the +3 state, tin(IV) and lead(IV). These are covalent, with the halogen bonded to the metal. #ce("SnCl4") and #ce("PbCl4"), for example, are liquids.

There are four main ways to make metal halides:

+ *Directly from the elements* - the metal reacts with the halogen:
  #rxn("Cd(s) + Cl2(g) -> CdCl2(s)")
  #rxn("2 Ga(l) + 3 Br2(l) -> 2 GaBr3(s)")
  If the metal can have two oxidation states, the amount of halogen decides which one you get. A little chlorine gives the lower state and a lot gives the higher one:
  #rxn("Sn(s) + Cl2(g) -> SnCl2(s)")
  #rxn("Sn(s) + 2 Cl2(g) -> SnCl4(l)")
+ *The metal plus a hydrohalic acid* - this makes hydrogen gas, and the metal ends up in its *lower* oxidation state, since #ce("H^+") isn't a strong oxidizer:
  #rxn("Zn(s) + 2 HF(aq) -> ZnF2(aq) + H2(g)")
  #rxn("Cd(s) + 2 HBr(aq) -> CdBr2(aq) + H2(g)")
  #rxn("Sn(s) + 2 HI(aq) -> SnI2(aq) + H2(g)")
+ *A metal oxide, hydroxide or carbonate plus a hydrohalic acid* - a neutralization:
  #rxn("CaCO3(s) + 2 HCl(aq) -> CaCl2(aq) + CO2(g) + H2O(l)")
  #rxn("TlOH(aq) + HF(aq) -> TlF(aq) + H2O(l)")
+ *Precipitation (metathesis)* - for insoluble halides, mix two soluble salts. For mercury(II) iodide:
  #rxn("Hg^2+(aq) + 2 I^-(aq) -> HgI2(s)")

=== Interhalogens

- *Interhalogens* - compounds made of two different halogens

They have the formula #ce("XY"), #ce("XY3"), #ce("XY5") or #ce("XY7"), where X is the bigger, less electronegative halogen in the middle and Y is the smaller, more electronegative one around it. All of the known ones are in @tab18-interhalogens. Notice that the bigger central atoms can fit more of the small atoms around them. Iodine can hold seven fluorines, but chlorine can only hold five.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, left, left, left),
    [*Type*], [*Cl in the middle*], [*Br in the middle*], [*I in the middle*],
    [XY], [ClF(g)], [BrF(g), BrCl(g)], [IF(s), ICl(l), IBr(s)],
    [#ce("XY3")], [#ce("ClF3(g)")], [#ce("BrF3(l)")], [#ce("IF3(s)"), #ce("ICl3(s)")],
    [#ce("XY5")], [#ce("ClF5(g)")], [#ce("BrF5(l)")], [#ce("IF5(l)")],
    [#ce("XY7")], [], [], [#ce("IF7(g)")],
  ),
  caption: [The interhalogens and their states at room temperature. The bigger the central halogen, the more atoms can fit around it],
) <tab18-interhalogens>

The shapes come straight from VSEPR (Chapter 8). For #ce("IF3"), I has 3 bonds and 2 lone pairs, so it's *T-shaped*. #ce("IF5") has 5 bonds and 1 lone pair, so it's *square pyramidal*. #ce("IF7") has 7 bonds and no lone pairs, so it's *pentagonal bipyramidal*.

The interhalogens are mostly strong oxidizers and react a lot like the halogens they're made of. The ones with fluorine are really reactive. #ce("ClF3") is so reactive that it can set fire to sand, glass and asbestos.

=== Applications

The halogens and their compounds are everywhere:

- *Fluorine* - Teflon (the nonstick coating on pans) is a polymer of carbon and fluorine. Fluoride ions in toothpaste (#ce("SnF2")) and drinking water (NaF) help prevent cavities
- *Chlorine* - bleach and disinfecting water. It's also used to make PVC plastic (pipes and vinyl), solvents and lots of other chemicals
- *Bromine* - NaBr and KBr used to be used as sedatives, and silver bromide (AgBr) is what's on old-school photographic film. Bromine compounds are also used as flame retardants
- *Iodine* - tincture of iodine (iodine dissolved in alcohol) is an antiseptic. Iodine is needed for the thyroid gland to work, so table salt has about 0.023% KI added (iodized salt). Silver iodide (AgI) is used to "seed" clouds to make them rain, and iodoform (#ce("CHI3")) is an antiseptic

== Occurrence, Preparation, and Properties of the Noble Gases

The noble gases (group 18) used to be called the "inert gases", because for a long time everyone thought they couldn't react with anything. Their full valence shells make them really stable. That all changed in 1962, when Neil Bartlett made the first noble gas compound by reacting xenon with #ce("PtF6"). Since then, chemists have made lots of compounds of krypton, xenon and radon. So "inert" isn't true anymore, and now they're called the noble gases.

==== Occurrence and Preparation

- *Helium* - most of it comes from natural gas wells, some of which have 1-2% helium. It comes from radioactive elements underground giving off alpha particles (which are helium nuclei)
- *Neon, argon, krypton and xenon* - from the fractional distillation of liquid air, the same process that gives nitrogen and oxygen. Argon is the third most common gas in dry air (about 0.9%)
- *Radon* - comes from the radioactive decay of radium and uranium in rocks and soil. It's radioactive itself, and it can build up in basements. Breathing it in over a long time causes lung cancer, which is why houses get tested for it

==== Properties of the Noble Gases

The noble gases are all colorless, odorless monatomic gases. They have really low melting and boiling points because the only forces between the atoms are weak London forces. Helium is the extreme case. It boils at 4.2 K, and it's the only element that won't freeze at normal pressure no matter how cold you make it.

==== Uses

- *Helium* - filling balloons and blimps (it's light and, unlike hydrogen, it won't burn). Divers breathe a helium-oxygen mix instead of air, since helium doesn't dissolve in blood as much as nitrogen and doesn't cause "the bends". Liquid helium (4.2 K) is used to cool the superconducting magnets in MRI machines, which is way colder than liquid nitrogen (77 K) can get. It's also used as an inert atmosphere for welding
- *Neon* - neon signs. Electricity passing through neon gas makes it glow red-orange
- *Argon* - filling light bulbs, so the hot filament doesn't react, and as an inert atmosphere for welding
- *Krypton and xenon* - the very bright, very fast flash lamps in photography (a flash can be 1/50,000 of a second), and some headlights

==== Noble Gas Compounds

Xenon makes the most compounds. Heating xenon and fluorine together makes three different fluorides, depending on how much of each you start with:

- *#ce("XeF2")* - with extra xenon. Xe is +2
- *#ce("XeF4")* - with more fluorine. Xe is +4
- *#ce("XeF6")* - with a lot of extra fluorine. Xe is +6

All three are colorless crystals, and they're all strong fluorinating agents (they hand fluorine atoms to other things). #ce("XeF6") reacts with water to make xenon trioxide:

#rxn("XeF6(s) + 3 H2O(l) -> XeO3(s) + 6 HF(g)")

#ce("XeO3") is a dangerous explosive when it's dry. In basic solution, xenon can even get oxidized all the way to +8, making the perxenate ion, #ce("XeO6^4-").

Krypton only makes one stable compound that's well known, #ce("KrF2"), and even that falls apart easily. Radon makes #ce("RnF2"), but radon is so radioactive that studying it is hard.

*Ex.* What is the oxidation state of xenon in (a) #ce("XeO3"), (b) #ce("XeF4"), and (c) #ce("XeO6^4-")?

*Solution*

The oxidation states have to add up to the charge on the species. Oxygen is −2 and fluorine is −1.

+ #ce("XeO3"): $x + 3(-2) = 0$, so $x = +6$
+ #ce("XeF4"): $x + 4(-1) = 0$, so $x = +4$
+ #ce("XeO6^4-"): $x + 6(-2) = -4$, so $x = +8$

#align(center, ans[(a) +6 #h(1.5em) (b) +4 #h(1.5em) (c) +8])

Notice that xenon's oxidation states go up by 2 each time (+2, +4, +6, +8). That's because its electrons get used in pairs when it bonds.

#heading(level: 2, numbering: none)[Chapter 18 Summary] <summary18>

- *The three kinds of elements* - metals give up electrons and make cations and basic oxides. Nonmetals gain or share electrons and make anions, covalent compounds and acidic oxides. Metalloids (B, Si, Ge, As, Sb, Te) are in between, act more like nonmetals in their chemistry, and are semiconductors
- *Group 1, 2, 12, 13, 14 and 15 metals* - the active metals are found only in compounds, and they're made by electrolysis (Na in the Downs cell, Al in the Hall–Héroult process) or chemical reduction (Mg in the Pidgeon process, K with Na). The heavier elements in groups 13-15 show the inert pair effect and like the oxidation state two below the group max
- *Metalloids* - boron and silicon make covalent compounds. Boron halides are Lewis acids. Boric acid is a weak acid. Silicon makes network solids like #ce("SiO2") and tons of silicates built from #ce("SiO4^4-") tetrahedra
- *Nonmetal structures* - small nonmetals make π bonds and diatomic molecules (#ce("N2"), #ce("O2")). Bigger ones make single bonds and bigger structures (#ce("P4"), #ce("S8")). Carbon has many allotropes: diamond, graphite, fullerenes, graphene and nanotubes
- *Hydrogen* - made from steam with coke or hydrocarbons, by electrolysis, metals plus acids, or hydrides plus water. It reduces metal oxides and makes compounds with almost every nonmetal: #ce("NH3"), #ce("N2H4"), #ce("PH3"), #ce("H2S") and HX
- *Carbonates* - basic, dissolve in acids to give #ce("CO2"), and dissolve in water with #ce("CO2") in it as hydrogen carbonates (which is how caves form)
- *Nitrogen* - unreactive because of the triple bond. It has oxides in every state from +1 to +5. #ce("HNO3") (Ostwald process) is a strong acid and a strong oxidizer
- *Phosphorus* - made from phosphate rock. It makes #ce("P4O6") and #ce("P4O10"), #ce("PCl3") and #ce("PCl5"), and acids #ce("H3PO4") (triprotic) and #ce("H3PO3") (diprotic)
- *Oxygen* - makes oxides (#ce("O^2-")), peroxides (#ce("O2^2-")) and superoxides (#ce("O2^-")). Metal oxides are basic and nonmetal oxides are acidic. NaOH, #ce("Cl2") and #ce("H2") all come from the chlor-alkali process
- *Sulfur* - mined with the Frasch process or taken out of natural gas. #ce("H2SO4") (contact process) is the most made chemical
- *Halogens* - made by oxidizing halides. #ce("F2") is the strongest oxidizer, and the oxidizing power drops going down the group. They make oxyacids that get stronger with more oxygens, and interhalogens like #ce("IF7")
- *Noble gases* - not inert. Xenon makes #ce("XeF2"), #ce("XeF4"), #ce("XeF6"), #ce("XeO3") and #ce("XeO6^4-")
