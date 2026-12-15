#import "/template.typ": *

#show: chapter.with(19)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
// Electron configurations from plain strings: "[Ar] 3d6".
#let ec(s) = s.split(" ").map(t => {
  let m = t.match(regex("^(\d+[spdf])(\d+)$"))
  if m == none { [#t] } else { [#m.captures.at(0)#super(m.captures.at(1))] }
}).join(h(0.3em))
// A d-electron count like d⁶.
#let dn(n) = [d#super[#n]]
#let eg = [e#sub[g]]
#let t2g = [t#sub[2g]]
#let doct = $Delta_"oct"$
#let dtet = $Delta_"tet"$

= Transition Metals and Coordination Chemistry

Iron in steel and in your blood, titanium in bike frames and hip implants, chromium plating on a car bumper, platinum in a cancer drug. All of those are *transition metals*, the d-block in the middle of the periodic table. They're different from the main group metals in Chapter 18 in two big ways. First, they can have a bunch of different stable oxidation states, not just one. Second, their compounds are often *colored*, and a lot of them are *magnetic*.

Both of those come from the same place: the partly filled *d orbitals*. So the plan for this chapter is to look at the metals themselves first (where they come from, how we get them out of rocks, what compounds they make), then at *coordination compounds*, where a metal ion is surrounded by molecules or ions that each hand it a lone pair. The last section explains the colors and the magnetism with *crystal field theory*, which is really just "what happens to the five d orbitals when you surround the metal with stuff."

== Occurrence, Preparation, and Properties of Transition Metals and Their Compounds

- *Transition metal* - an element that has (or easily makes ions with) a *partly filled d subshell*. That's groups 3 through 11 on the periodic table. Group 12 (Zn, Cd, Hg) has a full #dn(10) subshell, so it technically doesn't count, but it usually gets talked about with them anyway
- *Inner transition metals* - the f-block: the *lanthanides* (Ce through Lu) and the *actinides* (Th through Lr), the two rows pulled out under the table

This chapter mostly sticks to the *first transition series*, scandium through zinc, since those are the ones you see most.

==== Electron Configurations of the Ions

The one rule to remember from Chapter 6: when a transition metal makes a cation, it loses its *s electrons first*, then d (or f) electrons. So iron, #ec("[Ar] 4s2 3d6"), loses both 4s electrons to make #ce("Fe^2+") (#ec("[Ar] 3d6")), and one more 3d electron to make #ce("Fe^3+") (#ec("[Ar] 3d5")).

That's why the number of d electrons in an ion is so easy to get. For a first series metal, it's just the group number minus the charge. #ce("Fe^3+") is group 8 with a 3+ charge, so it has $8 - 3 = 5$ d electrons, a #dn(5) ion. We'll use that count a lot in 19.3.

*Ex.* Write the electron configuration of each ion and say whether it's a lanthanide, an actinide, a transition metal or a main group ion: (a) #ce("Ce^3+") (b) #ce("Pb^2+") (c) #ce("Ti^2+") (d) #ce("Am^3+") (e) #ce("Pd^2+")

*Solution*

+ Ce is #ec("[Xe] 6s2 4f1 5d1"). It loses the two 6s electrons and the 5d one: #ans[#ec("[Xe] 4f1"), a lanthanide]
+ Pb is #ec("[Xe] 6s2 4f14 5d10 6p2"). It loses only the two 6p electrons, so the full d and f subshells don't change: #ans[#ec("[Xe] 6s2 4f14 5d10"), a main group ion]
+ Ti is #ec("[Ar] 4s2 3d2"). It loses the two 4s electrons: #ans[#ec("[Ar] 3d2"), first transition series]
+ Am is #ec("[Rn] 7s2 5f7"). It loses the two 7s and one 5f electron: #ans[#ec("[Rn] 5f6"), an actinide]
+ Pd is #ec("[Kr] 4d10") (an exception, it has no 5s electrons at all). It loses two 4d electrons: #ans[#ec("[Kr] 4d8"), second transition series]

Some first series ions have *no* d electrons left at all, like #ce("Sc^3+"), #ce("Ti^4+"), #ce("V^5+"), #ce("Cr^6+") and #ce("Mn^7+"). Those are the ones that gave up every 4s and 3d electron they had.

=== Uses of Lanthanides in Devices

The lanthanides are called "rare earth" elements, but most of them aren't actually that rare in the earth's crust. They're just spread out, so they're hard to mine. And they're in a lot of tech:

- *Europium* - the red color in TV and phone screens
- *Neodymium* - very strong magnets, used in hard drives, wind turbines and hybrid car motors
- *Holmium* - medical equipment (like some surgical lasers)

Demand has grown faster than supply. Dysprosium went from about \$110/kg in 2008 to about \$470/kg in 2014.

=== Properties of the Transition Elements

Transition metals are pretty much what you think of when you hear "metal." Most of them are *hard*, have *high melting points*, *conduct* heat and electricity well, and mix easily with other metals to make *alloys*. They also love to make *coordination compounds* (19.2).

How reactive they are varies a lot though. Some are strong reducing agents and some barely react at all:

- *Easy to oxidize* - the lanthanides all give up electrons easily and make stable 3+ ions in water. Most first series metals (everything except copper) dissolve in acids like HCl to make #ce("H2") gas and a salt
- *Hard to oxidize* - the *noble metals* (Pd, Pt, Ag, Au) don't react with oxygen, and platinum and gold don't react with most acids. That's why jewelry is made out of them

