#import "/template.typ": *

#show: chapter.with(7)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]

= Chemical Bonding and Molecular Geometry

So far we've treated atoms mostly one at a time. This chapter is about what holds them together. There are two big kinds of bonds: *ionic bonds*, where one atom hands electrons to another and the ions stick because of opposite charges, and *covalent bonds*, where atoms share electrons. Once we know how atoms bond, we can draw the molecule (a Lewis structure), figure out its 3D shape (VSEPR) and tell whether it's polar. Almost everything in the next few chapters (intermolecular forces, solubility, acid strength) builds on this, so it's worth getting really comfortable with it.

== Ionic Bonding

=== The Formation of Ionic Compounds

An *ionic bond* is the electrostatic attraction between oppositely charged ions. It usually forms between a metal and a nonmetal. Metals have low ionization energies, so they lose electrons easily and become *cations* (+). Nonmetals have high electron affinities, so they take those electrons and become *anions* (−).

The classic example is sodium chloride. As shown in @fig7-transfer, sodium (2, 8, 1) has one lonely electron in its outer shell, and chlorine (2, 8, 7) is one electron short of a full shell. Sodium gives its electron to chlorine. Now #ce("Na^+") looks like neon and #ce("Cl^-") looks like argon, and the opposite charges pull the two ions together.

#fig("figures/transfer.svg", [Sodium gives its one valence electron to chlorine. Both ions end up with a full outer shell, like the nearest noble gas, and the opposite charges attract], width: 92%) <fig7-transfer>

Losing an electron actually *costs* sodium energy (its first ionization energy is 496 kJ/mol), and chlorine only gets back 349 kJ/mol when it grabs that electron. So why does it happen at all? The payoff comes when the ions come together into a solid. That attraction releases a huge amount of energy, way more than the cost of making the ions. We'll put numbers on this in the Born-Haber section.

An important thing about ionic compounds is that there are no separate "molecules." In @fig7-lattice, every #ce("Na^+") is surrounded by 6 #ce("Cl^-") and every #ce("Cl^-") is surrounded by 6 #ce("Na^+"), over and over in all three directions. This repeating 3D pattern is called a *crystal lattice*. The formula NaCl just tells you the *ratio* of ions (1 to 1), not a molecule. That's why we call it a *formula unit*.

#fig("figures/lattice.svg", [Part of the sodium chloride crystal lattice. Each ion is surrounded by six ions of the opposite charge, so there's no single NaCl molecule, just a 1:1 ratio of ions], width: 80%) <fig7-lattice>

Because every ion is held by many neighbors, ionic compounds share some properties:

- *High melting points* - you have to break a lot of strong attractions to get the ions moving (NaCl melts at 801 °C)
- *Hard but brittle* - if a layer shifts, like charges end up next to each other, they repel and the crystal cracks
- *Conduct electricity when melted or dissolved, but not as solids* - the ions are the charge carriers, and they can only move in a liquid or a solution

The total charge of an ionic compound is always zero, so the charges have to cancel. For calcium fluoride, Ca loses 2 electrons and each F only takes 1, so it takes two F atoms for every Ca. The formula is #ce("CaF2").

=== Electronic Structures of Cations

When an atom forms a cation, it loses electrons from its *outermost shell first*, the one with the highest $n$. For main group elements that's simple, because they usually lose all their valence electrons and end up with the configuration of the noble gas before them. @tab7-ions shows the charges you'll see over and over.

