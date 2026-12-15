#import "/template.typ": *

#show: chapter.with(20)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]

= Organic Chemistry

*Organic chemistry* is the chemistry of carbon compounds. It used to mean "chemicals that come from living things", but that idea died in 1828 when Friedrich Wöhler made urea (a compound from urine) out of ammonium cyanate in a flask. Now it just means compounds built around carbon, with a few exceptions like #ce("CO2"), carbonates and cyanides that we still count as inorganic.

There are millions of organic compounds, way more than every other element combined. That comes down to three things about carbon:

- It makes *four bonds*, so every carbon has room to connect to several other atoms
- It bonds really well to *other carbons*, so it can build long chains, branches and rings
- It can make *single, double and triple bonds*, to itself and to O and N

This chapter goes through the main families of organic compounds. Each family is defined by a *functional group*, the part of the molecule that decides how it reacts. Once you know the functional group, you know most of what the molecule does, no matter how big the rest of it is.

== Hydrocarbons

The simplest organic compounds are *hydrocarbons*, which have only carbon and hydrogen in them. They're the main stuff in natural gas, gasoline and crude oil. They're sorted by what kind of carbon-carbon bonds they have:

- *Alkanes* - only C–C single bonds. These are *saturated*, since every carbon has as many H's as it can hold
- *Alkenes* - at least one C=C double bond
- *Alkynes* - at least one C≡C triple bond
- *Aromatic hydrocarbons* - rings like benzene, where the bonding is spread around the whole ring

Alkenes, alkynes and aromatics are all *unsaturated*. They have fewer H's than an alkane with the same number of carbons, because some of the bonding is going into the extra C–C bonds.

=== Alkanes

In an alkane, every carbon is bonded to four other atoms with single bonds. From Chapters 7 and 8, four electron groups around an atom means a *tetrahedral* shape with bond angles of about *109.5°*, and the carbon is *sp#super[3] hybridized*. So a "straight chain" alkane isn't actually straight. It zigzags, because every carbon in it is tetrahedral.

The simplest alkane is methane, #ce("CH4"). Add a carbon and you get ethane, #ce("C2H6"), then propane, #ce("C3H8"), then butane, #ce("C4H10"). Every carbon you add brings 2 more H's with it (a #ce("CH2") unit), so the formula of any alkane without a ring is

$ #ce("C")_n #ce("H")_(2n+2) $

*Ex.* What's the formula of the alkane with 8 carbons?

*Solution*

$n = 8$, so $2n + 2 = 18$.

$ #ans[#ce("C8H18")] $

That's octane, one of the main compounds in gasoline.

==== Drawing Organic Molecules

Drawing every C and H gets messy fast, so organic chemists use three ways to draw the same molecule. As shown in @fig20-reps, all three are 2-methylbutane, #ce("C5H12"):

- *Expanded (Lewis) structure* - every atom and every bond drawn out
- *Condensed formula* - the atoms grouped carbon by carbon, like #ce("CH3CH(CH3)CH2CH3"). A group in parentheses is a branch hanging off the carbon right before it
- *Skeletal structure* - just the carbon skeleton as lines. Every end and every bend is a carbon, and the H's on carbon aren't drawn at all. Any atom that isn't C or H (O, N, Cl, ...) still gets written in

#fig("figures/reps.svg", [Three ways to draw 2-methylbutane. The expanded structure shows every bond, the condensed formula groups each carbon with its H's, and the skeletal structure shows only the carbon skeleton], width: 95%) <fig20-reps>

The skeletal structure looks weird at first, but it's the fastest way to draw big molecules, and it's what you'll see in most organic chemistry. The trick to reading one is that *every carbon makes 4 bonds*. So you count the lines coming out of each carbon, and whatever's missing from 4 is the number of H's on it.

*Ex.* Using the skeletal structure in @fig20-reps, find the number of H's on each carbon and the molecular formula.

*Solution*

+ There are 5 line ends and bends (the blue dots), so there are 5 carbons.
+ The three ends each have 1 line, so each one has $4 - 1 = 3$ H's (a #ce("CH3")). The carbon in the middle of the bottom row has 2 lines, so it gets 2 H's. The carbon where the branch comes off has 3 lines, so it gets 1 H.
+ Add up the H's: $3 + 3 + 3 + 2 + 1 = 12$.

$ #ans[#ce("C5H12")] $

That matches $#ce("C")_n #ce("H")_(2n+2)$ with $n = 5$, which is a good check.

==== Structural Isomers

Starting with butane, there's more than one way to connect the carbons. *Structural isomers* (also called constitutional isomers) have the same molecular formula but different connections between the atoms. This is the same idea as ethanol and dimethyl ether back in Chapter 2.

The catch is that bending a drawing doesn't make an isomer. Since the C–C single bonds can rotate, a chain can flop around into any shape and it's still the same molecule. As shown in @fig20-butane, the three drawings on the left are all n-butane, because each one is 4 carbons connected in a row. 2-methylpropane on the right is a real isomer, because one carbon is connected to *three* other carbons, which never happens in n-butane.

#fig("figures/butane.svg", [The three drawings on the left are all the same molecule, n-butane, because the carbons are connected in the same order. 2-methylpropane (isobutane) has the same formula, #ce("C4H10"), but a different connection, so it's an isomer with its own properties], width: 95%) <fig20-butane>

The number of isomers blows up as the chain gets longer, as shown in @tab20-alkanes. Butane has 2, decane has 75 and octadecane has over 60,000.