The lighter d-block ions (like #ce("Cr^3+"), #ce("Fe^3+") and #ce("Co^2+")) make *colorful* hydrated ions that are stable in water and air. The heavier ones in the same groups (like #ce("Mo^3+") and #ce("Ru^3+")) don't, and they get oxidized by air. In higher oxidation states, the heavier d-block elements mostly show up as oxyanions like #ce("MoO4^2-") and #ce("ReO4^-").

==== Oxidation States

This is the big thing that makes transition metals different. Across the first series, the number of oxidation states goes *up* to a max in the middle (manganese) and then *back down*, as shown in @fig19-ox-states.

#fig("figures/ox-states.svg", [Oxidation states of the first transition series. Scandium through manganese can go all the way up to their group number by losing every 4s and 3d electron (dashed line). After manganese, the max drops off, and by zinc only +2 is left], width: 82%) <fig19-ox-states>

The pattern makes sense if you count electrons. Scandium through manganese can lose *all* their 4s and 3d electrons, so the highest state is just the group number: #ce("Ti^4+") (group 4), #ce("V^5+") (group 5), all the way up to +7 for manganese in #ce("MnO4^-"). After manganese, the d electrons are held more tightly by the bigger nuclear charge, so the max drops. Iron can go from +2 to +6, but +2 and +3 are the common ones, and zinc only ever does +2.

A few more trends:

- *Down a group, the high oxidation states get more stable.* The heavier atoms are bigger, so their outer electrons are farther from the nucleus and easier to pull off. Chromium is happiest as #ce("Cr^3+"), but molybdenum and tungsten (the same group, below it) are mostly +6 in water
- *High oxidation state = strong oxidizing agent.* An ion like #ce("MnO4^-") (Mn is +7) really wants electrons to get back down to something more stable, so it's a great oxidizer

==== The Lanthanide Contraction

You'd expect atoms to get bigger going down a group, and from the first to the second transition series they do. But the second and third series are almost the *same* size. Zirconium and hafnium, for example, are both about 160 pm, and their chemistry is so similar they're really hard to separate. The reason is the 14 lanthanides that come right before hafnium. The 4f electrons they add are really bad at shielding, so the nuclear charge pulls everything in tighter, and that cancels out the extra shell. This is called the *lanthanide contraction*, and it's why the heavy transition metals are so dense.

*Ex.* Rank these as oxidizing agents, strongest first, using their standard reduction potentials:

#rxn("Cr2O7^2-(aq) + 14 H^+(aq) + 6 e^- -> 2 Cr^3+(aq) + 7 H2O(l)")
$ E degree = +1.33 "V" $
#rxn("MnO4^-(aq) + 8 H^+(aq) + 5 e^- -> Mn^2+(aq) + 4 H2O(l)")
$ E degree = +1.51 "V" $
#rxn("TiO2(s) + 4 H^+(aq) + 2 e^- -> Ti^2+(aq) + 2 H2O(l)")
$ E degree = -0.50 "V" $

*Solution*

The more positive the reduction potential, the more the species wants to be reduced, so the stronger an oxidizing agent it is (that's Chapter 17). So it's just the order of $E degree$:

#align(center)[#ans[#ce("MnO4^-") > #ce("Cr2O7^2-") > #ce("TiO2")]]

Notice it lines up with the oxidation states too. Mn is +7 in permanganate, Cr is +6 in dichromate, and Ti is only +4.

The same idea says which metals dissolve in acid. Cobalt is more active than hydrogen, so #ce("Co(s) + 2 HCl(aq) -> H2(g) + CoCl2(aq)") happens. Platinum isn't, so #ce("Pt(s) + HBr(aq) -> ") no reaction.

=== Preparation of the Transition Elements

Most metals are found in *ores*, rocks that have the metal as an oxide, sulfide, carbonate or other compound. Only a few, like gold, silver and platinum, show up as the free metal. Getting a metal out of its ore (*metallurgy*) is basically always the same three steps:

+ *Preliminary treatment* - crush the ore, concentrate the part with the metal in it, and change it into a compound that's easier to reduce (like roasting a sulfide into an oxide)
+ *Smelting* - heat it with a reducing agent until the metal comes out molten. The rock impurities come out as a separate melted layer called *slag*
+ *Refining* - clean up the metal, for example by distillation or *electrolysis*

The reducing agent depends on the metal. Most d-block metals can be reduced with *carbon* (coke). The f-block metals are too active for that, so they need electrolysis or reduction with an even more active metal like calcium.

==== Isolation of Iron

Iron ore is mostly #ce("Fe2O3") or #ce("Fe3O4"). First it's roasted to drive off water, break up any carbonates and turn sulfides into oxides. Then it goes into a *blast furnace* with coke (carbon) and limestone (#ce("CaCO3")), as shown in @fig19-blast.

#fig("figures/blast-furnace.svg", [A blast furnace. Ore, coke and limestone go in the top, and hot air is blown in at the bottom. The coke burns at the bottom and makes CO, which rises and reduces the iron oxides step by step. Molten iron sinks to the bottom with the slag floating on it. The temperatures are rough], width: 88%) <fig19-blast>

The thing that actually reduces the iron is *carbon monoxide*, not the carbon itself. At the bottom, the hot air burns coke to #ce("CO2"), and as the #ce("CO2") rises through more hot coke it gets turned into CO:

#rxn("CO2(g) + C(s) -> 2 CO(g)")

Then the CO strips the oxygen off the iron oxides in steps as it goes up (the reactions on the right of @fig19-blast). The overall reduction is

#rxn("Fe2O3(s) + 3 CO(g) -> 2 Fe(l) + 3 CO2(g)")

The limestone is there to get rid of the sand (#ce("SiO2")) in the ore. It breaks down to CaO, which reacts with the sand to make liquid slag:

#rxn("CaO(s) + SiO2(s) -> CaSiO3(l)")

Iron is denser than slag, so it sinks, and both get drained out separately at the bottom. The iron that comes out has about 4% carbon in it (*pig iron*), which makes it brittle. To make *steel*, most of that carbon is burned off with oxygen until it's down to about 2% or less, and other metals like Mn, Cr, Ni, W, Mo or V are mixed in to make alloys with the right properties (stainless steel, for example, has chromium and nickel in it).

==== Isolation of Copper

Most copper ores are sulfides, like #ce("CuFeS2") and #ce("Cu2S"). The ore is roasted, then mixed with limestone and sand and heated. The iron and the rock come out as slag:

#rxn("CaCO3(s) + SiO2(s) -> CaSiO3(l) + CO2(g)")
#rxn("FeO(s) + SiO2(s) -> FeSiO3(l)")

What's left is molten #ce("Cu2S"). Blowing air through it turns some of it into #ce("Cu2O"), and then the two react with each other to give copper metal:

#rxn("2 Cu2S(l) + 3 O2(g) -> 2 Cu2O(l) + 2 SO2(g)")
#rxn("2 Cu2O(l) + Cu2S(l) -> 6 Cu(l) + SO2(g)")

The copper from this is called *blister copper* (the escaping #ce("SO2") makes bubbles in it). It's only about 99% pure, so it's cast into anodes and purified by *electrolysis*, which gets it to over 99.9%. That's pure enough for electrical wire.

==== Isolation of Silver

Silver is sometimes found as nuggets, but most of it is in veins mixed with other stuff. It's pulled out with *hydrometallurgy*, which means dissolving it in water instead of melting it. The trick is cyanide. Silver, silver sulfide and silver chloride all dissolve in a cyanide solution as the complex ion #ce("[Ag(CN)2]^-") (dicyanoargentate(I), a coordination compound from 19.2):

#rxn("4 Ag(s) + 8 CN^-(aq) + O2(g) + 2 H2O(l) -> 4 [Ag(CN)2]^-(aq) + 4 OH^-(aq)")
#rxn("2 Ag2S(s) + 8 CN^-(aq) + O2(g) + 2 H2O(l) -> 4 [Ag(CN)2]^-(aq) + 2 S(s) + 4 OH^-(aq)")
#rxn("AgCl(s) + 2 CN^-(aq) -> [Ag(CN)2]^-(aq) + Cl^-(aq)")

Then zinc (more active) is added to push the silver back out as metal:

#rxn("2 [Ag(CN)2]^-(aq) + Zn(s) -> 2 Ag(s) + [Zn(CN)4]^2-(aq)")

*Ex.* Why does the first reaction above need oxygen?

*Solution*

Silver goes from 0 in Ag(s) to +1 in #ce("[Ag(CN)2]^-"), so it's being *oxidized*. Something has to be reduced at the same time to take those electrons. Cyanide and water don't change oxidation states here, so it has to be the #ce("O2"), which goes from 0 to −2 in #ce("OH^-"). Without the #ce("O2"), you'd have #ce("4 Ag + 8 CN^- -> 4 [Ag(CN)2]^-"), which isn't balanced for charge or electrons. So the oxygen is the #ans[oxidizing agent].

=== Transition Metal Compounds

The bonding in transition metal compounds goes from mostly *ionic* to mostly *covalent* depending on the oxidation state. Low oxidation states (+1, +2, +3) act ionic. High ones (+5, +6, +7) act covalent. A metal in a high oxidation state pulls on electrons harder (it's more electronegative), so the bonds share electrons more instead of just transferring them.

==== Halides

Metals react directly with the halogens. Iron and chlorine give iron(III) chloride, and extra iron can then reduce that down to iron(II):

#rxn("2 Fe(s) + 3 Cl2(g) -> 2 FeCl3(s)")
#rxn("Fe(s) + 2 FeCl3(s) -> 3 FeCl2(s)")

Fluorine is the strongest oxidizer, so it gives a metal its *highest* oxidation state. Halides can also be made from an oxide, hydroxide or carbonate plus the hydrohalic acid, or from an active metal plus the acid:

#rxn("NiCO3(s) + 2 HF(aq) -> NiF2(aq) + H2O(l) + CO2(g)")
#rxn("Co(OH)2(s) + 2 HBr(aq) -> CoBr2(aq) + 2 H2O(l)")
#rxn("Cr(s) + 2 HCl(aq) -> CrCl2(aq) + H2(g)")

The ionic-to-covalent idea shows up clearly here. #ce("TiCl2") and #ce("TiCl3") (low oxidation states) are ionic solids with high melting points. #ce("TiCl4") (Ti is +4) is a covalent *liquid* that boils at 136 °C, and it reacts with water just like the nonmetal halide #ce("SiCl4") does:

#rxn("TiCl4(l) + 2 H2O(l) -> TiO2(s) + 4 HCl(aq)")

==== Oxides

Heating the first series metals in air gives these oxides: #ce("Sc2O3"), #ce("TiO2"), #ce("V2O5"), #ce("Cr2O3"), #ce("Mn3O4"), #ce("Fe3O4"), #ce("Co3O4"), NiO and CuO. Heating a hydroxide, carbonate or oxalate with no air around also gives an oxide:

#rxn("FeC2O4(s) -> FeO(s) + CO(g) + CO2(g)")
#rxn("Co(OH)2(s) -> CoO(s) + H2O(g)")

Almost all of them are insoluble in water (#ce("CrO3") and #ce("Mn2O7") are the exceptions). What makes them interesting is their *acid-base behavior*, which depends on the oxidation state the same way the ionic-to-covalent thing does. It's in @tab19-oxides.

#figure(
  table(
    columns: (auto, 1fr, auto, auto),
    align: (left, left, center, center),
    [*Oxidation state*], [*How the oxide acts*], [*Chromium*], [*Manganese*],
    [low (+2, +3)], [*basic*: ionic, dissolves in acids], [CrO], [MnO, #ce("Mn2O3")],
    [middle (+3, +4)], [*amphoteric*: reacts with acids and bases, or with neither], [#ce("Cr2O3")], [#ce("MnO2")],
    [high (+6, +7)], [*acidic*: covalent, dissolves in bases (and makes an acid in water)], [#ce("CrO3")], [#ce("Mn2O7")],
  ),
  caption: [The same metal's oxides go from basic to acidic as its oxidation state goes up],
) <tab19-oxides>

So a low oxidation state oxide acts like a metal oxide from Chapter 18 and reacts with acid:

#rxn("CoO(s) + 2 HNO3(aq) -> Co(NO3)2(aq) + H2O(l)")
#rxn("Sc2O3(s) + 6 HCl(aq) -> 2 ScCl3(aq) + 3 H2O(l)")

And a high one acts like a nonmetal oxide and reacts with base. In water, #ce("CrO3") and #ce("Mn2O7") make the acids #ce("H2CrO4") and #ce("HMnO4"):

#rxn("CrO3(s) + 2 OH^-(aq) -> CrO4^2-(aq) + H2O(l)")

==== Hydroxides

Adding a soluble hydroxide (like NaOH) to a solution of a first series salt gives a *gelatinous* (jelly-like) precipitate of the hydroxide:

#rxn("Co^2+(aq) + 2 OH^-(aq) -> Co(OH)2(s)")
#rxn("Fe^3+(aq) + 3 OH^-(aq) -> Fe(OH)3(s)")

(The iron(III) one isn't really #ce("Fe(OH)3") molecules. It's more like hydrated iron oxide, #ce("Fe2O3")·n#ce("H2O"), which is basically rust.) You have to be careful not to add too *much* hydroxide, since some metals then dissolve again as a hydroxo complex ion.

==== Carbonates

Most first series carbonates are insoluble, so mixing a metal ion with carbonate precipitates them:

#rxn("Ni^2+(aq) + CO3^2-(aq) -> NiCO3(s)")

Like every carbonate, they react with acids to give a salt, #ce("CO2") and water, and they break down into the oxide when heated.

==== Other Salts

The other salts (nitrates, sulfates, perchlorates and so on) are made the normal ways. A metal more active than hydrogen dissolves in the acid, and an oxide or hydroxide reacts with the acid:

#rxn("2 Sc(s) + 6 HBr(aq) -> 2 ScBr3(aq) + 3 H2(g)")
#rxn("Ni(OH)2(s) + 2 H3O^+(aq) -> Ni^2+(aq) + 4 H2O(l)")

Insoluble salts are made by precipitation, mixing two soluble salts (Chapter 4). Barium chloride plus potassium chromate gives yellow barium chromate, which is a salt of a *transition metal oxyanion* (#ce("CrO4^2-") came from the acidic oxide #ce("CrO3")):

#rxn("Ba^2+(aq) + CrO4^2-(aq) -> BaCrO4(s)")

The #ce("K^+") and #ce("Cl^-") are spectator ions, so they're left out of the net ionic equation.

=== High-Temperature Superconductors

A *superconductor* conducts electricity with *zero* resistance, so no energy is lost as heat. The catch is that it only works below a certain temperature. The older superconductors like NbTi and #ce("Nb3Sn") have to be colder than about 23 K, which means cooling them with liquid helium (it boils at 4 K), and that's expensive and hard to deal with.

In the 1980s, some transition metal *oxides* were found to superconduct way above that. The classic one is #ce("YBa2Cu3O7") (the "1-2-3" compound, from the ratio of its metals), which superconducts below 92 K. That's warm enough to cool with *liquid nitrogen* (77 K), which is about 1000 times cheaper to use than liquid helium. A bismuth-strontium-calcium-copper oxide got that up to 110 K. (A room-temperature superconductor was announced in 2020, but the paper was retracted in 2022, so the record still isn't anywhere near room temperature.)

They're brittle ceramics, which makes them hard to turn into wires. But they're already used in some power lines (the first one went in on Long Island, NY in 2008), and they're promising for MRI magnets, maglev trains and fusion reactors.

== Coordination Chemistry of Transition Metals

This section is about *coordination compounds* (also called complexes): a metal ion with a bunch of molecules or ions stuck to it. They're everywhere. Hemoglobin, chlorophyll and vitamin #ce("B12") all have one at the center, and so do the catalysts that make polyethylene.

The bond that holds them together is a *coordinate covalent bond* from Chapter 7, where *both* electrons in the bond come from the same atom. In other words, it's a *Lewis acid-base* reaction (Chapter 15): the metal ion takes an electron pair, and the thing attached to it gives one.

- *Central metal* - the metal atom or ion in the middle. It's the *Lewis acid* (electron pair acceptor), and it's usually a transition metal
- *Ligand* - an atom, ion or molecule bonded to the central metal. It's the *Lewis base*, so it has to have at least one *lone pair* to donate
- *Donor atom* - the specific atom in the ligand whose lone pair makes the bond (like the N in #ce("NH3"))
- *Coordination sphere* - the metal plus all its ligands. It's written inside *square brackets* [ ]
- *Coordination number* - the number of *donor atoms* bonded to the metal (not always the number of ligands, as we'll see)
- *Counter ion* - an ion outside the brackets that's just there to balance the charge

@fig19-anatomy puts all of these on one compound, #ce("[Co(NH3)6]Cl3").

#fig("figures/anatomy.svg", [The parts of a coordination compound, using #ce("[Co(NH3)6]Cl3"). Six #ce("NH3") ligands each give a lone pair to #ce("Co^3+"). The whole complex ion has a 3+ charge, so three #ce("Cl^-") counter ions sit outside the brackets], width: 92%) <fig19-anatomy>

When #ce("[Co(NH3)6]Cl3") dissolves in water, it breaks into *four* ions: one #ce("[Co(NH3)6]^3+") and three #ce("Cl^-"). The stuff inside the brackets stays together as one ion.

==== Monodentate and Polydentate Ligands

Some ligands only grab the metal with one donor atom, and some grab it with more than one. "Dentate" means "toothed," so it's basically how many teeth the ligand bites with. They're shown in @fig19-dentate.

- *Monodentate* - binds through *one* donor atom. Like #ce("NH3"), #ce("H2O"), #ce("Cl^-") and #ce("CN^-")
- *Bidentate* - binds through *two* donor atoms. Like ethylenediamine (#ce("H2NCH2CH2NH2"), written *en*), which has an N on each end, and oxalate (#ce("C2O4^2-"))
- *Polydentate* - binds through more than one donor atom in general (tridentate, tetradentate, ... up to hexadentate). *EDTA* (ethylenediaminetetraacetate, #ce("EDTA^4-")) is *hexadentate*: it wraps around the metal and bites with 2 N and 4 O
- *Chelate* - the ring a polydentate ligand makes when it grabs the metal in more than one place. The ligand is called a *chelating ligand*, from the Greek for "claw"

#fig("figures/dentate.svg", [How many donor atoms a ligand uses. (a) #ce("NH3") bonds through one N. (b) Ethylenediamine bonds through both N's, which closes a five-membered ring (a chelate). (c) #ce("EDTA^4-") bonds through 6 atoms at once, so one EDTA fills every spot on an octahedral metal], width: 98%) <fig19-dentate>

This is why the coordination number isn't always the number of ligands. #ce("[Co(en)3]^3+") only has 3 ligands, but each en uses 2 N's, so the coordination number is $3 times 2 = 6$. Chelates are also extra stable. Once one end of an en is stuck on, the other end is already right there, so it's way harder to pull off than two separate #ce("NH3")'s would be.

The most common coordination numbers are *2, 4 and 6*. A few examples: #ce("[Ag(NH3)2]^+") (2), #ce("[CuCl4]^2-") (4), #ce("[Co(H2O)6]^2+") (6) and #ce("[Co(en)3]^3+") (6).

=== The Naming of Complexes

The naming system goes back to Alfred Werner, who won the 1913 Nobel Prize for figuring out what coordination compounds actually look like. It seems like a lot of rules at first, but it's pretty mechanical once you do a few.

+ *Name the cation first, then the anion*, like any ionic compound (Chapter 2). Doesn't matter which one is the complex
+ *Inside the complex, name the ligands first (in alphabetical order), then the metal.* Anion ligands end in *-o*. Neutral ligands just use the molecule's name, except for four special ones: *aqua* (#ce("H2O")), *ammine* (#ce("NH3"), two m's), *carbonyl* (CO) and *nitrosyl* (NO). All of them are in @tab19-ligands
+ *Use di-, tri-, tetra-, penta-, hexa- for how many of each ligand.* If the ligand's name already has a number in it or starts with a vowel (like ethylenediamine), use *bis-, tris-, tetrakis-* instead and put the ligand name in parentheses. The prefixes *don't* count when you alphabetize (tetraammine goes under "a")
+ *If the complex is a cation or neutral*, the metal keeps its normal name, followed by its oxidation state in Roman numerals in parentheses: cobalt(III)
+ *If the complex is an anion*, the metal name ends in *-ate*: cobaltate(III). A few metals use their Latin names for this, listed in @tab19-ate

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: (center, left, center, left),
    table.cell(colspan: 2)[*Anion ligands (end in -o)*], table.cell(colspan: 2)[*Neutral ligands*],
    [#ce("F^-")], [fluoro], [#ce("H2O")], [aqua],
    [#ce("Cl^-")], [chloro], [#ce("NH3")], [ammine],
    [#ce("Br^-")], [bromo], [CO], [carbonyl],
    [#ce("I^-")], [iodo], [NO], [nitrosyl],
    [#ce("CN^-")], [cyano], [#ce("H2NCH2CH2NH2")], [ethylenediamine (en)],
    [#ce("OH^-")], [hydroxo], [], [],
    [#ce("O^2-")], [oxo], [], [],
    [#ce("NO3^-")], [nitrato], [], [],
    [#ce("CO3^2-")], [carbonato], [], [],
    [#ce("C2O4^2-")], [oxalato], [], [],
  ),
  caption: [Names of common ligands inside a complex. (Newer IUPAC rules change the anion endings to -ido, like chlorido and cyanido, but gen chem still mostly uses these)],
) <tab19-ligands>

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: (left, left, left, left),
    [*Metal*], [*Name in an anion*], [*Metal*], [*Name in an anion*],
    [iron], [ferrate], [lead], [plumbate],
    [copper], [cuprate], [tin], [stannate],
    [silver], [argentate], [gold], [aurate],
  ),
  caption: [Metals that use their Latin name in an anion complex. Every other metal just adds -ate: cobaltate, nickelate, platinate, zincate, chromate, manganate],
) <tab19-ate>

==== Finding the Oxidation State

#block(breakable: false)[
To name it you need the metal's oxidation state, and you get it the same way as Chapter 4: everything has to add up to the overall charge. Take #ce("[Cr(H2O)4Cl2]Br"). The #ce("Br^-") outside the brackets means the complex is #ce("[Cr(H2O)4Cl2]^+"), with a 1+ charge. Water is neutral and each chloride is −1:

$ x + 4(0) + 2(-1) = +1 #h(2em) x = +3 $

So it's chromium(III), and the full name is #ans[tetraaquadichlorochromium(III) bromide]. (Aqua comes before chloro alphabetically.)
]

Here are some more, sorted by what kind of complex it is:

- *Cation complexes* - #ce("[Co(NH3)6]Cl3") is hexaamminecobalt(III) chloride. #ce("[Ag(NH3)2]^+") is the diamminesilver(I) ion. #ce("[Co(en)3]2(SO4)3") is tris(ethylenediamine)cobalt(III) sulfate
- *Neutral complexes* - #ce("[Pt(NH3)2Cl4]") is diamminetetrachloroplatinum(IV). #ce("[Ni(en)2Cl2]") is dichlorobis(ethylenediamine)nickel(II)
- *Anion complexes* - #ce("[PtCl6]^2-") is the hexachloroplatinate(IV) ion. #ce("Na2[SnCl6]") is sodium hexachlorostannate(IV)

*Ex.* Name each compound and give the coordination number of the metal: (a) #ce("Na2[PtCl6]") (b) #ce("K3[Fe(C2O4)3]") (c) #ce("[Co(NH3)5Cl]Cl2")

*Solution*

+ The two #ce("Na^+") mean the complex is #ce("[PtCl6]^2-"), so $x + 6(-1) = -2$ and Pt is +4. It's an anion, so -ate. Six Cl's bond to Pt, so the coordination number is 6:
  #align(center)[#ans[sodium hexachloroplatinate(IV), CN = 6]]
+ The three #ce("K^+") mean the complex is #ce("[Fe(C2O4)3]^3-"), so $x + 3(-2) = -3$ and Fe is +3. It's an anion, so iron becomes ferrate. Oxalate is bidentate, so 3 of them give a coordination number of $3 times 2 = 6$:
  #align(center)[#ans[potassium tris(oxalato)ferrate(III), CN = 6]]
+ The two #ce("Cl^-") outside mean the complex is #ce("[Co(NH3)5Cl]^2+"), so $x + 5(0) + (-1) = +2$ and Co is +3. Ammine comes before chloro alphabetically. Five N's and one Cl bond to Co:
  #align(center)[#ans[pentaamminechlorocobalt(III) chloride, CN = 6]]

Going the other way works the same. Potassium dicyanoargentate(I) has a #ce("K^+") cation, and an anion with two cyanides on silver(I): $+1 + 2(-1) = -1$, so one #ce("K^+") balances it. It's #ans[#ce("K[Ag(CN)2]")], with a coordination number of 2.

=== The Structures of Complexes

The coordination number mostly decides the shape, the same way the number of electron regions did in VSEPR (Chapter 7). The ligands just spread out as far apart as they can around the metal. The four shapes you'll see constantly are in @fig19-geoms.

#fig("figures/geometries.svg", [The most common shapes of complexes (metal in purple, donor atoms in gray). Coordination number 4 can be either tetrahedral or square planar, depending on the metal ion], width: 96%) <fig19-geoms>

The one weird case is *coordination number 4*, which can be *tetrahedral* (109.5° angles) or *square planar* (90° and 180° angles). It depends on the metal's d electrons:

- *Tetrahedral* - usually metals with #dn(0) or #dn(10) ions, or metals in very low oxidation states, like #ce("[Ni(CO)4]") and #ce("[Zn(CN)4]^2-")
- *Square planar* - usually #dn(8) ions, like #ce("Ni^2+"), #ce("Pd^2+"), #ce("Pt^2+") and #ce("Au^3+"). For example #ce("[Ni(CN)4]^2-") and #ce("[PtCl4]^2-")

The reason square planar likes #dn(8) is crystal field theory, which is in 19.3. In a square planar complex, two ligands next to each other are *cis* (90° apart) and two across from each other are *trans* (180° apart). That matters a lot for isomers.

@tab19-geoms has the full list, including the rarer higher coordination numbers.

#figure(
  table(
    columns: (auto, auto, auto),
    align: (center, left, left),
    [*Coordination number*], [*Shape*], [*Example*],
    [2], [linear], [#ce("[Ag(NH3)2]^+")],
    [3], [trigonal planar], [#ce("[Cu(CN)3]^2-")],
    [4], [tetrahedral (#dn(0), #dn(10) or low oxidation state)], [#ce("[Ni(CO)4]")],
    [4], [square planar (#dn(8))], [#ce("[Ni(CN)4]^2-")],
    [5], [trigonal bipyramidal], [#ce("[Fe(CO)5]")],
    [5], [square pyramidal], [#ce("[VO(CN)4]^2-")],
    [6], [octahedral], [#ce("[Co(NH3)6]^3+")],
    [7], [pentagonal bipyramidal], [#ce("[ZrF7]^3-")],
    [8], [square antiprism], [#ce("[ReF8]^2-")],
    [8], [dodecahedral], [#ce("[Mo(CN)8]^4-")],
    [9 and up], [more complicated shapes], [#ce("[ReH9]^2-")],
  ),
  caption: [Shapes of complexes by coordination number. 2, 4 and 6 are by far the most common],
) <tab19-geoms>

=== Isomerism in Complexes

*Isomers* are compounds with the same formula but a different arrangement of atoms. Complexes have a bunch of different kinds. The two that come up the most are about how the ligands are arranged in space (*stereoisomers*).

==== Geometric Isomers

- *Geometric isomers* - same atoms, same bonds, but the ligands are in different spots around the metal. Also called *cis-trans isomers*

These show up in *square planar* and *octahedral* complexes, but never in tetrahedral ones (every corner of a tetrahedron is next to every other corner, so there's no "across from" spot). Both kinds are in @fig19-cistrans.

#fig("figures/cis-trans.svg", [Geometric isomers. In the square planar #ce("[Pt(NH3)2Cl2]") and the octahedral #ce("[Co(NH3)4Cl2]^+"), the two Cl's are either next to each other (cis) or across from each other (trans). They're different compounds, with different colors, polarity and even different uses], width: 100%) <fig19-cistrans>

- *cis* - the two identical ligands are *next to each other* (90° apart)
- *trans* - the two identical ligands are *across from each other* (180° apart)

These are really different compounds, not just two ways of drawing the same thing. The two isomers of #ce("[Co(NH3)4Cl2]^+") are even different colors: cis is *violet* and trans is *green*. The cis one is also *polar* (the two Cl's are on the same side, so their pulls add up), while the trans one is *nonpolar* (the two Cl's pull in opposite directions and cancel). So they have different dipole moments and solubilities too. And for #ce("[Pt(NH3)2Cl2]"), cisplatin is a cancer drug and transplatin doesn't work at all.

#block(breakable: false)[
*Ex.* Name the complex #ce("cis-[Pt(NH3)2Cl2]") in @fig19-cistrans, and draw and name its other isomer.

*Solution*

Pt is +2 ($x + 0 + 2(-1) = 0$) and the complex is neutral, so it's cis-diamminedichloroplatinum(II). In the other isomer the two Cl's are across from each other, which is the second structure in @fig19-cistrans:

#align(center)[#ans[trans-diamminedichloroplatinum(II)]]
]

==== Optical Isomers

- *Optical isomers* (*enantiomers*) - two molecules that are *mirror images* of each other but *can't be lined up on top of each other*, like your left and right hands
- *Chiral* - a molecule that has a non-superimposable mirror image

A tris-chelate like #ce("[Co(en)3]^3+") is the classic example. The three en's wrap around the metal like a propeller, and the propeller can twist one way or the other, as shown in @fig19-optical. No matter how you rotate one of them, it won't match up with its mirror image. The cis isomer of #ce("[Co(en)2Cl2]^+") is chiral too (the trans one isn't, since it has a mirror plane through it).

#fig("figures/optical.svg", [The two enantiomers of #ce("[Co(en)3]^3+"). Each green curve is one en ligand bridging two cis spots. The two molecules are mirror images, but you can't rotate one to match the other, just like a left and a right hand], width: 76%) <fig19-optical>

Enantiomers have the *same* physical properties (melting point, color, everything) except for two things. They rotate polarized light in opposite directions (that's where "optical" comes from), and they react differently with *other* chiral molecules. That second one matters a ton in biology, because DNA is chiral (it's a right-handed helix). DNA binds one enantiomer of a tris-chelate complex much better than its mirror image.

==== Linkage and Ionization Isomers

There are also isomers where the actual bonds are different (*structural isomers*):

- *Linkage isomers* - a ligand that can bond through two different atoms. Thiocyanate (#ce("SCN^-")) can bond through S or through N, so #ce("[Co(NH3)5SCN]^2+") and #ce("[Co(NH3)5NCS]^2+") are different compounds. Cyanide can bond through C (cyano) or N (isocyano) the same way
- *Ionization isomers* - an anion swaps places between being a ligand inside the brackets and a counter ion outside. Like #ce("[CoCl6]Br") versus #ce("[CoCl5Br]Cl"). They'd give different ions in water (#ce("Br^-") versus #ce("Cl^-"))

@tab19-isomers has all four kinds side by side.

#figure(
  table(
    columns: (auto, 1fr, auto),
    align: (left, left, left),
    [*Type*], [*What's different*], [*Example*],
    [geometric (cis-trans)], [where the ligands are around the metal], [cis/trans-#ce("[Pt(NH3)2Cl2]")],
    [optical (enantiomers)], [non-superimposable mirror images], [#ce("[Co(en)3]^3+")],
    [linkage], [which atom of the ligand bonds to the metal], [#ce("-SCN") vs #ce("-NCS")],
    [ionization], [which anion is inside the brackets], [#ce("[CoCl6]Br") vs #ce("[CoCl5Br]Cl")],
  ),
  caption: [The kinds of isomers in coordination compounds. The first two are stereoisomers (same bonds), and the last two are structural isomers (different bonds)],
) <tab19-isomers>

=== Coordination Complexes in Nature and Technology

Coordination compounds aren't just a lab thing. Some of the most important molecules in living things are built around a metal ion held by a big ring-shaped ligand called a *porphyrin*, which bonds through 4 N's (a tetradentate chelate).

- *Chlorophyll* - a #ce("Mg^2+") ion in a porphyrin-like ring. It absorbs red and violet light and reflects green, which is why plants are green, and the energy it absorbs runs photosynthesis. (Magnesium isn't a transition metal, so this shows main group metals make complexes too)
- *Heme* (in hemoglobin) - an #ce("Fe^2+") ion in a porphyrin. That's 4 of its 6 octahedral spots. The 5th is an N from the protein, and the 6th is where #ce("O2") binds. It only carries oxygen when the iron is #ce("Fe^2+"). Carbon monoxide is so toxic because it binds to that 6th spot about 200 times more strongly than #ce("O2"), so it blocks oxygen from getting on
- *Vitamin #ce("B12")* - built around a cobalt ion

They're used for colors too. *Copper phthalocyanine* is a square planar copper complex that's a common blue pigment in paints and inks.

==== Chelation Therapy

Chelating ligands are great at grabbing metal ions and holding on, so they're used to *pull toxic metals out of the body*. The ligand wraps up the metal ion, and the complex gets flushed out through the kidneys.

- *EDTA* - used for lead poisoning
- *BAL* (British Anti-Lewisite) - made during World War I against the arsenic war gas lewisite. Now used for arsenic, mercury, thallium and chromium
- *DMSA* (dimercaptosuccinic acid) - another drug for heavy metal poisoning
- *Enterobactin* - a ligand made by bacteria that grabs iron very strongly. It's used to remove extra iron from patients with diseases like Cooley's anemia, who get iron buildup from all their blood transfusions

The same idea is used outside of medicine. Chelating agents are added to detergents to *soften water* (they grab the #ce("Ca^2+"), #ce("Mg^2+") and #ce("Fe^2+") so they can't make scum), and EDTA is added to foods, paper and textiles to lock up metal ions that would make them go bad.

#block(breakable: false)[
*Ex.* DMSA has 4 O atoms and 2 S atoms that all have lone pairs, but it acts as a *bidentate* ligand. Why can't it use all six at once, and which two does it usually use?

*Solution*

The donor atoms are spread out along a short chain, so the molecule can't bend around enough to get more than two of them onto the same metal at once. The most common way it binds is through #ans[one S and one O], which closes a five-membered ring with the metal, the same size ring en makes in @fig19-dentate (b).
]

The catch with chelation therapy is that it isn't picky enough. It can also grab metal ions the body *needs*, like #ce("Ca^2+"), #ce("Fe^2+"), #ce("Zn^2+") and #ce("Cu^2+"). That's why it's only used for actual heavy metal poisoning.

==== Electroplating and Cancer Drugs

Two more big ones:

- *Electroplating* - plating silver or gold onto something works way better from a solution of the cyanide complex (#ce("[Ag(CN)2]^-") or #ce("[Au(CN)2]^-")) than from the plain metal ion. The coating comes out smoother and sticks better
- *Cisplatin* - #ce("cis-[Pt(NH3)2Cl2]"), approved as a cancer drug in 1978. It binds to the DNA in cancer cells and stops them from copying. Only the *cis* isomer works (that's geometric isomerism mattering a lot). Newer platinum drugs like carboplatin and oxaliplatin are based on it and have fewer side effects

=== Transition Metal Catalysts

Over 90% of all manufactured products use a catalyst somewhere in making them, and a lot of those catalysts are transition metals or their compounds. Vanadium oxide (#ce("V2O5")) is the catalyst for making sulfuric acid, which is made at a rate of about 230 million tons a year. Titanium-based catalysts make polyethylene, and other metal catalysts are used for plastics, detergents, fertilizers and paints. Catalysts make all of this cheaper and cleaner, because the reactions can run at lower temperatures and make fewer side products (Chapter 12).

=== Deanna D'Alessandro

Dr. Deanna D'Alessandro, a chemist at the University of Sydney, designs new materials with metals in them that have unusual electronic, optical and magnetic properties. Two of her projects are catalysts that turn the #ce("CO2") from power plants into useful chemicals, and porous materials whose holes change size when light hits them, which could be used for hydrogen fuel cells and electronics.

== Spectroscopic and Magnetic Properties of Coordination Compounds

Now for why transition metal complexes are colored and magnetic. Valence bond theory (Chapter 8) can describe their shapes, but it can't explain either of these. The model that does is *crystal field theory*.

=== Crystal Field Theory

- *Crystal field theory (CFT)* - a model that treats the metal ion and the ligands as just *point charges*. It ignores covalent bonding completely and only looks at how the ligands' electrons *repel* the metal's *d electrons*

That sounds too simple to work, but it explains a lot. Here's the idea. A free metal ion's five d orbitals all have the same energy (they're *degenerate*). Now bring in six ligands from the six directions of an octahedron, along the x, y and z axes. Their lone pairs are negative, and so are the metal's d electrons, so the d electrons get pushed up in energy. But the five d orbitals point in different directions, so they *don't all get pushed up the same amount*. That's shown in @fig19-dorb.

#fig("figures/d-orbitals.svg", [Two d orbitals in an octahedral field, looking down the z axis at the 4 ligands in the xy plane. (a) #box[$d_(x^2-y^2)$] points straight at the ligands, so its electrons get repelled a lot. (b) #box[$d_(x y)$] points between them, so it's repelled less], width: 82%) <fig19-dorb>

- *#eg orbitals* - #box[$d_(z^2)$] and #box[$d_(x^2-y^2)$]. They point *right at* the ligands (along the axes), so they get pushed up a lot. These end up *higher* in energy
- *#t2g orbitals* - #box[$d_(x y)$], #box[$d_(x z)$] and #box[$d_(y z)$]. They point *between* the ligands, so they're pushed up less. These end up *lower* in energy

So the five orbitals split into a group of 3 on the bottom and a group of 2 on top, as shown in @fig19-split.

- *Crystal field splitting energy (#doct)* - the energy gap between the #t2g and #eg orbitals in an octahedral complex

#fig("figures/oct-split.svg", [The d orbitals splitting in an octahedral field. In the free ion all five have the same energy. Surrounding the metal pushes them all up, but the two #eg orbitals that point at the ligands go up more than the three #t2g orbitals that point between them. The gap is #doct], width: 86%) <fig19-split>

==== The Spectrochemical Series

How big #doct is depends on the *ligand*. Some ligands split the d orbitals a lot (*strong-field ligands*) and some only a little (*weak-field ligands*). Ordering them from smallest to biggest splitting gives the *spectrochemical series*:

#align(center)[#ce("I^-") < #ce("Br^-") < #ce("Cl^-") < #ce("F^-") < #ce("H2O") < #ce("NH3") < en < #ce("NO2^-") < #ce("CN^-")]

The halides on the left are weak-field and cyanide on the right is strong-field. This is just an experimental order, so it has to be memorized (CFT doesn't predict it, since a point charge can't tell an #ce("I^-") from a #ce("CN^-")). The metal matters too. A higher charge on the metal pulls the ligands in closer and gives a bigger #doct.

==== Pairing Energy, High Spin and Low Spin

Now fill in the d electrons. By Hund's rule (Chapter 6), electrons go into orbitals of the same energy *one at a time* before they pair up, because putting two electrons in the same orbital costs energy.

- *Pairing energy (P)* - the energy it costs to put a second electron into an orbital that already has one

For #dn(1) to #dn(3), there's no decision: each electron just goes into its own #t2g orbital. The 4th electron is where it gets interesting. It can either *pair up* in a #t2g orbital (costs P) or *jump up* to an #eg orbital (costs #doct). It does whichever is cheaper:

- *Δ#sub[oct] < P* (weak-field ligand) - it's cheaper to jump up, so the electrons spread out into all five orbitals before pairing. Lots of unpaired electrons, so this is a *high-spin complex*
- *Δ#sub[oct] > P* (strong-field ligand) - it's cheaper to pair up, so the electrons fill all three #t2g orbitals before any go into #eg. Fewer unpaired electrons, so this is a *low-spin complex*

The best example is two #ce("Fe^2+") complexes, which are both #dn(6) but end up completely different, as shown in @fig19-spin.

#fig("figures/spin.svg", [Two #dn(6) iron(II) complexes. Water is a weak-field ligand, so #doct is small and #ce("[Fe(H2O)6]^2+") is high spin with 4 unpaired electrons. Cyanide is a strong-field ligand, so #doct is big and #ce("[Fe(CN)6]^4-") is low spin with none], width: 74%) <fig19-spin>

High spin versus low spin only makes a difference for *#dn(4) through #dn(7)*. With 1 to 3 electrons, they all fit in #t2g without pairing either way. With 8 to 10, #t2g is full and the rest have to go to #eg either way, so both choices give the same thing. It's all in @tab19-spin.

#block(breakable: false)[
*Ex.* Predict how many unpaired electrons are in each complex: (a) #ce("K3[CrI6]") (b) #ce("[Cu(en)2(H2O)2]Cl2") (c) #ce("Na3[Co(NO2)6]")

*Solution*

+ The 3 #ce("K^+") make the complex #ce("[CrI6]^3-"), so Cr is $-3 - 6(-1) = +3$. Chromium is group 6, so #ce("Cr^3+") is #dn(3). Three electrons go into the three #t2g orbitals one each, no matter how strong the field is:
  #align(center)[#ans[3 unpaired]]
+ The 2 #ce("Cl^-") make the complex 2+, and en and water are neutral, so Cu is +2. Copper is group 11, so #ce("Cu^2+") is #dn(9). Six electrons fill #t2g and three go into #eg, so one #eg orbital is left with one electron:
  #align(center)[#ans[1 unpaired]]
+ The 3 #ce("Na^+") make the complex #ce("[Co(NO2)6]^3-"), so Co is $-3 - 6(-1) = +3$. Cobalt is group 9, so #ce("Co^3+") is #dn(6). That's in the #dn(4) to #dn(7) range, so the ligand matters. #ce("NO2^-") is near the strong end of the spectrochemical series, so it's low spin and all six electrons pair up in #t2g:
  #align(center)[#ans[0 unpaired]]
]

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: (center, left, center, center),
    [*d electrons*], [*Example ions*], [*Unpaired (high spin)*], [*Unpaired (low spin)*],
    [#dn(1)], [#ce("Ti^3+")], [1], [1],
    [#dn(2)], [#ce("V^3+")], [2], [2],
    [#dn(3)], [#ce("Cr^3+")], [3], [3],
    [#dn(4)], [#ce("Cr^2+"), #ce("Mn^3+")], [*4*], [*2*],
    [#dn(5)], [#ce("Mn^2+"), #ce("Fe^3+")], [*5*], [*1*],
    [#dn(6)], [#ce("Fe^2+"), #ce("Co^3+")], [*4*], [*0*],
    [#dn(7)], [#ce("Co^2+")], [*3*], [*1*],
    [#dn(8)], [#ce("Ni^2+")], [2], [2],
    [#dn(9)], [#ce("Cu^2+")], [1], [1],
    [#dn(10)], [#ce("Zn^2+"), #ce("Cu^+")], [0], [0],
  ),
  caption: [Unpaired electrons in octahedral complexes. High and low spin only give different answers for #dn(4) to #dn(7) (in bold)],
) <tab19-spin>

==== Other Geometries

The splitting pattern depends on the shape, since it's all about which orbitals point at the ligands. The three common shapes are compared in @fig19-geomsplit.

#fig("figures/geom-split.svg", [d orbital splitting for the three common shapes. Tetrahedral is octahedral flipped upside down and much smaller. Square planar is what you get by pulling the two z ligands off an octahedron, so the orbitals with a z in them drop down and #box[$d_(x^2-y^2)$] ends up way on top by itself], width: 80%) <fig19-geomsplit>

- *Tetrahedral* - the 4 ligands sit *between* the axes. So it's flipped compared to octahedral: the *e* set (#box[$d_(z^2)$], #box[$d_(x^2-y^2)$]) is lower and the *t#sub[2]* set (#box[$d_(x y)$], #box[$d_(x z)$], #box[$d_(y z)$]) is higher. There are only 4 ligands and none of them point straight at an orbital, so the splitting is a lot smaller: #box[$Delta_"tet" = 4/9 Delta_"oct"$]. That's almost always smaller than P, so *tetrahedral complexes are basically always high spin*
- *Square planar* - take an octahedron and pull off the two ligands on the z axis. Every orbital with a z in it (#box[$d_(z^2)$], #box[$d_(x z)$], #box[$d_(y z)$]) feels less repulsion and drops down. The ones in the xy plane go up, especially #box[$d_(x^2-y^2)$], which points right at all 4 ligands. A #dn(8) ion can put all 8 electrons in the four lower orbitals and leave #box[$d_(x^2-y^2)$] empty, which is why #dn(8) ions like square planar so much (and why they're diamagnetic)

*Ex.* Draw the energy diagram for the d orbitals in a tetrahedral field, and predict how many unpaired electrons a tetrahedral #dn(4) ion has.

*Solution*

+ The diagram is the tetrahedral one in @fig19-geomsplit: the two *e* orbitals on the bottom, and the three *t#sub[2]* orbitals a little above them (#dtet is only 4/9 of #doct)
+ The splitting is small, so it's high spin. The first two electrons go into the two *e* orbitals, and the next two go up into the *t#sub[2]* orbitals instead of pairing:
  #align(center)[#ans[4 unpaired]]

=== Magnetic Moments of Molecules and Ions

Unpaired electrons are what make something magnetic, and that's how we can actually *check* the high spin and low spin predictions in a lab.

- *Paramagnetic* - has *unpaired* electrons, so it's *attracted* into a magnetic field. #ce("O2") is an example (Chapter 8)
- *Diamagnetic* - *all* electrons are paired, so it's very slightly *pushed out* of a magnetic field. #ce("N2"), #ce("Na^+") and #ce("[Fe(CN)6]^4-") are examples

The more unpaired electrons, the more strongly paramagnetic it is (the bigger its *magnetic moment*). So you can weigh a sample in a magnetic field, figure out how many unpaired electrons it has, and see whether it's high or low spin. @fig19-spin's two complexes are exactly this. #ce("[Fe(H2O)6]^2+") has 4 unpaired electrons and is strongly paramagnetic. #ce("[Fe(CN)6]^4-") has none and is diamagnetic, even though both have #ce("Fe^2+") in them.

==== The Spin-Only Formula

To turn a measured magnetic moment into a number of unpaired electrons (n), there's a simple formula that works well for first series metals. The moment $mu$ is in units called Bohr magnetons (BM):

$ mu = sqrt(n(n + 2)) "BM" $

For #ce("[Fe(H2O)6]^2+") with 4 unpaired electrons, $mu = sqrt(4(6)) = 4.90$ BM. For #ce("[Fe(CN)6]^4-") with 0, it's 0 BM. Measuring something close to 4.9 BM tells you it's high spin.

=== Colors of Transition Metal Complexes

Here's where the color comes from. The gap #doct happens to be about the same size as the energy of a photon of *visible light*. So when white light hits a complex, a d electron can absorb a photon and jump from a #t2g orbital up to an #eg orbital. The photon it absorbs has exactly the energy of the gap:

#block(breakable: false, width: 100%)[
$ Delta_"oct" = E_"photon" = h nu = (h c) / lambda $
]

The complex absorbs that one color out of the white light, and the color we see is everything left over. That leftover color is the *complementary color* of the one that got absorbed, which is the color directly across from it on a *color wheel*, as shown in @fig19-colorwheel.

#fig("figures/color-wheel.svg", [A color wheel. A complex absorbs one color of light and looks like the color across the wheel from it. Wavelength ranges are approximate], width: 86%) <fig19-colorwheel>

So if a complex absorbs red light, it looks *green*. If it absorbs violet, it looks *yellow*. The deep blue of #ce("[Cu(NH3)4]^2+") is because it absorbs orange and red light.

This ties straight back to the spectrochemical series. A bigger #doct means a higher energy photon gets absorbed, which means a *shorter* wavelength (toward violet). So:

- *Strong-field ligands* (big #doct) - absorb the high energy end (violet, blue), so the complex usually looks *yellow, orange or red*
- *Weak-field ligands* (small #doct) - absorb the low energy end (red, orange), so the complex usually looks *green, blue or indigo*

And a metal ion with *no* way to do a d-to-d jump is *colorless*. That's a #dn(0) ion like #ce("Sc^3+") or #ce("Ti^4+") (no d electrons to move) or a #dn(10) ion like #ce("Zn^2+") or #ce("Cu^+") (no empty d spot to move into). That's why #ce("Cu^+") compounds are usually white, but #ce("Cu^2+") (#dn(9)) compounds are blue or green.

*Ex.* #ce("[Ti(H2O)6]^3+") has one d electron. It absorbs light from about 450 to 600 nm, with the strongest absorption at 499 nm. (a) What is #doct in joules (for one ion) and in kJ/mol? (b) What color is the solution?

*Solution*

+ The energy of one 499 nm photon is the size of the gap. Convert nm to m in the same chain, and the meters and seconds cancel:
  $ Delta_"oct" = (h c) / lambda = (6.626 times 10^(-34) "J" dot #x("s")) times (2.998 times 10^8 #x("m")) / #x("s") times 1 / (499 #x("nm")) times (10^9 #x("nm")) / (1 #x("m")) $
  #align(center)[#ans[$3.98 times 10^(-19)$ J per ion]]
+ To get it per mole, multiply by Avogadro's number and convert J to kJ:
  $ (3.98 times 10^(-19) #x("J")) / #x("ion") times (6.022 times 10^23 #x("ions")) / "mol" times (1 "kJ") / (1000 #x("J")) $
  #align(center)[#ans[240 kJ/mol]]
+ It absorbs from 450 to 600 nm, which is blue, green, yellow and some orange. What's left is the red end and the violet end, which together look #ans[purple]

(OpenStax rounds the frequency to $6.01 times 10^14$ Hz first and gets $3.99 times 10^(-19)$ J. Keeping all the digits until the end gives $3.98 times 10^(-19)$ J.)

Going backwards works too. A *green* complex looks green because it absorbs *red* light, so it's absorbing somewhere in the 620 to 750 nm range.

#block(breakable: false)[
#heading(level: 2, numbering: none)[Chapter 19 Summary] <summary19>

The big ideas from this chapter:

- *Transition metals* - groups 3 to 11, with partly filled d orbitals. Ions lose their s electrons first, so the d count is the group number minus the charge (for the first series)
- *Oxidation states* - the number of them peaks in the middle of the series (Mn goes up to +7). High oxidation states are strong oxidizers, and they get more stable going down a group
- *Getting the metal out* - treat the ore, smelt it with a reducing agent (CO in a blast furnace for iron), then refine it (electrolysis for copper, cyanide and zinc for silver)
- *Compounds* - low oxidation states are ionic and their oxides are basic. High oxidation states are covalent and their oxides are acidic
- *Coordination compounds* - a metal (Lewis acid) with ligands (Lewis bases) attached by coordinate covalent bonds. The coordination number counts *donor atoms*, so en and oxalate count twice
- *Naming* - cation before anion, ligands alphabetically before the metal, Roman numeral oxidation state, and -ate on the metal if the complex is an anion
- *Shapes* - 2 is linear, 4 is tetrahedral or square planar (#dn(8)), 6 is octahedral
- *Isomers* - geometric (cis/trans), optical (mirror images), linkage and ionization
- *Crystal field theory* - ligands split the d orbitals. In an octahedron, #eg goes up and #t2g goes down, with a gap of #doct. Tetrahedral is flipped and only 4/9 as big
- *High vs. low spin* - weak-field ligands (#doct < P) give high spin, strong-field ligands (#doct > P) give low spin. It only matters for #dn(4) to #dn(7)
- *Magnetism* - unpaired electrons mean paramagnetic, all paired means diamagnetic
- *Color* - an electron absorbs a photon to jump the #doct gap, and you see the complementary color. Strong-field complexes look yellow to red, weak-field ones look green to blue
]

For almost every problem in this chapter, the first step is the same: find the metal's oxidation state from the charges, then count its d electrons. Everything else (the name, the spin, the magnetism, the color) builds on those two numbers.