#figure(
  table(
    columns: 4,
    align: (left, center, left, left),
    [*Group*], [*Usual charge*], [*Why*], [*Examples*],
    [1], [+1], [loses 1 valence e⁻], [#ce("Li^+"), #ce("Na^+"), #ce("K^+")],
    [2], [+2], [loses 2 valence e⁻], [#ce("Mg^2+"), #ce("Ca^2+"), #ce("Ba^2+")],
    [13], [+3], [loses 3 valence e⁻], [#ce("Al^3+")],
    [15], [−3], [gains 3 e⁻], [#ce("N^3-"), #ce("P^3-")],
    [16], [−2], [gains 2 e⁻], [#ce("O^2-"), #ce("S^2-")],
    [17], [−1], [gains 1 e⁻], [#ce("F^-"), #ce("Cl^-"), #ce("Br^-")],
  ),
  caption: [The usual ion charges for main group elements. Each ion ends up with the same number of electrons as the nearest noble gas],
) <tab7-ions>

Transition metals are the tricky ones. They fill the 4s orbital *before* the 3d when you build up the atom, but when they form ions, they lose the *4s electrons first*, because 4s is the outer shell ($n = 4$). Iron is the example in @fig7-fe. Iron is [Ar]#h(0.1em)3d#super[6]#h(0.05em)4s#super[2]. To make #ce("Fe^2+") it loses both 4s electrons, and to make #ce("Fe^3+") it loses one more, this time from the 3d.

#fig("figures/fe-boxes.svg", [Orbital diagrams for Fe, Fe#super[2+] and Fe#super[3+]. The 4s electrons leave first even though 4s filled first, and then one 3d electron leaves], width: 90%) <fig7-fe>

#fig("figures/ionic-lewis.svg", [Ionic bonding drawn with Lewis symbols. Sodium gives its one electron to chlorine, and calcium gives one electron to each of two fluorines, which is why the formula is CaF#sub[2]], width: 95%) <fig7-ionic-lewis>

*Ex.* Write the electron configurations of #ce("Fe^3+") and #ce("Sn^2+").

*Solution*

+ Fe is [Ar]#h(0.1em)3d#super[6]#h(0.05em)4s#super[2]. Take the two 4s electrons first, then one 3d electron:
  #align(center, ans[Fe#super[3+]: [Ar]#h(0.1em)3d#super[5]])
+ Sn is [Kr]#h(0.1em)4d#super[10]#h(0.05em)5s#super[2]#h(0.05em)5p#super[2]. The 5p electrons are the outermost (highest energy in the n = 5 shell), so those 2 leave:
  #align(center, ans[Sn#super[2+]: [Kr]#h(0.1em)4d#super[10]#h(0.05em)5s#super[2]])

Notice that #ce("Fe^3+") (3d#super[5]) has a half-filled d subshell, which is extra stable. That's one reason #ce("Fe^3+") is so common.

=== Electronic Structures of Anions

Anions are easier. A nonmetal *adds* electrons into its partly filled p orbitals until it reaches the next noble gas configuration. As you can see on the right of @fig7-ionic-lewis, each F atom (7 valence electrons) takes one electron and becomes #ce("F^-") with a full octet.

*Ex.* Write the electron configurations of #ce("P^3-") and #ce("Se^2-").

*Solution*

+ P is [Ne]#h(0.1em)3s#super[2]#h(0.05em)3p#super[3]. Add 3 electrons to fill the 3p:
  #align(center, ans[P#super[3−]: [Ne]#h(0.1em)3s#super[2]#h(0.05em)3p#super[6] = [Ar]])
+ Se is [Ar]#h(0.1em)3d#super[10]#h(0.05em)4s#super[2]#h(0.05em)4p#super[4]. Add 2 electrons to fill the 4p:
  #align(center, ans[Se#super[2−]: [Ar]#h(0.1em)3d#super[10]#h(0.05em)4s#super[2]#h(0.05em)4p#super[6] = [Kr]])

Ions and atoms with the same configuration are called *isoelectronic*. #ce("O^2-"), #ce("F^-"), Ne, #ce("Na^+") and #ce("Mg^2+") all have 10 electrons ([Ne]), but they aren't the same size. The more protons pulling on those 10 electrons, the smaller the ion, so #ce("O^2-") is the biggest and #ce("Mg^2+") is the smallest.

== Covalent Bonding

=== Formation of Covalent Bonds

When two nonmetals bond, neither one wants to give up electrons, so they *share* them instead. A *covalent bond* is a shared pair of electrons between two atoms. Both nuclei are attracted to the shared pair in between them, and that's what holds the atoms together.

Hydrogen (#ce("H2")) is the simplest example, and @fig7-h2 shows the energy as two H atoms come together. When they're far apart (right side) they don't feel each other, so the energy is 0. As they get closer, each nucleus starts attracting the other atom's electron and the energy drops. If they get *too* close, the two positive nuclei repel each other and the energy shoots up. The bottom of the curve is the happy medium:

- *Bond length* - the distance between the nuclei at the lowest energy (74 pm for #ce("H2"))
- *Bond energy* - the energy needed to break the bond, which is the depth of the well (436 kJ/mol for #ce("H2"))

#fig("figures/h2-curve.svg", [Potential energy of two H atoms as the distance between them changes. The bottom of the well is the bond: 74 pm apart, and it takes 436 kJ/mol to pull them apart again], width: 85%) <fig7-h2>

Breaking a bond always takes energy, and making a bond always releases energy. *MEMORIZE THIS!!!* It's the key to the bond energy calculations later in this chapter.

=== Pure vs. Polar Covalent Bonds

If two identical atoms share electrons, like H–H or Cl–Cl, they pull on the pair equally. That's a *pure covalent bond* (also called nonpolar covalent).

If the atoms are different, one usually pulls harder. In H–Cl, chlorine pulls the shared electrons closer to itself, so the Cl end is slightly negative and the H end is slightly positive. That's a *polar covalent bond*. We write the partial charges with a lowercase delta: δ+ and δ−.

@fig7-density compares the three cases. H–H shares evenly, H–Cl shares unevenly with the cloud pulled toward Cl, and in NaCl the electron isn't shared at all. It's transferred.

#fig("figures/density.svg", [Where the bonding electrons sit in three kinds of bonds. In H–H they're shared equally, in H–Cl they're pulled toward Cl (δ−), and in NaCl the electron is transferred completely], width: 95%) <fig7-density>

=== Electronegativity

*Electronegativity* (EN) is how strongly an atom pulls on the electrons *in a bond*. It's on a scale made by Linus Pauling, where fluorine is the highest at 4.0. The trend is shown in @fig7-en:

- EN *increases across a period* (left to right), because the nuclear charge goes up while the electrons stay in the same shell
- EN *decreases down a group*, because the valence electrons are farther from the nucleus

So the most electronegative elements are in the top right corner (F, O, N, Cl), and the least electronegative are in the bottom left (Cs, Rb, K). Noble gases are left out because they usually don't form bonds.

#fig("figures/en-table.svg", [Pauling electronegativities of the main group elements. Darker means more electronegative. EN goes up across a period and up a group, so F is the highest], width: 95%) <fig7-en>

==== Electronegativity versus Electron Affinity

These two sound alike, so don't mix them up!

- *Electron affinity* - the energy change when an *isolated gas atom* gains an electron. It's an actual measured energy (in kJ/mol)
- *Electronegativity* - how strongly an atom pulls on shared electrons *inside a bond*. It's a made-up scale with no units, worked out from bond energies

Electron affinity is about one lone atom. Electronegativity is about an atom that's already bonded to something.

=== Electronegativity and Bond Type

The bigger the difference in electronegativity (ΔEN) between two atoms, the more polar the bond. If the difference is big enough, the electrons basically get transferred and the bond is ionic. @tab7-bond-type gives the rough cutoffs.

#figure(
  table(
    columns: 3,
    align: (left, center, left),
    [*Bond type*], [*ΔEN*], [*Example*],
    [pure (nonpolar) covalent], [less than 0.4], [H–H: 2.1 − 2.1 = 0],
    [polar covalent], [0.4 to 1.8], [H–Cl: 3.0 − 2.1 = 0.9],
    [ionic], [more than 1.8], [Na–Cl: 3.0 − 0.9 = 2.1],
  ),
  caption: [Bond type from the electronegativity difference. The cutoffs are only a guide, and there are exceptions],
) <tab7-bond-type>

Think of bond types as a spectrum instead of three separate boxes. A ΔEN of 1.7 and a ΔEN of 1.9 aren't that different, they're just on either side of a line we drew. There are exceptions too. HF has a ΔEN of 1.9, but it's still a covalent molecule (it boils at about 20 °C, nothing like an ionic solid!). A better rule of thumb is that metal + nonmetal is usually ionic and nonmetal + nonmetal is usually covalent.

*Ex.* Rank these bonds from least polar to most polar: C–H, C–N, C–O, N–H, O–H, S–H.

*Solution*

+ Find ΔEN for each bond from @fig7-en, the bigger EN minus the smaller one. The results are in @tab7-polarity
+ Put them in order from smallest to biggest ΔEN:
  #align(center, ans[C–H = S–H < C–N < N–H < C–O < O–H])

#figure(
  table(
    columns: 3,
    align: (left, center, left),
    [*Bond*], [*ΔEN*], [*Negative end*],
    [C–H], [2.5 − 2.1 = 0.4], [C],
    [S–H], [2.5 − 2.1 = 0.4], [S],
    [C–N], [3.0 − 2.5 = 0.5], [N],
    [N–H], [3.0 − 2.1 = 0.9], [N],
    [C–O], [3.5 − 2.5 = 1.0], [O],
    [O–H], [3.5 − 2.1 = 1.4], [O],
  ),
  caption: [Electronegativity differences for the bonds in the example. The more electronegative atom is always the δ− end],
) <tab7-polarity>

== Lewis Symbols and Structures

=== Lewis Symbols

A *Lewis symbol* is the element's symbol with its valence electrons drawn as dots around it. You put one dot on each of the four sides first, then start pairing them up. For main group elements, the number of valence electrons is the last digit of the group number (group 1 has 1, group 13 has 3, group 17 has 7), as you can see in @fig7-symbols.

#fig("figures/lewis-symbols.svg", [Lewis symbols for periods 2 and 3. The number of dots is the number of valence electrons, and it's the same going down a group], width: 95%) <fig7-symbols>

We can use Lewis symbols to show ionic bonding too. Look back at @fig7-ionic-lewis. Sodium's one dot moves over to chlorine, and the chloride ion gets drawn in brackets with its charge, with all 8 dots.

=== Lewis Structures

A *Lewis structure* shows how the valence electrons are arranged in a molecule. Each shared pair (a bond) is drawn as a line, and the electrons that aren't shared are drawn as dots:

- *Bonding pair* - two electrons shared between two atoms, drawn as a line (–)
- *Lone pair* - two electrons that belong to only one atom, drawn as two dots (:)

For example, in #ce("Cl2"), each Cl has 7 valence electrons. They each share one to make a single bond, and each Cl ends up with 1 bonding pair plus 3 lone pairs.

=== The Octet Rule

Most atoms in molecules end up with *8 electrons* around them (counting the shared ones), just like a noble gas. This is the *octet rule*. Hydrogen is the big exception, since it only needs *2* electrons (like helium), so H always makes exactly one bond.

When you count electrons around an atom, the shared pairs count for *both* atoms. In H–Cl, the bonding pair counts toward H's 2 and also toward Cl's 8.

=== Double and Triple Bonds

Sometimes there aren't enough electrons for every atom to get 8 with only single bonds. Then atoms share more than one pair:

- *Single bond* - one shared pair (2 electrons), drawn as –
- *Double bond* - two shared pairs (4 electrons), drawn as =
- *Triple bond* - three shared pairs (6 electrons), drawn as ≡

In #ce("CO2"), carbon makes a double bond to each oxygen. In #ce("N2"), the two nitrogens share three pairs (a triple bond), and each N also has one lone pair. You can find more examples in @fig7-examples.

=== Writing Lewis Structures with the Octet Rule

These are the steps I use to draw a Lewis structure:

+ *Count the valence electrons.* Add up the valence electrons of every atom. For a negative ion add one electron per − charge, and for a positive ion take away one electron per + charge
+ *Draw the skeleton* with single bonds. The *least electronegative* atom usually goes in the center, and H is *never* the central atom (it can only make one bond). Every single bond uses 2 electrons
+ *Give the outer atoms their lone pairs* until each has an octet (except H, which is happy with 2)
+ *Put any leftover electrons on the central atom* as lone pairs
+ *If the central atom still doesn't have an octet*, move lone pairs from the outer atoms in to make double or triple bonds

@fig7-steps goes through these steps for #ce("CO2").

#fig("figures/lewis-steps.svg", [Drawing the Lewis structure of CO#sub[2] step by step. After step 2 every electron is used and carbon still only has 4, so each O shares one more pair to make two double bonds], width: 95%) <fig7-steps>

*Ex.* Draw the Lewis structure of #ce("CO2").

*Solution*

+ Count: C has 4 and each O has 6, so 4 + 2(6) = 16 valence electrons
+ Skeleton O–C–O. C is less electronegative than O, so C goes in the middle. Two bonds use 4 electrons, so 16 − 4 = 12 are left
+ Give each O three lone pairs (6 electrons each). That uses all 12, so 0 are left
+ There's nothing left over for carbon, and C only has 4 electrons (two bonds)
+ Move one lone pair from each O in to make a bond. Now it's O=C=O and every atom has 8:
  #align(center, ans[O=C=O, with 2 lone pairs on each O])

*Ex.* Draw the Lewis structures of #ce("OF2"), HCN and #ce("NO^+").

*Solution*

+ #ce("OF2"): 6 + 2(7) = 20 electrons. O is less electronegative than F, so O is central. Two single bonds use 4, the two F's take 6 each (12), and the last 4 go on O as two lone pairs. Every atom has 8, so no multiple bonds are needed
+ HCN: 1 + 4 + 5 = 10 electrons. C is the central atom (H can't be). After H–C–N (4 electrons), the 6 left go on N, and C only has 4. Move two lone pairs from N in to make a triple bond: H–C≡N, with one lone pair on N
+ #ce("NO^+"): 5 + 6 − 1 = 10 electrons (take one away for the + charge). With only two atoms, a triple bond plus one lone pair on each atom gives both an octet. Put it in brackets with the charge

The answers are drawn in @fig7-examples. Acetylene (HCCH) works the same way as HCN. It also has 10 electrons and a triple bond.

#fig("figures/lewis-examples.svg", [Lewis structures from the examples. OF#sub[2] only needs single bonds, while HCN, acetylene and NO#super[+] each need a triple bond to give every atom an octet], width: 95%) <fig7-examples>

=== Exceptions to the Octet Rule

The octet rule works most of the time, but there are three kinds of molecules that break it. All of them are shown in @fig7-exceptions.

#fig("figures/exceptions.svg", [The three kinds of exceptions to the octet rule: an odd number of electrons (NO), fewer than 8 on the central atom (BF#sub[3]), and more than 8 on a central atom from period 3 or below (PCl#sub[5], SF#sub[6], XeF#sub[2])], width: 95%) <fig7-exceptions>

==== Odd-electron Molecules

If a molecule has an *odd* number of valence electrons, there's no way to pair them all up, so at least one atom can't have an octet. Nitric oxide (NO) has 5 + 6 = 11 electrons. Molecules with an unpaired electron are called *free radicals*, and they're usually very reactive.

==== Electron-deficient Molecules

Some central atoms end up with *fewer* than 8 electrons. Boron and beryllium are the usual ones. In #ce("BF3"), boron makes three single bonds and only has 6 electrons. You might think we should make a B=F double bond, but F is so electronegative that it doesn't like sharing its lone pairs. Because boron is "short" on electrons, #ce("BF3") reacts easily with molecules that have a lone pair to give, like #ce("NH3").

==== Hypervalent Molecules

Elements in *period 3 and below* can have *more* than 8 electrons around them, because they're bigger and have room for more atoms around them. These are called *hypervalent* molecules. Period 2 atoms (C, N, O, F) can never do this!

- #ce("PCl5") - P makes 5 bonds, so it has 10 electrons
- #ce("SF6") - S makes 6 bonds, so it has 12 electrons
- #ce("XeF2") - Xe makes 2 bonds and keeps 3 lone pairs, so it has 10 electrons

For these molecules, follow the same steps. Once every outer atom has its octet, any electrons that are left go on the central atom, even if that puts it over 8.

*Ex.* Draw the Lewis structure of #ce("XeF2").

*Solution*

+ Count: 8 + 2(7) = 22 electrons
+ Skeleton F–Xe–F uses 4, so 18 are left
+ Each F gets 3 lone pairs (12 electrons), so 6 are left
+ The 6 leftover electrons go on Xe as 3 lone pairs:
  #align(center, ans[F–Xe–F, with 3 lone pairs on Xe (10 electrons around Xe)])

Two more to check yourself: #ce("BrCl3") has 28 electrons and Br ends up with 3 bonds and 2 lone pairs (10 electrons). #ce("ICl4^-") has 7 + 4(7) + 1 = 36 electrons and I ends up with 4 bonds and 2 lone pairs (12 electrons).

== Formal Charges and Resonance

=== Calculating Formal Charge

Sometimes you can draw more than one Lewis structure that follows all the rules. *Formal charge* (FC) is a bookkeeping tool that helps pick the best one. The idea is to pretend every bond is shared perfectly evenly, so each atom "owns" all of its lone pair electrons and *half* of its bonding electrons. Then compare that to how many valence electrons the atom normally has:

$ "FC" = "valence electrons" - "lone pair electrons" - 1/2 ("bonding electrons") $

A quick way I count it: FC = valence − (dots) − (lines), since each line is 2 bonding electrons and half of 2 is 1.

@fig7-fc-own shows two examples. In #ce("NH4^+"), nitrogen has no lone pairs and 4 bonds, so it owns 4 electrons. It normally has 5, so its formal charge is +1. In #ce("OH^-"), oxygen has 3 lone pairs (6 electrons) and 1 bond, so it owns 7. It normally has 6, so its formal charge is −1.

#fig("figures/fc-ownership.svg", [Counting formal charge. Each atom owns its lone pair electrons and half of each bond. N in NH#sub[4]#super[+] owns 4 electrons instead of 5 (FC = +1), and O in OH#super[−] owns 7 instead of 6 (FC = −1)], width: 92%) <fig7-fc-own>

Two things to remember:

- The formal charges always *add up to the overall charge*. For a neutral molecule they add to 0, and for #ce("NH4^+") they add to +1. This is a good way to check your work
- Formal charge is *not* the real charge on an atom. In #ce("NH4^+") the + charge is really spread over the whole ion, and the N is actually the most negative atom because it's the most electronegative. Formal charge is just a way to compare structures

*Ex.* Find the formal charge on each atom in #ce("ICl4^-").

*Solution*

+ Iodine has 7 valence electrons, 2 lone pairs (4 electrons) and 4 bonds: FC = 7 − 4 − 4 = −1
+ Each chlorine has 7 valence electrons, 3 lone pairs (6 electrons) and 1 bond: FC = 7 − 6 − 1 = 0
+ Check: −1 + 4(0) = −1, which matches the charge on the ion, so
  #align(center, ans[I = −1, each Cl = 0])

=== Using Formal Charge to Predict Molecular Structure

When there's more than one possible structure, these are the rules for picking the best one:

+ A structure where every formal charge is *zero* is best
+ If some have to be nonzero, the *smaller* the formal charges, the better
+ Formal charges on atoms next to each other should be zero or opposite signs, never the same sign
+ A *negative* formal charge should be on the *more electronegative* atom

For #ce("CO2"), the structure O=C=O has every FC = 0, so it beats something like O≡C–O, which has +1 and −1 on the two oxygens.

*Ex.* Nitrous oxide (#ce("N2O"), laughing gas) has 16 valence electrons. Which Lewis structure is best?

*Solution*

+ The three possible structures are drawn in @fig7-n2o with their formal charges. C puts the O in the middle, which gives it a +2. That's a big formal charge on the most electronegative atom, so C is the worst
+ A (N=N=O) and B (N≡N–O) both have one −1 and one +1, so rule 2 doesn't pick between them
+ Rule 4 does. In B the −1 is on O, which is more electronegative than N, so
  #align(center, ans[B, N≡N–O, is the best structure])

#fig("figures/n2o.svg", [Three possible Lewis structures for N#sub[2]O with the formal charge over each atom. Structure B puts the negative formal charge on the most electronegative atom (O), so it's the best one. C has a +2 on oxygen, so it's the worst], width: 95%) <fig7-n2o>

The real #ce("N2O") molecule is a mix of A and B, with B contributing more. A molecule that's a mix of more than one Lewis structure is what resonance is about.

=== Resonance

Some molecules can't be described by one Lewis structure. Look at the nitrite ion (#ce("NO2^-"), 18 electrons) in @fig7-nitrite. We can put the double bond on the left O or on the right O, and both are equally good. Which one is right?

Neither! Experiments show that both N–O bonds in nitrite are *exactly the same length*, somewhere between a single and a double bond. The real ion is an average of the two drawings. These are called *resonance structures*, and the real thing is the *resonance hybrid*:

- *Resonance structures* - two or more Lewis structures with the same arrangement of atoms that only differ in where the electrons are. We draw a double-headed arrow (↔) between them
- *Resonance hybrid* - the actual molecule, which is the average of all the resonance structures

#fig("figures/nitrite.svg", [The two resonance structures of the nitrite ion and the hybrid. The double bond can be on either side, so in the real ion each N–O bond is one and a half bonds and each O carries half of the negative charge], width: 95%) <fig7-nitrite>

The molecule does *not* flip back and forth between the structures! A good way to think about it: a mule is a cross between a horse and a donkey. It isn't a horse half the time and a donkey the other half, it's always a mule. The resonance hybrid is always the hybrid.

The carbonate ion (#ce("CO3^2-"), 24 electrons) has *three* resonance structures, one for each O that can have the double bond, as shown in @fig7-carbonate. In the hybrid, each C–O bond is 1#sym.space.thin⅓ bonds (4 shared pairs spread over 3 bonds), and each O has −⅔ of a charge (−2 spread over 3 oxygens).

#fig("figures/carbonate.svg", [The three resonance structures of carbonate and the hybrid. Every C–O bond in the real ion is identical, 1#sym.space.thin⅓ bonds each, and the −2 charge is shared equally by the three oxygens], width: 95%) <fig7-carbonate>

Spreading charge out over more atoms (*delocalizing* it) makes an ion more stable. This shows up again in Chapter 14: the acetate ion (#ce("CH3COO^-")) has two resonance structures that share the negative charge between both oxygens, and that's a big reason carboxylic acids give up their H#super[+] at all.

== Strengths of Ionic and Covalent Bonds

=== Bond Strength: Covalent Bonds

The strength of a covalent bond is measured by its *bond energy* (or *bond dissociation energy*), symbol $D$: the energy it takes to break one mole of that bond in the gas phase. Breaking a bond always takes energy, so $D$ is always positive. @tab7-bond-energies has the average values for common bonds.

#figure(
  table(
    columns: 6,
    align: (left, right, left, right, left, right),
    [*Bond*], [*D (kJ/mol)*], [*Bond*], [*D (kJ/mol)*], [*Bond*], [*D (kJ/mol)*],
    [H–H], [436], [C–C], [345], [N–N], [160],
    [H–C], [415], [C=C], [611], [N=N], [418],
    [H–N], [390], [C≡C], [837], [N≡N], [946],
    [H–O], [464], [C–N], [290], [O–O], [140],
    [H–F], [569], [C=N], [615], [O=O], [498],
    [H–Cl], [432], [C≡N], [891], [F–F], [160],
    [H–Br], [370], [C–O], [350], [Cl–Cl], [243],
    [H–I], [295], [C=O], [741], [Br–Br], [190],
    [C–Cl], [330], [C≡O], [1080], [I–I], [150],
  ),
  caption: [Average bond energies. The C=O value is for most organic molecules, and C≡O is carbon monoxide. These are averages over many molecules, so answers from them are estimates],
) <tab7-bond-energies>

Two patterns come out of this table, and both show up in @fig7-bond-order:

- *More bonds between the same two atoms = stronger and shorter.* C≡C (837 kJ/mol, 120 pm) is stronger and shorter than C=C (611, 134 pm), which beats C–C (345, 154 pm)
- *Bigger atoms = longer, weaker bonds.* Going down the halogens, H–F (569) > H–Cl (432) > H–Br (370) > H–I (295), because the bonds keep getting longer

#fig("figures/bond-order.svg", [Bond length and bond energy for single, double and triple bonds. Each extra shared pair pulls the atoms closer together and makes the bond harder to break], width: 92%) <fig7-bond-order>

We can use bond energies to *estimate* the enthalpy change of a gas-phase reaction. Picture the reaction in two steps. First break every bond in the reactants (costs energy, +). Then form every bond in the products (releases energy, −):

$ Delta H = sum D_"bonds broken" - sum D_"bonds formed" $

@fig7-bond-enthalpy shows this for hydrogen and chlorine making HCl. Breaking one H–H and one Cl–Cl costs 436 + 243 = 679 kJ. Forming two H–Cl bonds gives back 2(432) = 864 kJ. More energy comes out than goes in, so the reaction is exothermic: ΔH = 679 − 864 = −185 kJ.

#fig("figures/bond-enthalpy.svg", [Estimating ΔH for H#sub[2] + Cl#sub[2] → 2HCl from bond energies. Breaking the reactant bonds costs 679 kJ, forming the product bonds releases 864 kJ, so ΔH = −185 kJ], width: 88%) <fig7-bond-enthalpy>

*Ex.* Use bond energies to estimate ΔH for making methanol: #ce("CO(g) + 2H2(g) -> CH3OH(g)").

*Solution*

+ Bonds broken: one C≡O and two H–H. $1080 + 2(436) = 1952 "kJ"$
+ Bonds formed: methanol has three C–H, one C–O and one O–H. $3(415) + 350 + 464 = 2059 "kJ"$
+ $Delta H = 1952 - 2059$
  #align(center, ans[$Delta H approx -107 "kJ"$])

The value from enthalpies of formation (Chapter 5) is −90.5 kJ. They don't match exactly because bond energies are *averages* over lots of different molecules, so this method only gives an estimate. When you have ΔH°#sub[f] values, use those instead.

*Ex.* How much heat is released when 25.0 g of HCl forms from #ce("H2") and #ce("Cl2")? Use ΔH = −185 kJ for #ce("H2(g) + Cl2(g) -> 2HCl(g)").

*Solution*

+ Grams of HCl → moles of HCl → kJ, using the 2 mol HCl in the balanced equation:
  $ #xq("25.0", "g HCl") times (#xq("1", "mol HCl"))/(#xq("36.46", "g HCl")) times ("−185 kJ")/(#xq("2", "mol HCl")) = -63.4 "kJ" $
+ The negative sign means heat is given off, so
  #align(center, ans[63.4 kJ of heat is released])

=== Ionic Bond Strength and Lattice Energy

For ionic compounds the strength is measured by the *lattice energy* (ΔH#sub[lattice]): the energy needed to pull one mole of an ionic solid apart into its separate gas ions.

#rxn("NaCl(s) -> Na^+(g) + Cl^-(g)")

For NaCl, ΔH#sub[lattice] = 787 kJ/mol. That's huge, and it's why ionic solids have such high melting points.

Lattice energy comes from the attraction between the ions (Coulomb's law), so it depends on two things:

$ Delta H_"lattice" prop (Q_+ Q_-)/r_0 $

- *Charge* ($Q$) - bigger charges attract a lot more strongly. MgO (+2 and −2) has a lattice energy of 3791 kJ/mol, about 4 times NaF (+1 and −1)
- *Size* ($r_0$, the distance between the ion centers) - smaller ions get closer together, so they attract more. In the sodium halides, the lattice energy drops as the anion gets bigger: NaF > NaCl > NaBr > NaI

Both trends are plotted in @fig7-lattice-trend. Charge has the bigger effect, so check the charges first and only use size to break a tie.

#fig("figures/lattice-trend.svg", [Lattice energies (kJ/mol). On the left, bigger anions sit farther from Na#super[+], so the lattice gets weaker. On the right, doubling both charges makes MgO about four times stronger than NaF], width: 92%) <fig7-lattice-trend>

*Ex.* Which has the larger lattice energy, #ce("Al2O3") or #ce("Al2Se3")?

*Solution*

+ The charges are the same (#ce("Al^3+") with #ce("O^2-") vs. #ce("Al^3+") with #ce("Se^2-")), so compare sizes
+ O is above Se in group 16, so #ce("O^2-") is smaller. The ions in #ce("Al2O3") sit closer together:
  #align(center, ans[#ce("Al2O3") has the larger lattice energy])

Check yourself: ZnO vs. NaCl. ZnO has +2/−2 charges vs. +1/−1, so ZnO has the much larger lattice energy.

=== The Born-Haber Cycle

We can't measure lattice energy directly, but we can calculate it with Hess's law (Chapter 5). The trick is to go from the elements to the ionic solid in two different ways. The direct way is the enthalpy of formation, ΔH°#sub[f]. The long way goes through a bunch of steps we *can* measure. This path is called a *Born-Haber cycle*.

@fig7-born-haber shows the cycle for cesium fluoride. Starting from Cs(s) and ½#ce("F2(g)"):

+ *Sublimation* - turn solid Cs into Cs gas: +76.5 kJ
+ *Bond breaking* - break half a mole of F–F bonds to get F atoms: ½(158.8) = +79.4 kJ
+ *Ionization* - take an electron off Cs (first ionization energy): +375.7 kJ
+ *Electron affinity* - give that electron to F: −328.2 kJ
+ *Ions come together* into the solid: −ΔH#sub[lattice]

Both paths start and end at the same place, so they have to give the same total. The steps going up and down have to add up to ΔH°#sub[f] = −553.5 kJ.

#fig("figures/born-haber.svg", [The Born-Haber cycle for CsF. The four measured steps plus the lattice step add up to the same ΔH#super[°]#sub[f] as the direct path, which lets us solve for the lattice energy (756.9 kJ/mol)], width: 92%) <fig7-born-haber>

$ Delta H_f^degree = Delta H_"sub" + 1/2 D + "IE" + "EA" - Delta H_"lattice" $

Solving for the lattice energy:

$ Delta H_"lattice" = 76.5 + 79.4 + 375.7 + (-328.2) - (-553.5) = 756.9 "kJ/mol" $

*Ex.* Calculate the lattice energy of NaCl from the data in @tab7-born-haber.

#figure(
  table(
    columns: 3,
    align: (left, left, right),
    [*Step*], [*Process*], [*ΔH (kJ/mol)*],
    [sublimation of Na], [#ce("Na(s) -> Na(g)")], [+107],
    [½ Cl–Cl bond], [½#ce("Cl2(g) -> Cl(g)")], [+122],
    [ionization energy of Na], [#ce("Na(g) -> Na^+(g) + e^-")], [+496],
    [electron affinity of Cl], [#ce("Cl(g) + e^- -> Cl^-(g)")], [−349],
    [formation of NaCl], [#ce("Na(s)") + ½#ce("Cl2(g) -> NaCl(s)")], [−411],
  ),
  caption: [Born-Haber data for sodium chloride],
  placement: none,
) <tab7-born-haber>

*Solution*

+ Rearrange the cycle: $Delta H_"lattice" = Delta H_"sub" + 1/2 D + "IE" + "EA" - Delta H_f^degree$
+ Plug in: $107 + 122 + 496 + (-349) - (-411)$
  #align(center, ans[$Delta H_"lattice" = 787 "kJ/mol"$])

Look at the signs here. Making the ions costs 107 + 122 + 496 − 349 = +376 kJ, so on its own it's uphill. The lattice energy (787 kJ released when the ions come together) is what pays for all of it, which answers the question from the start of the chapter.

== Molecular Structure and Polarity

=== VSEPR Theory

Lewis structures show which atoms are connected, but not the 3D shape. To get the shape we use *valence shell electron-pair repulsion* theory (*VSEPR*). Electron pairs are all negative, so they repel each other and spread out around the central atom as *far apart as possible*.

The thing to count is *electron regions* (also called electron groups or electron domains) around the central atom:

- each *lone pair* counts as 1 region
- each *bond* counts as 1 region, and that includes double and triple bonds! A double bond is still just one region, because both pairs point the same way

The number of regions decides the basic shape, as shown in @fig7-vsepr-geoms. Two regions get as far apart as possible on opposite sides (180°), three spread into a flat triangle (120°), four make a tetrahedron (109.5°), five make a trigonal bipyramid (90° and 120°) and six make an octahedron (90°).

#fig("figures/vsepr-geoms.svg", [The five basic electron-pair geometries and their ideal bond angles. The number of electron regions around the central atom decides which one you get], width: 95%) <fig7-vsepr-geoms>

==== Electron-pair Geometry versus Molecular Structure

This is where a lot of people get confused, so there are two separate shapes to keep straight:

- *Electron-pair geometry* - the arrangement of *all* the electron regions, bonds *and* lone pairs
- *Molecular structure* (molecular geometry) - the arrangement of only the *atoms*. Lone pairs are there, but you can't "see" them in the shape

If there are no lone pairs on the central atom, the two are the same. If there are lone pairs, the molecular structure is named for where the atoms are. For example, water has 4 regions (2 bonds and 2 lone pairs), so its electron-pair geometry is tetrahedral. But only the two H's count for the shape, so the molecular structure is *bent*.

Lone pairs also take up more space than bonding pairs, because they're only held by one nucleus and spread out more. The repulsions go in this order:

$ "lone pair–lone pair" > "lone pair–bonding pair" > "bonding pair–bonding pair" $

So lone pairs squeeze the bonds closer together. In @fig7-angles, #ce("CH4"), #ce("NH3") and #ce("H2O") all have 4 regions, but the angle shrinks from 109.5° to 106.8° to 104.5° as we add lone pairs.

#fig("figures/angles.svg", [CH#sub[4], NH#sub[3] and H#sub[2]O all have four electron regions, but each lone pair pushes the bonds a little closer together, so the H–X–H angle gets smaller], width: 88%) <fig7-angles>

All the combinations are in @fig7-shapes. *MEMORIZE THEM!!!* Every row is one electron-pair geometry, and moving to the right replaces a bond with a lone pair.

#fig("figures/shapes.svg", [Molecular structures for every combination of electron regions and lone pairs. Each row has the same electron-pair geometry, and the name of the shape comes from where the atoms are, not the lone pairs], width: 100%) <fig7-shapes>

With 5 regions, there are two different kinds of positions. The *axial* ones point straight up and down, and the *equatorial* ones go around the middle. Lone pairs always go *equatorial* first. As you can see in @fig7-tbp-lone, an axial lone pair would be at 90° to three bonds, but an equatorial one is only at 90° to two, so it gets more space. That's why #ce("SF4") is a seesaw and #ce("ClF3") is T-shaped. With 6 regions and 2 lone pairs, the lone pairs go *opposite* each other (180° apart), which makes #ce("XeF4") square planar.

#fig("figures/tbp-lone.svg", [Where a lone pair goes with five electron regions. In the equatorial position it's at 90° to only two bonds instead of three, so it has more room. That gives the seesaw shape], width: 85%) <fig7-tbp-lone>

==== Predicting Electron Pair Geometry and Molecular Structure

These are the steps I use:

+ Draw the Lewis structure
+ Count the electron regions around the central atom (bonds + lone pairs, with multiple bonds counting as one)
+ Use the number of regions to get the *electron-pair geometry*
+ Use the number of lone pairs to get the *molecular structure* from @fig7-shapes

*Ex.* Predict the electron-pair geometry and molecular structure of #ce("H2O").

*Solution*

+ The Lewis structure has O in the middle with 2 bonds to H and 2 lone pairs
+ That's 2 + 2 = 4 regions, so the electron-pair geometry is tetrahedral
+ 2 of the 4 regions are lone pairs, so only 2 atoms are attached:
  #align(center, ans[tetrahedral electron-pair geometry, bent molecular structure (104.5°)])

*Ex.* Predict the electron-pair geometry and molecular structure of #ce("SF4").

*Solution*

+ Count: 6 + 4(7) = 34 electrons. Four S–F bonds use 8 and the four F's take 24, so 2 are left. They go on S as a lone pair (S is in period 3, so it can go over 8)
+ S has 4 bonds + 1 lone pair = 5 regions, so the electron-pair geometry is trigonal bipyramidal
+ The lone pair goes in an equatorial spot:
  #align(center, ans[trigonal bipyramidal electron-pair geometry, seesaw molecular structure])

*Ex.* Predict the electron-pair geometry and molecular structure of #ce("XeF4").

*Solution*

+ Count: 8 + 4(7) = 36 electrons. Four bonds use 8 and the F's take 24, so 4 are left as 2 lone pairs on Xe
+ 4 bonds + 2 lone pairs = 6 regions, so the electron-pair geometry is octahedral
+ The two lone pairs go opposite each other, leaving the four F's in a flat square:
  #align(center, ans[octahedral electron-pair geometry, square planar molecular structure])

*Ex.* Predict the molecular structure of the carbonate ion, #ce("CO3^2-").

*Solution*

+ From @fig7-carbonate, C has one double bond and two single bonds and no lone pairs
+ The double bond is only one region, so C has 3 regions and 0 lone pairs:
  #align(center, ans[trigonal planar, 120°])

A few more to check: #ce("CO2") has 2 regions and is linear. #ce("NH4^+") has 4 bonds and is tetrahedral. #ce("H3O^+") has 3 bonds and 1 lone pair, so it's trigonal pyramidal like #ce("NH3"). #ce("XeF2") has 2 bonds and 3 lone pairs (5 regions), and the three lone pairs take all the equatorial spots, so it's linear.

==== Molecular Structure for Multicenter Molecules

Bigger molecules don't have just one central atom, so we do VSEPR on *each* central atom separately. In acetic acid (@fig7-acetic), the #ce("CH3") carbon has 4 regions and is tetrahedral, the C=O carbon has 3 regions and is trigonal planar, and the O in the O–H has 4 regions with 2 lone pairs, so it's bent around that O.

#fig("figures/acetic.svg", [Acetic acid has three central atoms, and each one gets its own VSEPR shape. The circled atoms are the centers being described], width: 90%) <fig7-acetic>

=== Molecular Polarity and Dipole Moment

A polar bond has a *bond dipole*, a separation of charge between the δ+ and δ− ends. We draw it as an arrow pointing toward the δ− (more electronegative) end, with a little cross at the δ+ end. The size of the separation is the *dipole moment*, μ:

$ mu = Q r $

where $Q$ is the size of the partial charges and $r$ is the distance between them. Bigger EN differences mean bigger dipoles. HF has a much bigger dipole moment than CO, for example.

A *molecule* is polar if it has an overall (net) dipole. That depends on *two* things:

+ It has to have polar bonds
+ The bond dipoles must *not* cancel out. They're like vectors, so it depends on the shape

Look at #ce("CO2") in @fig7-dipoles. Both C=O bonds are polar, but they point in exactly opposite directions, so they cancel and #ce("CO2") is *nonpolar*. Water also has two polar bonds, but because it's bent, the two dipoles both point partly up toward the O. They add together instead of canceling, so water is *polar*.

#fig("figures/dipoles.svg", [Bond dipoles (orange) and net dipoles (blue). In the symmetric molecules CO#sub[2], BF#sub[3] and CCl#sub[4] the bond dipoles cancel. In H#sub[2]O, NH#sub[3] and CH#sub[3]Cl they don't, so those molecules are polar], width: 95%) <fig7-dipoles>

The shortcut I use:

- If the central atom has *no lone pairs* and all the outer atoms are the *same*, the molecule is *nonpolar*: #ce("CO2"), #ce("BF3"), #ce("CH4"), #ce("CCl4"), #ce("PF5"), #ce("SF6")
- If the central atom has *lone pairs* (#ce("H2O"), #ce("NH3"), #ce("H2S")), or the outer atoms are *different* (#ce("CH3Cl"), OCS), it's usually *polar*

Careful with the exceptions to the lone pair part! #ce("XeF2") (linear) and #ce("XeF4") (square planar) have lone pairs, but the lone pairs and the bonds are arranged symmetrically, so they're nonpolar.

==== Properties of Polar Molecules

Polar molecules act like tiny magnets with a + end and a − end. If you put them between two charged plates (an electric field), they turn so their δ− ends point toward the + plate and their δ+ ends point toward the − plate. Nonpolar molecules don't line up.

Polarity also controls how molecules interact with each other. Polar molecules attract each other, which affects melting points, boiling points and what dissolves in what. Polar substances dissolve in polar solvents ("like dissolves like"), which is why sugar dissolves in water but oil doesn't. We'll go into all of this in Chapter 10 (intermolecular forces) and Chapter 11 (solutions).

#heading(level: 2, numbering: none)[Chapter 7 Summary] <summary7>

The equations from this chapter:

- *Formal charge* - FC = valence electrons − lone pair electrons − ½(bonding electrons)
- *Bond energies* - $Delta H = sum D_"broken" - sum D_"formed"$ (only an estimate)
- *Lattice energy* - $Delta H_"lattice" prop (Q_+ Q_-)/r_0$, so bigger charges and smaller ions mean a stronger lattice
- *Born-Haber* - $Delta H_f^degree = Delta H_"sub" + 1/2 D + "IE" + "EA" - Delta H_"lattice"$
- *Dipole moment* - $mu = Q r$

The things to *MEMORIZE!!!*

- *Bond type* - ΔEN under 0.4 is nonpolar covalent, 0.4 to 1.8 is polar covalent, over 1.8 is ionic (just a guide)
- *Electronegativity* - goes up across a period and up a group, and F is the highest (4.0)
- *Ions* - main group atoms gain or lose electrons to look like the nearest noble gas. Transition metals lose their s electrons before d electrons
- *Lewis structures* - count electrons, least electronegative in the center, H never central, fill outer atoms, then the central atom, then make multiple bonds
- *Octet exceptions* - odd electrons (NO), too few (B and Be), too many (only period 3 and below)
- *Best structure* - formal charges as close to zero as possible, with any negative one on the most electronegative atom
- *Resonance* - the real molecule is the average of the structures, and it doesn't flip between them
- *Bonds* - triple > double > single for strength, and triple < double < single for length
- *VSEPR* - 2 regions linear, 3 trigonal planar, 4 tetrahedral, 5 trigonal bipyramidal, 6 octahedral. Every shape in @fig7-shapes, and lone pairs go equatorial
- *Polarity* - polar bonds plus a shape where they don't cancel