#figure(
  table(
    columns: 6,
    align: (left, center, center, center, center, center),
    [*Name*], [*Formula*], [*Melting point (°C)*], [*Boiling point (°C)*], [*Phase at 25 °C*], [*Isomers*],
    [methane], [#ce("CH4")], [−182.5], [−161.5], [gas], [1],
    [ethane], [#ce("C2H6")], [−183.3], [−88.6], [gas], [1],
    [propane], [#ce("C3H8")], [−187.7], [−42.1], [gas], [1],
    [butane], [#ce("C4H10")], [−138.3], [−0.5], [gas], [2],
    [pentane], [#ce("C5H12")], [−129.7], [36.1], [liquid], [3],
    [hexane], [#ce("C6H14")], [−95.3], [68.7], [liquid], [5],
    [heptane], [#ce("C7H16")], [−90.6], [98.4], [liquid], [9],
    [octane], [#ce("C8H18")], [−56.8], [125.7], [liquid], [18],
    [nonane], [#ce("C9H20")], [−53.6], [150.8], [liquid], [35],
    [decane], [#ce("C10H22")], [−29.7], [174.0], [liquid], [75],
    [tetradecane], [#ce("C14H30")], [5.9], [253.5], [solid], [1858],
    [octadecane], [#ce("C18H38")], [28.2], [316.1], [solid], [60,523],
  ),
  caption: [Properties of some alkanes. The melting and boiling points are for the straight-chain isomer (from Chemistry 2e, Table 20.1)],
) <tab20-alkanes>

The boiling points go up smoothly as the chain gets longer. Alkanes are nonpolar, so the only thing holding them together is *dispersion forces* (Chapter 10), and bigger molecules with more electrons have stronger dispersion forces. That's why the small ones are gases, the middle ones are liquids, and the big ones are waxy solids.

Isomers have different boiling points too. Branching makes a molecule more compact, so it has less surface touching its neighbors and weaker dispersion forces. That's why 2-methylpropane boils at −11.7 °C and n-butane boils at −0.5 °C (@fig20-butane).

==== Reactions of Alkanes

Alkanes don't react with much, since C–C and C–H bonds are strong and nonpolar. The two reactions they *do* have are combustion and substitution.

*Combustion* is the big one. Alkanes burn in oxygen to make #ce("CO2") and water, and they give off a lot of heat doing it, which is why we use them as fuels:

#rxn("CH4(g) + 2O2(g) -> CO2(g) + 2H2O(g)")

Crude oil is a mix of tons of different hydrocarbons. Refineries separate it by *fractional distillation*: heat it up, and the parts with different boiling points come off at different heights in a tall column. The small ones come off at the top as gas, then gasoline, kerosene, diesel, and the big ones like lubricating oil and asphalt stay at the bottom.

*Ex.* Gasoline is mostly octane, #ce("C8H18"). How many grams of #ce("CO2") come from burning 100.0 g of octane?

*Solution*

+ Write and balance the combustion reaction:
  #rxn("2C8H18(l) + 25O2(g) -> 16CO2(g) + 18H2O(g)")
+ Same stoichiometry setup as Chapter 4, grams to moles to moles to grams:
  $ #xq("100.0", "g C8H18") times (#xq("1", "mol C8H18"))/(#xq("114.23", "g C8H18")) times (#xq("16", "mol CO2"))/(#xq("2", "mol C8H18")) times (#q("44.01", "g CO2"))/(#xq("1", "mol CO2")) $

$ #ans[308.2 g #ce("CO2")] $

You get *three times* the mass of the fuel back as #ce("CO2"). That seems impossible until you remember that most of the mass of #ce("CO2") is oxygen from the air, not carbon from the fuel.

The other reaction is *substitution*. With heat or light, an H on an alkane can get swapped out for a halogen. As shown in the top half of @fig20-sub-add, ethane and chlorine make chloroethane and HCl:

#rxn("CH3CH3 + Cl2 -> CH3CH2Cl + HCl")

No C–C bonds break, and every carbon stays sp#super[3] with four single bonds. One atom just gets traded for another.

#fig("figures/sub-add.svg", [Top: in a substitution, one H on ethane gets traded for a Cl, and the carbons keep four single bonds. Bottom: in an addition, the π bond of ethene breaks and each carbon picks up a new atom, so the alkene turns into a saturated compound], width: 92%, placement: none) <fig20-sub-add>

=== The Basics of Organic Nomenclature: Naming Alkanes

There are too many organic compounds to memorize names for, so IUPAC (the International Union of Pure and Applied Chemistry) set up rules that build a name out of the structure. Once you know the rules, you can go from a name to a structure or from a structure to a name.

The first thing to know is the *parent names* for chains of 1 to 10 carbons. These are in @tab20-alkanes, and they show up in every family in this chapter, so they're worth memorizing: *meth-* (1), *eth-* (2), *prop-* (3), *but-* (4), *pent-* (5), *hex-* (6), *hept-* (7), *oct-* (8), *non-* (9), *dec-* (10).

Any atom or group that takes the place of an H on the chain is a *substituent*. When the substituent is a piece of an alkane (an alkane with one H taken off so it can bond to the chain), it's an *alkyl group*, and its name ends in *-yl*. A methyl group is #ce("CH3")–, an ethyl group is #ce("CH3CH2")–, and so on. @tab20-alkyl has the common ones.

Halogens are named as substituents too. The "-ide" ending changes to "-o": *fluoro*, *chloro*, *bromo* and *iodo*.

The rules for naming an alkane:

+ Find the *longest continuous carbon chain*. Its parent name (with *-ane*) is the end of the name. The longest chain doesn't have to be the one drawn in a straight line, so follow every path.
+ Number the chain from the end that gives the substituents the *lowest numbers*.
+ Name each substituent and put its carbon number in front with a dash, like 2-methyl.
+ If the same substituent shows up more than once, use *di-*, *tri-* or *tetra-* and list every number, separated by commas: 2,3-dimethyl.
+ List the substituents in *alphabetical order*. The di-, tri- and tetra- prefixes don't count when alphabetizing.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    [*Alkyl group*], [*Condensed formula*], [*Where it attaches*],
    [methyl], [#ce("CH3")–], [the only carbon],
    [ethyl], [#ce("CH3CH2")–], [an end carbon],
    [propyl (n-propyl)], [#ce("CH3CH2CH2")–], [an end carbon],
    [isopropyl], [#ce("(CH3)2CH")–], [the middle carbon],
    [butyl (n-butyl)], [#ce("CH3CH2CH2CH2")–], [an end carbon],
    [sec-butyl], [#ce("CH3CH2CH(CH3)")–], [the second carbon of the chain],
    [isobutyl], [#ce("(CH3)2CHCH2")–], [the end carbon next to the branch],
    [tert-butyl], [#ce("(CH3)3C")–], [the carbon bonded to three others],
  ),
  caption: [Common alkyl groups. Each one is an alkane with one H removed, and the attachment point is where the H was],
) <tab20-alkyl>

As shown in @fig20-naming, the longest chain in that molecule has 6 carbons, so it's a hexane. Numbering from the left puts the branches on carbons 2 and 4, and from the right they'd be on 3 and 5, so we number from the left. Ethyl comes before methyl alphabetically, so the name is 4-ethyl-2-methylhexane.

#fig("figures/naming.svg", [Naming 4-ethyl-2-methylhexane. The blue box is the longest chain, numbered from the end closest to a branch, and the orange groups are the substituents], width: 92%) <fig20-naming>

*Ex.* Name #ce("CH2ClCHBrCH2CH3").

*Solution*

+ The chain has 4 carbons, so the parent is *butane*.
+ The Cl is on one end carbon and the Br is on the carbon next to it. Numbering from the Cl end gives 1 and 2. Numbering from the other end gives 3 and 4. So number from the Cl end.
+ The substituents are 2-bromo and 1-chloro. Alphabetically, bromo comes before chloro.

$ #ans[2-bromo-1-chlorobutane] $

*Ex.* Name #ce("CH3CH2CH(CH2CH3)CH2CH2CH3").

*Solution*

+ The easy mistake is to grab the 6 carbons written in a row and call the branch an ethyl. Let's check if there's a longer path. Starting from the left #ce("CH3"), go #ce("CH3")–#ce("CH2")–#ce("CH") and then either into the ethyl branch (2 more carbons, 5 total) or along the main chain (3 more carbons, 6 total). The ethyl branch is the same length as the left end, so 6 is the longest.
+ The parent is *hexane*. The branch is on carbon 3 counting from the left and carbon 4 counting from the right, so we number from the left.

$ #ans[3-ethylhexane] $

Older "common" names are still used all the time. The *n-* in n-butane means "normal", a straight chain. *Iso-*, *sec-* and *tert-* describe branching patterns, as in @tab20-alkyl. So isobutane is the common name for 2-methylpropane.

=== Alkenes

*Alkenes* have at least one carbon-carbon double bond. The simplest one is ethene, #ce("C2H4"), which is also called ethylene. Each carbon in the double bond has three electron groups around it, so it's *sp#super[2] hybridized* and *trigonal planar*, with bond angles of about *120°*.

From Chapter 8, a double bond is one σ bond plus one π bond. The π bond is made from the unhybridized p orbitals on the two carbons overlapping side by side. Alkenes with one double bond and no ring have the formula $#ce("C")_n #ce("H")_(2n)$, two H's fewer than the alkane.

To name an alkene, change the *-ane* ending of the parent to *-ene*, and give the *lower* carbon number of the double bond. Number the chain from the end that gets you to the double bond first:

- #ce("CH2=CHCH2CH3") is *1-butene* (the double bond is between carbons 1 and 2)
- #ce("CH3CH=CHCH3") is *2-butene* (between carbons 2 and 3)

The double bond is the reactive part of an alkene. A π bond is weaker than a σ bond, so alkenes do *addition reactions*: the π bond breaks, and each carbon of the old double bond picks up a new atom. As shown in the bottom half of @fig20-sub-add, ethene and chlorine make 1,2-dichloroethane:

#rxn("CH2=CH2 + Cl2 -> CH2ClCH2Cl")

The carbons go from sp#super[2] to sp#super[3], and the alkene turns into a saturated compound. The same thing happens with other molecules that add across the double bond:

- *Hydrogenation* - #ce("H2") adds with a Ni, Pd or Pt catalyst and makes the alkane. This is how liquid vegetable oils get turned into solid margarine
- *Halogenation* - #ce("Cl2") or #ce("Br2") adds and puts a halogen on each carbon
- *Hydration* - water adds with an acid catalyst and makes an alcohol (this is how most industrial ethanol is made, coming up in 20.2)

So the difference between the two halves of @fig20-sub-add is that an alkane has to *trade* an H away to take on a new atom, but an alkene has room to *add* one, since it isn't saturated.

Alkenes can also add to each other. In *polymerization*, thousands of small molecules called *monomers* link up into one giant molecule called a *polymer*. With a catalyst, the π bond of each ethylene opens up and bonds to the next ethylene, making polyethylene, a long chain of #ce("CH2") units:

$ n thin #ce("CH2=CH2") #h(0.4em) arrow.r.long #h(0.4em) (#ce("-CH2-CH2-"))_n $

Ethylene is the most made organic chemical in the world, well over 100 million tons a year, mostly for polyethylene.

=== Recycling Plastics

Polyethylene, polypropylene, polystyrene and PVC are all made from alkene monomers that come from petroleum. They're cheap, strong and they don't react with much, which also means they barely break down in the environment.

The number in the triangle on a plastic item (1 to 7) is its *recycling code*, which tells recycling centers what polymer it is so they can sort it. For example, 1 is PET (soda bottles), 2 is high-density polyethylene (milk jugs), 3 is PVC, 4 is low-density polyethylene (grocery bags), 5 is polypropylene, 6 is polystyrene (foam cups) and 7 is everything else. Different polymers have to be separated, since a mix of them melts into something weak and useless.

=== Isomers of Alkenes

Butene, #ce("C4H8"), has more isomers than butane, and @fig20-butenes shows three of them. 1-butene and 2-butene are structural isomers, since the double bond is in a different place. But 2-butene itself comes in *two* versions.

#fig("figures/butenes.svg", [Three isomers of #ce("C4H8"). 1-butene is a structural isomer of the other two. Cis- and trans-2-butene are connected the same way, but the #ce("CH3") groups are on the same side or on opposite sides of the double bond, so they're geometric isomers with different boiling points], width: 95%) <fig20-butenes>

Single bonds can rotate, but double bonds *can't*. The π bond only works when the p orbitals on the two carbons are parallel, so twisting the bond would break the π bond. That locks the groups on each carbon in place, and it gives us *geometric isomers* (cis-trans isomers):

- *Cis* - the two matching groups are on the *same side* of the double bond
- *Trans* - the two matching groups are on *opposite sides*

Cis- and trans-2-butene have the exact same connections, so they aren't structural isomers. But you can't turn one into the other without breaking a bond, so they're different compounds with different properties. Geometric isomers only happen when *each* carbon of the double bond has two different groups on it. 1-butene doesn't have them, since carbon 1 has two H's.

*Ex.* cis-2-pentene, #ce("CH3CH=CHCH2CH3") with both end groups on the same side, reacts with #ce("Cl2"). Name the product.

*Solution*

+ This is an addition across the double bond, so a Cl goes on each carbon of the double bond, carbons 2 and 3:
  #rxn("CH3CH=CHCH2CH3 + Cl2 -> CH3CHClCHClCH2CH3")
+ The product is saturated now, so the parent is *pentane*, and the double bond (and its cis) is gone. There's a Cl on carbon 2 and carbon 3.

$ #ans[2,3-dichloropentane] $

=== Alkynes

*Alkynes* have at least one carbon-carbon triple bond. The triple bond is one σ bond and two π bonds. Each carbon in it has only two electron groups, so it's *sp hybridized* and *linear*, with *180°* bond angles. Alkynes with one triple bond have the formula $#ce("C")_n #ce("H")_(2n-2)$, and they're named with *-yne*.

The simplest alkyne is ethyne, #ce("HC≡CH"), usually called *acetylene*. It burns really hot in oxygen, which is why it's the fuel in welding torches.

Alkynes do the same addition reactions as alkenes, but they have *two* π bonds, so they can take on *twice* as much. Ethyne adds two #ce("Br2") to make 1,1,2,2-tetrabromoethane:

#rxn("HC≡CH + 2Br2 -> CHBr2CHBr2")

*Ex.* What's the hybridization and shape around each carbon in 2-butyne, #ce("CH3C≡CCH3")?

*Solution*

+ Carbons 1 and 4 (the #ce("CH3")'s) have four single bonds, so they're *sp#super[3]*, tetrahedral, 109.5°.
+ Carbons 2 and 3 are in the triple bond. Each has two electron groups (the triple bond counts as one group, plus the bond to #ce("CH3")), so they're *sp*, linear, 180°.

$ #ans[C1, C4: sp#super[3], 109.5°] #h(2em) #ans[C2, C3: sp, 180°] $

This means the four carbons in 2-butyne all sit on one straight line. A molecule can mix all three kinds too. In #ce("HC≡CCH=CHCH3"), carbons 1 and 2 are sp (180°), carbons 3 and 4 are sp#super[2] (120°) and carbon 5 is sp#super[3] (109.5°). Each carbon only cares about its own bonds.

=== Aromatic Hydrocarbons

*Benzene*, #ce("C6H6"), is a ring of six carbons with one H on each. If you draw a Lewis structure, you have to use alternating single and double bonds, and there are two ways to do that. As shown in @fig20-benzene, these are two *resonance structures* (Chapter 7). Neither one is the real molecule. The real benzene is an average of the two, with the 6 π electrons spread evenly around the whole ring, so it's usually drawn as a hexagon with a circle in it.

#fig("figures/benzene.svg", [Benzene's two resonance structures only differ in where the π electrons are drawn. The real molecule is the average, shown as a circle in the ring, and all six C–C bonds are the same length, in between a single and a double bond], width: 88%) <fig20-benzene>

The proof is the bond lengths. A C–C single bond is 154 pm and a C=C double bond is 134 pm, but all six bonds in benzene are 139 pm, right in between. Every carbon is sp#super[2] and the whole ring is flat, with 120° angles.

Compounds with a benzene ring are called *aromatic* (a lot of the first ones discovered smelled strong, and the name stuck). That spread-out π system makes benzene way more stable than a normal alkene. So even though benzene looks like it has three double bonds, it *doesn't* do addition reactions easily, because adding across one would wreck the ring of π electrons. Instead it does *substitution*, where an H on the ring gets swapped for something else and the ring stays intact.

Some important aromatic compounds are *toluene* (methylbenzene, a ring with one #ce("CH3")), the *xylenes* (dimethylbenzene, two #ce("CH3")'s) and *styrene* (a ring with a #ce("CH=CH2"), the monomer for polystyrene). Toluene and xylene are used as solvents and to make other chemicals.

When a ring has two substituents, where they are matters. As shown in @fig20-omp, two Br's on benzene can be next to each other, one carbon apart or straight across. These three isomers can be named with numbers (1,2-, 1,3-, 1,4-) or with the prefixes *ortho*, *meta* and *para* (o-, m-, p-).

#fig("figures/omp.svg", [The three isomers of dibromobenzene, #ce("C6H4Br2"). The ring stays the same, and only where the two Br's sit relative to each other changes], width: 85%) <fig20-omp>

*Ex.* In toluene, one H on the ring is replaced with Cl. How many isomers are possible, and what are they?

*Solution*

+ The #ce("CH3") is on carbon 1. The Cl can go on carbon 2 (next door), 3 (one carbon over) or 4 (across). Carbons 5 and 6 are the same as 3 and 2 by symmetry, since you could just flip the ring over.

$ #ans[3 isomers: o-, m- and p-chlorotoluene] $

That's 2-chlorotoluene (ortho), 3-chlorotoluene (meta) and 4-chlorotoluene (para), the same pattern as @fig20-omp.

== Alcohols and Ethers

Now we start adding oxygen. When an oxygen is connected to the carbons by single bonds only, you get an alcohol or an ether.

=== Alcohols

An *alcohol* is a hydrocarbon where an H has been replaced with an *–OH group*, called a *hydroxyl group*. The one everyone knows is ethanol, #ce("CH3CH2OH"), the alcohol in drinks.

Even though alcohols have an OH in them, they are *not* bases. NaOH and KOH are ionic, so they break apart into #ce("OH^-") ions in water. In an alcohol, the O–H is covalently bonded to a carbon, so no #ce("OH^-") comes off.

What the OH *does* do is hydrogen bond (Chapter 10). That gives alcohols way higher boiling points than hydrocarbons of the same size. Ethanol (46 g/mol) boils at 78 °C, while propane (44 g/mol) boils at −42 °C. Small alcohols also mix with water really well, since they can hydrogen bond with it.

Ethanol is made two ways. Yeast makes it by *fermenting* sugar, which is how beer and wine get made:

#rxn("C6H12O6(aq) -> 2C2H5OH(aq) + 2CO2(g)")

Industrial ethanol is made by adding water across the double bond of ethylene with an acid catalyst. That's the hydration reaction from 20.1:

#rxn("CH2=CH2 + H2O -> CH3CH2OH")

*Ex.* How many grams of ethanol can 100.0 g of glucose make by fermentation?

*Solution*

+ From the balanced equation above, 1 mol of glucose (180.16 g/mol) makes 2 mol of ethanol (46.07 g/mol):
  $ #xq("100.0", "g C6H12O6") times (#xq("1", "mol C6H12O6"))/(#xq("180.16", "g C6H12O6")) times (#xq("2", "mol C2H5OH"))/(#xq("1", "mol C6H12O6")) times (#q("46.07", "g C2H5OH"))/(#xq("1", "mol C2H5OH")) $

$ #ans[51.14 g #ce("C2H5OH")] $

So about half the mass of the sugar ends up as ethanol, and the rest leaves as #ce("CO2") (which is the fizz in beer and champagne).

Some alcohols have more than one OH. *Ethylene glycol* (1,2-ethanediol, #ce("HOCH2CH2OH")) is the main ingredient in antifreeze, and *glycerol* (glycerine, 1,2,3-propanetriol, #ce("HOCH2CH(OH)CH2OH")) is in soaps, lotions and medicines.

=== Naming Alcohols

To name an alcohol, take the parent alkane, drop the final *-e* and add *-ol*. Then put the number of the carbon with the OH in front. Number the chain from the end that gives the OH the lowest number:

- #ce("CH3OH") is methanol, #ce("CH3CH2OH") is ethanol
- #ce("CH3CH2CH2OH") is 1-propanol (the OH is on an end carbon)
- #ce("CH3CH(OH)CH3") is 2-propanol (the OH is on the middle carbon). This is isopropyl alcohol, rubbing alcohol

Newer IUPAC rules (from 2013) put the number right before the -ol, so 2-propanol becomes *propan-2-ol*. You'll see both styles, and both mean the same thing.

*Ex.* Name #ce("CH3CH(OH)CH2CH2CH3").

*Solution*

+ The chain has 5 carbons, so the parent is pentane, which becomes *pentanol*.
+ Numbering from the left puts the OH on carbon 2 (from the right it'd be carbon 4).

$ #ans[2-pentanol] $

*Ex.* Name #ce("CH3C(CH3)(OH)CH2CH2CH3").

*Solution*

+ Still a 5 carbon chain, so *pentanol*.
+ Carbon 2 has both a #ce("CH3") branch and the OH on it. The OH decides the numbering, and it's on carbon 2 from the left.

$ #ans[2-methyl-2-pentanol] $

=== Ethers

An *ether* has an oxygen in between two carbon groups, *R–O–R′*. The R and R′ can be the same or different. Two molecules of an alcohol can make an ether by losing a water between them. With sulfuric acid at 140 °C, ethanol makes diethyl ether:

#rxn("2CH3CH2OH -> CH3CH2OCH2CH3 + H2O")

Ethers are isomers of alcohols. Diethyl ether and 1-butanol are both #ce("C4H10O"), but the ether has no O–H, so it can't hydrogen bond to itself. That's why diethyl ether boils at 34.6 °C and 1-butanol boils at 117.7 °C.

Ethers get named two ways:

- *IUPAC* - the smaller group plus the O is named as an *alkoxy* substituent (methoxy, ethoxy, ...), and the bigger group is the parent alkane. #ce("CH3OCH2CH3") is methoxyethane
- *Common* - name both groups in alphabetical order and add "ether". #ce("CH3OCH2CH3") is ethyl methyl ether

Diethyl ether was one of the first anesthetics (1846). Now it's mostly a solvent, since it's extremely flammable. Methyl tert-butyl ether (MTBE) used to be added to gasoline as an "oxygenate" to help it burn more cleanly.

*Ex.* Name #ce("CH3CH2OCH2CH3") and #ce("CH3OCH(CH3)2") both ways.

*Solution*

+ #ce("CH3CH2OCH2CH3") has an ethyl on both sides of the O. One ethyl plus the O is ethoxy, and the other ethyl is the parent, ethane.
  $ #ans[ethoxyethane] #h(2em) #ans[diethyl ether] $
+ #ce("CH3OCH(CH3)2") has a methyl and an isopropyl on the O. The smaller one (methyl) becomes methoxy, and the bigger one is a propane with the O on its middle carbon, carbon 2.
  $ #ans[2-methoxypropane] #h(2em) #ans[isopropyl methyl ether] $

=== Carbohydrates and Diabetes

*Carbohydrates* are biomolecules made of C, H and O, usually with the formula $#ce("C")_m (#ce("H2O"))_n$ (that's where "carbo-hydrate" comes from, but it's not actually water attached to carbon). They're full of OH groups, and they're grouped by size:

- *Monosaccharides* - one sugar unit, like glucose and fructose
- *Disaccharides* - two units joined together, like lactose (glucose + galactose) and sucrose
- *Polysaccharides* - long chains, like starch and glycogen (energy storage) and cellulose (structure in plants)

The bond that links two sugar units is an *ether* linkage, a C–O–C between the rings.

Glucose is the sugar your cells burn for energy, and the hormone insulin lets it get into cells. In *diabetes*, the body doesn't make enough insulin or the cells don't respond to it, so glucose builds up in the blood. It affects hundreds of millions of people. It's managed with diet, exercise, checking blood sugar and sometimes insulin shots. The glucose test strips people use came from chemists Helen and Alfred Free, and they work with an enzyme reaction that changes color depending on how much glucose there is (the same test strip idea from Chapter 12).

== Aldehydes, Ketones, Carboxylic Acids, and Esters

The next four families all have a *carbonyl group*, a carbon double bonded to an oxygen, C=O. As shown in @fig20-carbonyl, the carbonyl carbon is *sp#super[2]* and *trigonal planar*, with 120° angles, and the C=O bond is a σ bond plus a π bond, just like in an alkene.

The big difference from an alkene is that the C=O bond is *polar*. Oxygen is way more electronegative, so it pulls the electrons toward itself, leaving the carbon partially positive (δ+) and the oxygen partially negative (δ−). A lot of carbonyl reactions start with a Lewis base (Chapter 15) attacking that δ+ carbon.

What's attached to the carbonyl carbon decides the family, as shown on the right of @fig20-carbonyl.

#fig("figures/carbonyl.svg", [The carbonyl group is polar and trigonal planar. The four families differ in what's bonded to the carbonyl carbon besides the R group: an H (aldehyde), another carbon group (ketone), an OH (carboxylic acid) or an OR′ (ester)], width: 95%) <fig20-carbonyl>

=== Aldehydes and Ketones

- *Aldehyde* - the carbonyl carbon has *at least one H* on it, so the C=O is at the end of a chain. Written as #ce("RCHO"). Named with *-al*
- *Ketone* - the carbonyl carbon has *two carbon groups* on it, so the C=O is in the middle of a chain. Written as #ce("RCOR′"). Named with *-one*

So #ce("CH3CHO") is ethanal (common name acetaldehyde), and #ce("CH3COCH2CH3") is butanone. The simplest aldehyde is methanal, #ce("HCHO"), better known as *formaldehyde*, and the simplest ketone is propanone, #ce("CH3COCH3"), better known as *acetone*.

Formaldehyde is a gas with a sharp smell. It's sold as *formalin*, about 37% formaldehyde in water. It kills cells by messing up their proteins, so it's used to preserve tissue samples and in embalming. It's also used to make plastics like Bakelite. Acetone is a really common solvent. It's in nail polish remover and paint thinner, and it's made by oxidizing 2-propanol or by fermentation.

==== Oxidation and Reduction in Organic Chemistry

Aldehydes and ketones are usually made by *oxidizing alcohols*. To see what "oxidizing" means for carbon, look at the oxidation numbers (Chapter 4). As shown in @fig20-oxladder, the oxidation number of carbon goes up by 2 every time one C–H bond gets traded for a C–O bond.

#fig("figures/oxladder.svg", [Going from methane to carbon dioxide, each step replaces a C–H bond with a C–O bond, and the oxidation number of carbon goes up by 2 each time], width: 95%) <fig20-oxladder>

*Ex.* Find the oxidation number of carbon in methanol, #ce("CH3OH"), and in formic acid, #ce("HCOOH").

*Solution*

+ In methanol, the 4 H's are +1 each and the O is −2. The molecule is neutral, so everything adds up to 0:
  $ "C" + 4(+1) + (-2) = 0 #h(2em) "C" = -2 $
+ In formic acid, the 2 H's are +1 each and the 2 O's are −2 each:
  $ "C" + 2(+1) + 2(-2) = 0 #h(2em) "C" = +2 $

$ #ans[methanol: −2] #h(2em) #ans[formic acid: +2] $

That matches @fig20-oxladder. Counting oxidation numbers like this gets annoying in big molecules, though, so organic chemists just use the bond rule:

- *Oxidation* - a C–H bond is replaced by a C–O bond (or another bond to something more electronegative)
- *Reduction* - a C–O bond is replaced by a C–H bond

So what you get from oxidizing an alcohol depends on how many H's the OH carbon has to give up, which depends on how many carbons are attached to it:

- *Primary (1°) alcohol* - the OH carbon is bonded to 1 other carbon (OH on the end of a chain). It oxidizes to an *aldehyde*, and then further to a *carboxylic acid*: #ce("CH3CH2CH2OH") → #ce("CH3CH2CHO") → #ce("CH3CH2COOH")
- *Secondary (2°) alcohol* - the OH carbon is bonded to 2 carbons (OH in the middle). It oxidizes to a *ketone*: #ce("CH3CH(OH)CH3") → #ce("CH3COCH3")
- *Tertiary (3°) alcohol* - the OH carbon is bonded to 3 carbons. It has *no H* left on that carbon to trade away, so it *doesn't oxidize*

=== Carboxylic Acids and Esters

Carboxylic acids are types of acids that contain a carbon double bonded to an oxygen and a single bonded hydroxyl, *–COOH*, called a *carboxyl group*. The R in #ce("RCOOH") can be any carbon group, or just an H for the simplest one. Since that H is only bonded to the O, we can't write the formula as #ce("H2CO2") like an inorganic acid, even when R is an H. It's written #ce("HCOOH") (or #ce("HCO2H")) so you can see which H is the acidic one.

They're named by taking the parent alkane and changing *-e* to *-oic acid*, counting the carboxyl carbon as part of the chain. So #ce("CH3COOH") is ethanoic acid, which everyone calls *acetic acid*. Formic acid (methanoic acid, #ce("HCOOH")) is the simplest one. Its name comes from the Latin word for ant, since it was first made by distilling red ants, and it's part of why ant stings hurt. Acetic acid is what gives vinegar its smell (vinegar is 3-6% acetic acid).

Carboxylic acids are *weak acids* (Chapter 14). Only about 1% of the molecules ionize in a normal solution:

#rxn("CH3COOH(aq) + H2O(l) <=> H3O^+(aq) + CH3COO^-(aq)")

*Ex.* What percent of the acetic acid molecules are ionized in 0.10 M acetic acid? $K_a = 1.8 times 10^(-5)$.

*Solution*

+ Same weak acid setup as Chapter 14. With $x = #ce("[H3O^+]") = #ce("[CH3COO^-]")$:
  $ K_a = x^2 / (0.10 - x) approx x^2 / 0.10 = 1.8 times 10^(-5) $
+ $ x = sqrt((1.8 times 10^(-5))(0.10)) = 1.3 times 10^(-3) med "M" $
+ $ "percent ionization" = (1.3 times 10^(-3)) / 0.10 times 100% $

$ #ans[1.3%] $

That's under 5%, so the small x approximation was fine.

Even though they're weak, carboxylic acids are *way* more acidic than alcohols. Ethanol barely gives up its H at all ($K_a$ around $10^(-16)$). The reason is the conjugate base. When a carboxylic acid loses its H, the carboxylate ion that's left is *stabilized by resonance*. As shown in @fig20-carboxylate, the negative charge can sit on either oxygen, so it's spread out over both of them. A conjugate base that's more stable makes the acid stronger (Chapter 14). An alkoxide ion like #ce("CH3CH2O^-") has its charge stuck on one oxygen, so it's much less stable, and alcohols are much weaker acids.

#fig("figures/carboxylate.svg", [The two resonance structures of the acetate ion. The negative charge is shared by both oxygens, which stabilizes the conjugate base and makes carboxylic acids more acidic than alcohols], width: 80%) <fig20-carboxylate>

Carboxylic acids react with bases to make salts and water, just like any other acid. Propanoic acid and NaOH make sodium propanoate:

#rxn("CH3CH2COOH + NaOH -> CH3CH2COONa + H2O")

==== Esters

An *ester* is what you get when a carboxylic acid reacts with an alcohol. As shown in @fig20-ester, the acid loses its OH and the alcohol loses the H from its OH, and those come off together as water. The two leftover pieces join through an oxygen, giving the ester group, *–COO–*:

#rxn("CH3COOH + CH3CH2OH <=> CH3COOCH2CH3 + H2O")

#fig("figures/ester.svg", [Acetic acid and ethanol make ethyl acetate and water. The OH from the acid and the H from the alcohol leave as water, and the alcohol's oxygen ends up as the single-bonded oxygen in the ester], width: 95%) <fig20-ester>

This reaction needs an acid catalyst and it's an equilibrium, so it doesn't go all the way. Esters are named like salts. The alcohol's group comes first as an alkyl name, and the acid's *-ic acid* turns into *-ate*. So the product above is *ethyl ethanoate*, or ethyl acetate (it's the solvent in a lot of nail polish removers). #ce("CH3COOCH3") is methyl ethanoate, or methyl acetate.

Esters don't have an O–H, so they can't hydrogen bond to each other. That gives them lower boiling points than the acids and alcohols they're made from (ethyl acetate boils at 77 °C and acetic acid at 118 °C). It also makes them volatile enough to smell, and a lot of them smell really good. Esters are behind the smells of a lot of fruits and flowers, as shown in @tab20-esters. A strawberry has over 350 different volatile compounds in it, and a lot of them are esters.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    [*Ester*], [*Condensed formula*], [*Smells like*],
    [isobutyl formate], [#ce("HCOOCH2CH(CH3)2")], [raspberry],
    [butyl acetate], [#ce("CH3COOCH2CH2CH2CH3")], [apple],
    [isopentyl acetate], [#ce("CH3COOCH2CH2CH(CH3)2")], [banana],
    [ethyl butyrate], [#ce("CH3CH2CH2COOCH2CH3")], [pineapple],
    [octyl acetate], [#ce("CH3COO(CH2)7CH3")], [orange],
  ),
  caption: [Some esters and the smells they give fruits],
) <tab20-esters>

*Fats and oils* are esters too. They're made from *glycerol* (which has three OH's) and three long-chain carboxylic acids called *fatty acids*, so each fat molecule has three ester groups. Fatty acids like palmitic acid, #ce("CH3(CH2)14COOH"), and stearic acid, #ce("CH3(CH2)16COOH"), are *saturated*, with only single bonds. Oleic acid, #ce("CH3(CH2)7CH=CH(CH2)7COOH"), is *unsaturated*, with one C=C double bond. The double bonds put kinks in the chains so they can't pack as tightly, which is why fats with a lot of unsaturated chains (olive oil) are liquids and fats with saturated chains (butter, lard) are solids.

== Amines and Amides

The last two families have nitrogen in them.

==== Amines

An *amine* is basically ammonia with one or more of its H's replaced by carbon groups. The nitrogen has three bonds (to C or H) and *one lone pair*. Just like with alcohols, amines are sorted by how many carbons are on the N, as shown in @fig20-amines:

- *Primary (1°)* - one carbon group on the N, #ce("RNH2")
- *Secondary (2°)* - two carbon groups, #ce("R2NH")
- *Tertiary (3°)* - three carbon groups, #ce("R3N")

Amines are named by listing the carbon groups on the N and adding *-amine*: methylamine (#ce("CH3NH2")), dimethylamine (#ce("(CH3)2NH")) and trimethylamine (#ce("(CH3)3N")). Small amines smell awful, like rotting fish, and trimethylamine is a big part of that smell.

#fig("figures/amines.svg", [Ammonia and the three methylamines. Each one replaces another H on #ce("NH3") with a #ce("CH3") (orange), and every one still has a lone pair on the nitrogen], width: 95%) <fig20-amines>

The nitrogen can also be part of a ring. In *pyridine*, #ce("C5H5N"), a nitrogen takes the place of one CH in a benzene ring, and it's still aromatic. A ring with two or more different elements in it is called *heterocyclic*.

==== Amines Are Weak Bases

The lone pair on the nitrogen makes amines *weak bases*, the same way ammonia is (Chapter 14). Nitrogenous bases can gain an #ce("H^+") just like carboxylate. The N uses its lone pair to grab an #ce("H^+") from water, making an ammonium ion and #ce("OH^-"):

#rxn("CH3NH2(aq) + H2O(l) <=> CH3NH3^+(aq) + OH^-(aq)")

Methylamine turns into the methylammonium ion the same way #ce("NH3") turns into #ce("NH4^+").

*Ex.* What's the pH of 0.10 M methylamine? $K_b = 4.4 times 10^(-4)$.

*Solution*

+ With $x = #ce("[OH^-]") = #ce("[CH3NH3^+]")$, and assuming x is small compared to 0.10:
  $ K_b = x^2 / (0.10 - x) approx x^2 / 0.10 = 4.4 times 10^(-4) #h(2em) x = 6.6 times 10^(-3) med "M" $
+ Check the approximation: $(6.6 times 10^(-3)) \/ 0.10 = 6.6%$, which is over 5%. So solve the quadratic instead:
  $ x^2 + (4.4 times 10^(-4)) x - 4.4 times 10^(-5) = 0 #h(2em) x = 6.4 times 10^(-3) med "M" $
+ Then pOH and pH:
  $ "pOH" = -log(6.4 times 10^(-3)) = 2.19 #h(2em) "pH" = 14.00 - 2.19 = 11.81 $

$ #ans[pH = 11.81] $

The approximation would have given 11.82, so it barely matters here, but it's good to check.

Amines show up everywhere in biology and medicine: in amino acids, in DNA, in hormones and neurotransmitters like adrenaline, in vitamins and in drugs like penicillin and codeine.

==== Amides

An *amide* is like an ester, but with a nitrogen where the ester's single-bonded oxygen is: *#ce("RCONH2")* (or #ce("RCONHR′"), #ce("RCONR′2")). The simplest example is acetamide, #ce("CH3CONH2"). The same way an acid and an alcohol make an ester, a carboxylic acid and an amine join to make an amide and water. The new C–N bond is called an *amide bond*.

Even though amides have a nitrogen, they *aren't* basic like amines. The lone pair on the N is next to the C=O, so it gets pulled into resonance with the carbonyl and isn't free to grab an #ce("H^+").

=== DNA in Forensics and Paternity

DNA is a polymer made of four *nucleotides*. Each nucleotide has a *nitrogenous base* (an aromatic, heterocyclic amine), a five-carbon sugar called *deoxyribose*, and a *phosphate group*. The phosphate of one nucleotide bonds to the sugar of the next, which builds a sugar-phosphate backbone with the bases sticking out of it.

Two of these strands wind around each other in a *double helix*, with the backbones on the outside and the bases on the inside. The strands are held together by *hydrogen bonds* between pairs of bases, the same N–H···O and N–H···N hydrogen bonds from Chapter 10.

The order of the bases is different for every person, and people who are related have more similar sequences. That's the idea behind *DNA fingerprinting*. Comparing DNA can show whether a sample at a crime scene (blood, skin cells) came from a certain person, or whether two people are parent and child.

=== Addictive Alkaloids

*Alkaloids* are amines made by plants, usually with the N in a ring. "Alkaloid" means "like an alkali", since the amine makes them basic. Plants make them as chemical defenses against things that eat them, and a lot of them have strong effects on the human body: nicotine, caffeine, morphine and codeine are all alkaloids.

Since they're bases, they can be pulled out of a plant with acid. The acid protonates the amine, turning it into an ammonium salt that dissolves in water, and adding a base turns it back into the free amine:

#rxn("R3N + H3O^+ + Cl^- -> [R3NH^+]Cl^- + H2O")

Small changes to the functional groups make a big difference in what they do. Morphine (from the opium poppy) has two OH groups. Turn one of them into a methyl ether, and you get codeine, which is less potent. Turn both into acetic acid esters, and you get heroin, which gets into the brain much faster.

=== Proteins and Enzymes

*Amino acids* have an amine group (#ce("-NH2")) and a carboxylic acid group (#ce("-COOH")) on the same carbon, plus a *side chain* that's different for each one. Living things build their proteins out of 20 different amino acids.

The carboxylic acid of one amino acid can react with the amine of another. As shown in @fig20-peptide, they lose a water and make an *amide bond*, which in proteins is called a *peptide bond*. Since a water comes off, it's a *condensation reaction*, the same kind of reaction that makes esters. Two amino acids make a *dipeptide*, and a long chain of them is a *polypeptide*. A protein is one or more polypeptide chains folded into a specific shape.

#fig("figures/peptide.svg", [Glycine and alanine join into the dipeptide Gly-Ala. The OH from glycine's acid and an H from alanine's amine leave as water, and the new C–N bond is an amide bond, called a peptide bond in proteins], width: 95%) <fig20-peptide>

Most *enzymes* are proteins. They're the catalysts in living things (Chapter 12), so they speed up reactions without getting used up, sometimes by millions of times, and each one only works on its own specific molecules. When an enzyme's shape is wrong, it can stop working. In *phenylketonuria (PKU)*, the enzyme that breaks down the amino acid phenylalanine doesn't work, so phenylalanine builds up and can cause brain damage if it's not caught early. Babies are tested for it at birth, and people with PKU avoid foods with a lot of phenylalanine.

=== Kevlar

*Kevlar* is a *polyamide*, a polymer held together by amide bonds, like a protein. It's made from two monomers with benzene rings, and it was invented by Stephanie Kwolek at DuPont while she was looking for a lightweight material to replace the steel in tires.

Kevlar is about *five times* stronger than steel for the same weight. The long chains line up next to each other, and the C=O of one chain hydrogen bonds to the N–H of the chain next to it, which ties the chains together into sheets. The flat benzene rings also stack on top of each other. All that makes it really hard to pull apart, which is why it's used in bulletproof vests, helmets, firefighter gear, bike tires, canoes and ropes.

#heading(level: 2, numbering: none)[Chapter 20 Summary] <summary20>

@tab20-groups puts every functional group from this chapter in one place.

#figure(
  table(
    columns: 4,
    align: (left, left, left, left),
    [*Family*], [*Functional group*], [*Example*], [*Name ending*],
    [alkane], [C–C single bonds only], [#ce("CH3CH3"), ethane], [-ane],
    [alkene], [C=C], [#ce("CH2=CH2"), ethene], [-ene],
    [alkyne], [C≡C], [#ce("HC≡CH"), ethyne], [-yne],
    [alcohol], [#ce("R-OH")], [#ce("CH3CH2OH"), ethanol], [-ol],
    [ether], [#ce("R-O-R′")], [#ce("(C2H5)2O"), diethyl ether], [alkoxy- or ether],
    [aldehyde], [#ce("R-CHO")], [#ce("CH3CHO"), ethanal], [-al],
    [ketone], [#ce("R-CO-R′")], [#ce("CH3COCH3"), propanone], [-one],
    [carboxylic acid], [#ce("R-COOH")], [#ce("CH3COOH"), ethanoic acid], [-oic acid],
    [ester], [#ce("R-COO-R′")], [#ce("CH3COOCH2CH3"), ethyl ethanoate], [-yl -oate],
    [amine], [#ce("R-NH2"), #ce("R2NH"), #ce("R3N")], [#ce("CH3CH2NH2"), ethylamine], [-amine],
    [amide], [#ce("R-CONH2")], [#ce("CH3CONH2"), acetamide], [-amide],
  ),
  placement: none,
  caption: [The functional groups in this chapter. R and R′ stand for carbon groups (or H for the simplest members)],
) <tab20-groups>

The formulas and patterns from this chapter:

- *Alkanes* - $#ce("C")_n #ce("H")_(2n+2)$, sp#super[3], 109.5°. *Alkenes* - $#ce("C")_n #ce("H")_(2n)$, sp#super[2], 120°. *Alkynes* - $#ce("C")_n #ce("H")_(2n-2)$, sp, 180°
- *Skeletal structures* - every end and bend is a C, and each C has $4 - ("number of lines")$ H's
- *Naming* - longest chain, lowest numbers, substituents in ABC order (ignoring di-, tri-)
- *Alkanes* do substitution and combustion. *Alkenes and alkynes* do addition. *Benzene* does substitution, to keep its ring of π electrons
- *Oxidation of carbon* - a C–H bond becomes a C–O bond. 1° alcohol → aldehyde → carboxylic acid, 2° alcohol → ketone, 3° alcohol doesn't oxidize
- *Esters* - acid + alcohol ⇌ ester + water. *Amides* - acid + amine → amide + water

The things to *MEMORIZE!!!*

- *Parent names* - meth, eth, prop, but, pent, hex, hept, oct, non, dec (1 to 10 carbons)
- *Isomers* - structural isomers are connected differently. Bending a drawing doesn't make an isomer
- *Cis-trans isomers* - only around a double bond (it can't rotate), and only when each carbon of it has two different groups
- *Ortho, meta, para* - 1,2 (next door), 1,3 (one apart), 1,4 (across) on a benzene ring
- *Alcohols aren't bases* - the OH is covalently bonded, so no #ce("OH^-") comes off. But they hydrogen bond, so they boil much higher than hydrocarbons or ethers of the same size
- *Carboxylic acids are weak acids* - more acidic than alcohols because the carboxylate ion is stabilized by resonance
- *Amines are weak bases* - the lone pair on N grabs an #ce("H^+"), just like #ce("NH3"). Amides aren't basic
- *Peptide bond* - the amide bond that links amino acids in a protein
