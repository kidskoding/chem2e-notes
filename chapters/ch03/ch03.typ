#import "/template.typ": *

#show: chapter.with(3)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let avo = $6.022 times 10^23$

= Composition of Substances and Solutions

This chapter is about counting atoms when they're way too small to count. The trick is the *mole*, which lets us go back and forth between grams (what we can weigh on a balance) and the number of atoms or molecules (what actually matters in a reaction). Once we can do that, we can figure out what a compound is made of from its percent composition, and how much stuff is dissolved in a solution. Pretty much every calculation in Chapter 4 depends on this chapter, so it's worth getting really comfortable with it!

== Formula Mass and the Mole Concept

- *Atomic mass unit (amu)* - the unit for the mass of one atom. It's defined as 1/12 the mass of one carbon-12 atom, so 1 amu is about the mass of one proton or neutron
- *Average atomic mass* - the number under each element on the periodic table. It's an average over all the isotopes of that element, weighted by how common each one is
- *Formula mass* - the sum of the average atomic masses of all the atoms in a formula
- *Molecular mass* - the formula mass of a covalent compound (one that's made of molecules)

These are the atomic masses we will use in this chapter. They're rounded the way the Chemistry 2e examples round them, and they're all in @tab3-masses.

#figure(
  table(
    columns: 6,
    align: (left, center, right, left, center, right),
    [*Element*], [*Symbol*], [*Mass (amu)*], [*Element*], [*Symbol*], [*Mass (amu)*],
    [hydrogen], [H], [1.008], [phosphorus], [P], [30.97],
    [carbon], [C], [12.01], [chlorine], [Cl], [35.45],
    [nitrogen], [N], [14.01], [potassium], [K], [39.10],
    [oxygen], [O], [16.00], [calcium], [Ca], [40.08],
    [sodium], [Na], [22.99], [iron], [Fe], [55.85],
    [copper], [Cu], [63.55], [gold], [Au], [196.97],
  ),
  caption: [Average atomic masses used in this chapter. The same numbers in g/mol are the molar masses],
) <tab3-masses>

=== Formula Mass of a Covalent Compound

To find a formula mass, count how many of each atom are in the formula, multiply each count by that element's atomic mass, and add everything up. The subscripts tell you how many of each atom there are, so this is just multiplication and addition.

To understand this better, let's use a concrete example: chloroform, #ce("CHCl3"). One molecule has 1 carbon, 1 hydrogen and 3 chlorines. In @fig3-formula-mass, I drew the molecule and added up the atoms one element at a time. The 3 chlorines are most of the mass (106.35 out of 119.37 amu), because chlorine is a lot heavier than carbon and hydrogen.

#fig("figures/formula-mass.svg", [Formula mass of chloroform. Multiply the number of each atom by its average atomic mass, then add the rows], width: 92%) <fig3-formula-mass>

*Ex.* What's the molecular mass of aspirin, #ce("C9H8O4")?

*Solution*

+ Count the atoms: 9 C, 8 H and 4 O
+ Multiply and add:
  $ 9(12.01) + 8(1.008) + 4(16.00) = 108.09 + 8.064 + 64.00 = #ans[180.15 amu] $

Watch out for parentheses! A subscript outside a parenthesis multiplies *everything* inside it. #ce("Ca(OH)2") has 2 O and 2 H, not 1 O and 2 H.

=== Ionic Compounds and Formula Units

Ionic compounds aren't made of molecules. As shown in @fig3-formula-unit, a water molecule is a real particle you could (in theory) pick out by itself, but a crystal of NaCl is just a huge grid of #ce("Na^+") and #ce("Cl^-") ions packed together. There's no "one NaCl molecule" in there.

- *Formula unit* - the smallest whole-number ratio of ions in an ionic compound. For NaCl it's 1 #ce("Na^+") and 1 #ce("Cl^-")

#fig("figures/formula-unit.svg", [A water molecule next to a sodium chloride crystal. Water comes as separate molecules, while NaCl is a repeating grid of ions, so its formula only gives the 1 : 1 ratio (one formula unit)], width: 95%) <fig3-formula-unit>

We still find the formula mass the exact same way. The only difference is the word we use, which is summarized in @tab3-mass-words. The ions' masses are basically the same as the neutral atoms' masses, because an electron is so light (about 1/1836 of a proton) that gaining or losing a couple of them doesn't change anything we can measure.

#figure(
  table(
    columns: (auto, 1fr, auto),
    align: (left, left, center),
    [*Term*], [*What it's for*], [*Unit*],
    [molecular mass], [one molecule of a covalent compound (#ce("H2O"), #ce("C9H8O4"))], [amu],
    [formula mass], [one formula unit of an ionic compound (NaCl, #ce("Ca3(PO4)2")). Also used as the general word for both], [amu],
    [molar mass], [one *mole* of anything (element, molecule or formula unit)], [g/mol],
  ),
  caption: [The three "mass" words in this chapter. Molecular and formula mass are the mass of one particle, and molar mass is the mass of a mole of them],
) <tab3-mass-words>

*Ex.* What's the formula mass of calcium phosphate, #ce("Ca3(PO4)2")?

*Solution*

+ Count the atoms. The 2 outside the parenthesis multiplies the whole phosphate, so there are 3 Ca, 2 P and 2 × 4 = 8 O
+ Multiply and add:
  $ 3(40.08) + 2(30.97) + 8(16.00) = 120.24 + 61.94 + 128.00 = #ans[310.18 amu] $

=== The Mole and Avogadro's Number

One atom is way too small to weigh, so chemists count atoms in really big groups. The group they use is called the mole.

- *Mole (mol)* - the amount of substance that contains exactly 6.02214076 × 10#super[23] particles (atoms, molecules, formula units or ions). We usually round to #avo
- *Avogadro's number* ($N_A$) - the number of particles in one mole, #avo per mole

A mole is just a counting word, like a dozen. A dozen is always 12, whether it's 12 eggs or 12 cars, and a mole is always #avo, whether it's atoms of carbon or molecules of water. @fig3-counting puts the mole next to some counting words you already know.

#fig("figures/counting-units.svg", [Counting words. A mole works the same way as a pair, a dozen or a ream. It's just a much bigger number], width: 90%) <fig3-counting>

The number is ridiculously big. If you counted one particle every second, it would take you #avo seconds to count a mole, which is about 1.9 × 10#super[16] years. That's over a million times longer than the universe has existed! @fig3-avogadro puts it on a scale with some other big numbers. Each tick on that axis is 100,000 times the one before it, and the mole is still way out past everything else.

#fig("figures/avogadro-scale.svg", [How big Avogadro's number is. Each mark on the axis is 100,000 times the one before it, and one mole is still a million times more than the number of seconds since the Big Bang], width: 92%) <fig3-avogadro>

So why such a weird number? It was picked so that the numbers work out nicely with the periodic table, which is the next part.

=== Molar Mass

- *Molar mass* ($cal(M)$) - the mass of one mole of a substance, in grams per mole (g/mol)

Here's the really nice part. The molar mass in g/mol is the *same number* as the formula mass in amu. One water molecule weighs 18.02 amu, and one mole of water weighs 18.02 g. As shown in @fig3-amu-bridge, the number doesn't change, only the unit does. Avogadro's number is #avo because that's how many amu fit in one gram.

#fig("figures/amu-bridge.svg", [The same number in two units. One water molecule is 18.02 amu, and a mole of water molecules is 18.02 g, which is about a tablespoon of water], width: 92%) <fig3-amu-bridge>

So to get a molar mass, just do the formula mass calculation and write g/mol instead of amu. The aspirin from before is 180.15 g/mol, and calcium phosphate is 310.18 g/mol.

Even though every mole has the same *number* of particles, different substances have very different molar masses. In @fig3-mole-samples, every bar is #avo particles, but a mole of sucrose (table sugar) weighs almost 30 times as much as a mole of carbon. That's because one sucrose molecule has 45 atoms in it and a carbon atom is just one atom. It's the same as how a dozen bowling balls weighs a lot more than a dozen ping pong balls.

#fig("figures/mole-samples.svg", [The mass of one mole of six different substances. Each bar has the same number of particles, but the molar mass depends on what the particles are], width: 85%) <fig3-mole-samples>

=== Converting Between Grams, Moles and Particles

The molar mass and Avogadro's number are both conversion factors, so we can use them in dimensional analysis. The map in @fig3-mole-map shows every path. Grams to moles uses the molar mass, moles to particles uses Avogadro's number, and particles to atoms of one element uses the subscript in the formula.

#fig("figures/mole-map.svg", [Converting between grams, moles, particles and atoms. Moles are in the middle, so every conversion goes through them], width: 95%) <fig3-mole-map>

You can't go straight from grams to particles. Always go through moles first! Like in Chapter 1, I write the factors as fractions multiplied in a row and cross out the units that cancel.

*Ex.* How many moles of potassium are in 4.7 g of K?

*Solution*

+ The molar mass of K is 39.10 g/mol. We want moles, so g/mol goes on the bottom to cancel grams:
  $ #xq("4.7", "g K") times (#q("1", "mol K"))/(#xq("39.10", "g K")) = #ans[0.12 mol K] $
+ 4.7 g only has 2 sig figs, so the answer gets 2 too

*Ex.* How many grams of glucose (#ce("C6H12O6")) are in 0.250 mol of it?

*Solution*

+ The molar mass is 6(12.01) + 12(1.008) + 6(16.00) = 180.16 g/mol
+ This time we want grams, so grams goes on top:
  $ #xq("0.250", "mol C6H12O6") times (#q("180.16", "g C6H12O6"))/(#xq("1", "mol C6H12O6")) = #ans[45.0 g #ce("C6H12O6")] $

*Ex.* How many water molecules are in 10.0 g of water? How many hydrogen atoms?

*Solution*

+ The molar mass of #ce("H2O") is 2(1.008) + 16.00 = 18.02 g/mol
+ Grams to moles to molecules:
  $ #xq("10.0", "g H2O") times (#xq("1", "mol H2O"))/(#xq("18.02", "g H2O")) times (#q(avo, "molecules H2O"))/(#xq("1", "mol H2O")) = #ans[$3.34 times 10^23$ molecules #ce("H2O")] $
+ Every water molecule has 2 H atoms, so multiply by the subscript:
  $ 3.34 times 10^23 #x("molecules H2O") times (2 "H atoms")/(1 #x("molecule H2O")) = #ans[$6.69 times 10^23$ H atoms] $

That last step is the far right arrow in @fig3-mole-map. The number of hydrogen *atoms* is twice the number of water *molecules*, so make sure you know which one the question is asking for. I calculated the H atoms from the unrounded number of molecules, which is why it's 6.69 and not 6.68.

*Ex.* An aspirin tablet has 0.500 g of #ce("C9H8O4"). How many carbon atoms is that?

*Solution*

+ The molar mass of aspirin is 180.15 g/mol (from the formula mass example above), and each molecule has 9 C
+ Go all the way across @fig3-mole-map: grams → moles of aspirin → moles of C → atoms of C:
  $ #xq("0.500", "g C9H8O4") times (#xq("1", "mol C9H8O4"))/(#xq("180.15", "g C9H8O4")) times (#xq("9", "mol C"))/(#xq("1", "mol C9H8O4")) times (#q(avo, "C atoms"))/(#xq("1", "mol C")) = #ans[$1.50 times 10^22$ C atoms] $

Notice that the subscript works for moles too. One molecule of aspirin has 9 carbon atoms, so one *mole* of aspirin has 9 *moles* of carbon atoms.

*Ex.* What's the mass of one gold atom, in grams?

*Solution*

+ One mole of Au is 196.97 g and has #avo atoms in it, so divide:
  $ (196.97 "g Au")/(1 #x("mol Au")) times (1 #x("mol Au"))/(6.022 times 10^23 "atoms") = #ans[$3.271 times 10^(-22)$ g per atom] $

That's 0.0000000000000000000003271 g. This is exactly why we count atoms in moles instead of one at a time!

== Determining Empirical and Molecular Formulas

When chemists make or find a new compound, one of the first things they measure is how much of each element is in it. From that, they can work out the formula.

- *Percent composition* - the percent by mass of each element in a compound. All the percents add up to 100%
- *Empirical formula* - the simplest whole-number ratio of atoms in a compound (like #ce("CH2O"))
- *Molecular formula* - the actual number of each atom in one molecule (like #ce("C6H12O6")). It's always a whole-number multiple of the empirical formula

=== Percent Composition

There are two ways to get the percent composition. If you measured the masses of each element in a sample, you divide each one by the total mass. If you know the formula, you use one mole of it and divide each element's mass by the molar mass.

$ "percent by mass of an element" = "mass of the element" / "mass of the whole compound" times 100% $

*Ex.* A 10.000 g sample of a compound contains 8.563 g of carbon and 1.437 g of hydrogen. What's its percent composition?

*Solution*

+ Divide each element's mass by the total mass:
  $ "% C" = (8.563 #x("g")) / (10.000 #x("g")) times 100% = #ans[85.63% C] #h(2em) "% H" = (1.437 #x("g")) / (10.000 #x("g")) times 100% = #ans[14.37% H] $
+ Check: 85.63% + 14.37% = 100.00%. We'll find this compound's formula in the next part

*Ex.* What's the percent composition of acetaminophen (Tylenol), #ce("C8H9NO2")?

*Solution*

+ Use one mole of it. The molar mass is 8(12.01) + 9(1.008) + 14.01 + 2(16.00) = 96.08 + 9.072 + 14.01 + 32.00 = 151.16 g/mol
+ Divide each element's part by the molar mass:
  $ "% C" = 96.08 / 151.16 times 100% = 63.56% #h(2em) "% H" = 9.072 / 151.16 times 100% = 6.00% $
  $ "% N" = 14.01 / 151.16 times 100% = 9.27% #h(2em) "% O" = 32.00 / 151.16 times 100% = 21.17% $
+ These add up to 100.00%, which is a good check. So acetaminophen is
  #align(center)[#ans[63.56% C, 6.00% H, 9.27% N, 21.17% O]]

Percent by mass is *not* the same as percent by number of atoms! In @fig3-mass-vs-atoms, two out of every three atoms in water are hydrogen, but hydrogen is only 11.19% of the mass. That's because one oxygen atom (16.00 amu) weighs almost 16 times as much as one hydrogen atom (1.008 amu).

#fig("figures/mass-vs-atoms.svg", [Water split up two ways. By number of atoms it's two thirds hydrogen, but by mass it's almost 89% oxygen, because oxygen atoms are so much heavier], width: 78%) <fig3-mass-vs-atoms>

Here's something kind of surprising. Different compounds can have the *exact same* percent composition. Formaldehyde (#ce("CH2O")), acetic acid (#ce("C2H4O2"), the acid in vinegar) and glucose (#ce("C6H12O6")) are all 40.00% C, 6.71% H and 53.29% O, as shown in @fig3-same-percent. Each one is just #ce("CH2O") repeated a different number of times, and scaling up the whole formula doesn't change the ratio of the masses.

#fig("figures/same-percent.svg", [Three different compounds with the same percent composition. They all have the empirical formula #ce("CH2O"), just multiplied by 1, 2 and 6], width: 95%) <fig3-same-percent>

This means percent composition by itself can only tell you the *empirical* formula. To get the molecular formula, you need one more piece of information, the molar mass.

=== Empirical Formulas from Percent Composition

Subscripts count atoms (or moles of atoms), not grams. So to go from percents to a formula, we have to turn the masses into moles. The steps are in @fig3-empirical-flow.

#fig("figures/empirical-flow.svg", [Going from percent composition to an empirical formula, and then to a molecular formula if you also know the molar mass], width: 95%) <fig3-empirical-flow>

+ Assume you have exactly 100 g of the compound. Then every percent turns straight into grams (85.63% becomes 85.63 g)
+ Convert the grams of each element to moles using its molar mass
+ Divide every number of moles by the *smallest* one. This makes the smallest one equal to 1
+ If the numbers aren't all whole numbers yet, multiply everything by the same small number until they are (@tab3-multipliers)
+ Those whole numbers are the subscripts

The 100 g in step 1 is just a trick to make the math easy. You could pick any mass and get the same ratio, because the formula doesn't depend on how big your sample is.

A helpful way to remember the steps: *percent to mass, mass to mole, divide by small, multiply 'til whole*.

*Ex.* Find the empirical formula of the compound from the percent composition example: 85.63% C and 14.37% H.

*Solution*

+ Assume 100 g, so there's 85.63 g C and 14.37 g H
+ Convert to moles:
  $ #xq("85.63", "g C") times (#q("1", "mol C"))/(#xq("12.01", "g C")) = #q("7.130", "mol C") #h(2em) #xq("14.37", "g H") times (#q("1", "mol H"))/(#xq("1.008", "g H")) = #q("14.26", "mol H") $
+ Divide both by the smaller one (7.130): C = 7.130 / 7.130 = 1 and H = 14.26 / 7.130 = 2.000
+ They're already whole numbers, so we're done:
  #align(center)[#ans[empirical formula is #ce("CH2")]]

Real lab data almost never gives perfect whole numbers. If a number comes out really close (like 1.99 or 2.02), just round it. But if it's something like 1.33 or 1.5, that's not a rounding error. It means you need to multiply! @tab3-multipliers has the common ones.

#figure(
  table(
    columns: (auto, auto, auto),
    align: center,
    [*Decimal part*], [*Multiply everything by*], [*Example*],
    [.50], [2], [1.5 × 2 = 3],
    [.33 or .67], [3], [1.33 × 3 = 4],
    [.25 or .75], [4], [1.25 × 4 = 5],
    [.20, .40, .60, .80], [5], [1.2 × 5 = 6],
  ),
  caption: [What to multiply by when a mole ratio isn't a whole number. Every element in the formula gets multiplied by the same number],
) <tab3-multipliers>

*Ex.* An oxide of iron is 72.36% Fe and 27.64% O. What's its empirical formula?

*Solution*

+ Assume 100 g, so there's 72.36 g Fe and 27.64 g O
+ Convert to moles:
  $ #xq("72.36", "g Fe") times (#q("1", "mol Fe"))/(#xq("55.85", "g Fe")) = #q("1.296", "mol Fe") #h(2em) #xq("27.64", "g O") times (#q("1", "mol O"))/(#xq("16.00", "g O")) = #q("1.728", "mol O") $
+ Divide by the smaller one (1.296): Fe = 1.000 and O = 1.728 / 1.296 = 1.333
+ 1.333 is not close to a whole number. It ends in .33, so multiply everything by 3: Fe = 3 and O = 4
+ So the formula is (this is magnetite, a magnetic iron ore):
  #align(center)[#ans[empirical formula is #ce("Fe3O4")]]

@fig3-fe-ratio shows how the numbers change at each step. Dividing by the smallest gets iron to 1, but oxygen is stuck at 1.333, and multiplying by 3 fixes both at once. Don't round 1.333 down to 1! That would give FeO, which is a different compound.

#fig("figures/fe-ratio.svg", [The mole ratio of iron to oxygen at each step of the iron oxide example. Multiplying by 3 is what turns 1 : 1.333 into the whole numbers 3 : 4], width: 78%) <fig3-fe-ratio>

=== Molecular Formulas

To get from the empirical formula to the molecular formula, we need the molar mass (usually measured with a mass spectrometer, or from gas or freezing point data that come later in the book). The molecular formula is the empirical formula multiplied by some whole number $n$:

$ n = "molar mass" / "empirical formula mass" $

Then multiply every subscript in the empirical formula by $n$.

*Ex.* The compound from before (empirical formula #ce("CH2")) has a molar mass of 84.16 g/mol. What's its molecular formula?

*Solution*

+ The empirical formula mass of #ce("CH2") is 12.01 + 2(1.008) = 14.03 g/mol
+ Find $n$:
  $ n = (84.16 #x("g/mol")) / (14.03 #x("g/mol")) = 6.00 $
+ Multiply each subscript by 6 (this is cyclohexane):
  #align(center)[#ans[molecular formula is #ce("C6H12")]]

*Ex.* Vitamin C is 40.92% C, 4.58% H and 54.50% O, and its molar mass is 176.12 g/mol. What are its empirical and molecular formulas?

*Solution*

+ Assume 100 g and convert each mass to moles. All the steps are in @tab3-vitc
+ Divide by the smallest (3.406). Carbon and oxygen both come out to 1, and hydrogen is 1.334
+ 1.334 ends in about .33, so multiply all three by 3:
  #align(center)[#ans[empirical formula is #ce("C3H4O3")]]
+ The empirical formula mass is 3(12.01) + 4(1.008) + 3(16.00) = 88.06 g/mol
+ Find $n$:
  $ n = (176.12 #x("g/mol")) / (88.06 #x("g/mol")) = 2.000 $
+ Double every subscript:
  #align(center)[#ans[molecular formula is #ce("C6H8O6")]]

#figure(
  table(
    columns: 6,
    align: center,
    [*Element*], [*Mass in 100 g*], [*÷ molar mass*], [*Moles*], [*÷ smallest*], [*× 3*],
    [C], [40.92 g], [÷ 12.01], [3.407], [1.000], [3],
    [H], [4.58 g], [÷ 1.008], [4.54], [1.334], [4],
    [O], [54.50 g], [÷ 16.00], [3.406], [1.000], [3],
  ),
  caption: [Empirical formula of vitamin C, one column per step. The 1.334 for hydrogen means everything gets multiplied by 3],
) <tab3-vitc>

As shown in @fig3-vitc, the molecular formula is just two empirical formula units stuck together. The molar mass is exactly twice the empirical formula mass, so $n = 2$.

#fig("figures/vitc.svg", [Empirical vs. molecular formula for vitamin C. Two #ce("C3H4O3") units make one #ce("C6H8O6") molecule, so the molar mass doubles too], width: 80%) <fig3-vitc>

If $n$ comes out to 1, the empirical and molecular formulas are the same. Water (#ce("H2O")) and carbon dioxide (#ce("CO2")) are both like that.

== Molarity

Most chemistry happens in solutions, not in piles of solid, so we need a way to say how much stuff is dissolved.

- *Solution* - a homogeneous mixture (the same all the way through) of two or more substances
- *Solute* - the thing being dissolved. It's usually the smaller amount
- *Solvent* - the thing doing the dissolving. It's usually the bigger amount
- *Aqueous solution* - a solution where water is the solvent. We write it as (aq)
- *Concentration* - how much solute there is in a certain amount of solution or solvent
- *Concentrated* - a lot of solute for the amount of solution
- *Dilute* - only a little solute for the amount of solution

@fig3-solution shows what happens when salt dissolves in water. The solid NaCl falls apart into separate #ce("Na^+") and #ce("Cl^-") ions, and they spread out evenly between the water molecules. Every part of the solution has the same mix, which is what makes it homogeneous.

#fig("figures/solution.svg", [Dissolving salt in water. The solute (NaCl) breaks into ions that spread out evenly in the solvent (water) to make an aqueous solution], width: 95%) <fig3-solution>

=== Calculating Molarity

The most common unit for concentration in chemistry is molarity:

- *Molarity* ($M$) - the number of moles of solute in one liter of *solution*

$ M = "mol solute" / "L solution" $

The unit is mol/L, which we just write as M (said "molar"). So 1.5 M NaCl means 1.5 moles of NaCl in every liter of the solution. Square brackets are a shortcut for "the molarity of," so [NaCl] = 1.5 M means the same thing.

Molarity tells you how crowded the solute particles are. In @fig3-concentrations, all three beakers have the same volume, but the 2.0 M one has four times as many solute particles as the 0.50 M one.

#fig("figures/concentrations.svg", [Three solutions with the same volume and different molarities. Doubling the moles of solute in the same volume doubles the molarity], width: 85%) <fig3-concentrations>

The bottom of the fraction is liters of *solution*, not liters of water. Once you dissolve the solute, the total volume isn't exactly what you started with. This matters for how you actually make a solution in the lab, which I'll go over below.

*Ex.* A 355 mL can of soda has 0.133 mol of sucrose dissolved in it. What's the molarity of the sucrose?

*Solution*

+ Convert mL to L: 355 mL = 0.355 L
+ Divide moles by liters:
  $ M = (0.133 "mol") / (0.355 "L") = #ans[0.375 M sucrose] $

Since $M = "mol" slash "L"$, you can rearrange it to get the other two:

$ "mol" = M times V #h(3em) V = "mol" / M $

You can also just use the molarity as a conversion factor, the same way we used molar mass. 0.500 M means (0.500 mol / 1 L), and you can flip it to (1 L / 0.500 mol) if you need liters on top.

*Ex.* How many grams of NaCl do you need to make 250.0 mL of 0.500 M NaCl?

*Solution*

+ The molar mass of NaCl is 22.99 + 35.45 = 58.44 g/mol
+ Liters of solution → moles of NaCl → grams of NaCl:
  $ #xq("0.2500", "L") times (#xq("0.500", "mol NaCl"))/(#xq("1", "L")) times (#q("58.44", "g NaCl"))/(#xq("1", "mol NaCl")) = #ans[7.31 g NaCl] $

To actually make this solution, you use a *volumetric flask*, which has one line on its neck that marks an exact volume. The steps are in @fig3-flask. You dissolve the solid in some of the water first, *then* add water up to the line. If you just added 7.31 g of salt to 250.0 mL of water, the final volume would end up a little more than 250.0 mL, and the molarity would be a little off.

#fig("figures/flask-prep.svg", [Making 250.0 mL of 0.500 M NaCl. Weigh the solute, dissolve it in part of the water, then fill the volumetric flask to the line so the total volume of solution is exactly 250.0 mL], width: 92%) <fig3-flask>

*Ex.* What volume of 0.250 M glucose solution contains 0.0300 mol of glucose?

*Solution*

$ #xq("0.0300", "mol C6H12O6") times (#q("1", "L"))/(#xq("0.250", "mol C6H12O6")) = #q("0.120", "L") = #ans[120. mL] $

The decimal point after 120 shows that the zero counts, so the answer has 3 sig figs.

=== Concentrations of Ions

When an ionic compound dissolves, it splits into its ions (like in @fig3-solution). So the concentration of each ion depends on how many of that ion come from one formula unit.

*Ex.* What are the concentrations of the ions in 0.25 M #ce("CaCl2")?

*Solution*

+ Each formula unit splits into 1 #ce("Ca^2+") and 2 #ce("Cl^-"):
  #rxn("CaCl2(s) -> Ca^2+(aq) + 2Cl^-(aq)")
+ Multiply the 0.25 M by how many of each ion you get:
  #align(center)[[#ce("Ca^2+")] = 1 × 0.25 M = #ans[0.25 M] #h(2em) [#ce("Cl^-")] = 2 × 0.25 M = #ans[0.50 M]]

@fig3-ion-conc shows this as particles and as a bar graph. The chloride is twice as concentrated as the calcium, because every #ce("CaCl2") gives you two of them.

#fig("figures/ion-conc.svg", [Calcium chloride in water. One formula unit gives one calcium ion and two chloride ions, so in 0.25 M #ce("CaCl2") the chloride concentration is 0.50 M], width: 92%) <fig3-ion-conc>

=== Molarity in Reaction Problems

Molarity is the bridge between a solution's volume and moles, so it fits right into the stoichiometry from Chapter 4. You go from volume of A → moles of A → (mole ratio) → moles of B, and then to whatever the question wants.

*Ex.* 25 mL of 0.25 M HCl solution completely neutralizes 50 mL of NaOH solution. What's the molarity of the NaOH?

#rxn("HCl(aq) + NaOH(aq) -> H2O(l) + NaCl(aq)")

*Solution*

+ Use the molarity of HCl and the 1 : 1 mole ratio to get moles of NaOH, then divide by the NaOH volume. I'll write the whole thing as one chain:
  $ #xq("25", "mL") times (#xq("1", "L"))/(#xq($10^3$, "mL")) times (#xq("0.25", "mol HCl"))/(#xq("1", "L")) times (#q("1", "mol NaOH"))/(#xq("1", "mol HCl")) times 1/(#xq("50", "mL")) times (#xq($10^3$, "mL"))/(#q("1", "L")) = #ans[0.13 M NaOH] $
+ The exact answer is 0.125 M, but 25 mL and 0.25 M only have 2 sig figs, so it rounds to 0.13 M

The last two fractions are just "divide by 50 mL" and "turn mL into L." What's left at the end is mol NaOH per L, which is molarity.

=== Dilution

- *Dilution* - adding more solvent to a solution to make it less concentrated
- *Stock solution* - a concentrated solution that you keep around and dilute when you need it

When you dilute a solution, you're only adding water. The solute is still all there, so the *moles of solute don't change*. In @fig3-dilution, the same 8 particles are in both beakers. They're just more spread out after adding water.

#fig("figures/dilution.svg", [Diluting 25.0 mL of 1.50 M solution to 100.0 mL. The volume goes up 4 times and the concentration goes down 4 times, but the moles of solute stay the same], width: 92%) <fig3-dilution>

Since moles = M × V and the moles before and after are equal, we get the dilution equation:

$ M_1 V_1 = M_2 V_2 $

where 1 means before diluting and 2 means after. $V_1$ and $V_2$ can be in any volume unit, as long as they're both the same one (mL and mL, or L and L), because the units cancel.

*Ex.* 25.0 mL of 1.50 M KBr is diluted to a total volume of 100.0 mL. What's the new concentration?

*Solution*

+ Solve for $M_2$:
  $ M_2 = (M_1 V_1) / V_2 = ((1.50 "M")(25.0 #x("mL"))) / (100.0 #x("mL")) = #ans[0.375 M KBr] $
+ Check: there's 1.50 × 0.0250 = 0.0375 mol of KBr before, and 0.375 × 0.1000 = 0.0375 mol after. Same moles

The volume went up by 4 times, so the concentration went down by 4 times. @fig3-dilution-curve shows what happens if you keep adding water. Concentration and volume are inversely proportional, so doubling the volume always cuts the concentration in half.

#fig("figures/dilution-curve.svg", [Concentration after diluting 25.0 mL of 1.50 M solution to different final volumes. The moles of solute stay at 0.0375 mol, so the concentration drops as the volume goes up], width: 80%) <fig3-dilution-curve>

*Ex.* How many mL of 12.0 M HCl stock solution do you need to make 500. mL of 0.750 M HCl?

*Solution*

+ Solve for $V_1$:
  $ V_1 = (M_2 V_2) / M_1 = ((0.750 #x("M"))(500. "mL")) / (12.0 #x("M")) = #ans[31.3 mL of 12.0 M HCl] $
+ So you'd measure out 31.3 mL of the stock solution, and then add water until the total volume is 500. mL

*Safety!* When you dilute a concentrated acid, always add the *acid to the water*, never water to the acid. Mixing them gives off a lot of heat, and if you pour water into the acid, it can boil and spit acid out of the container.

== Other Units for Solution Concentrations

Molarity isn't the only way to describe a concentration. Which unit people use depends on what they're measuring and how much solute there is. This section goes over the other common ones, and they're all compared side by side in @tab3-units at the end.

=== Mass Percentage

- *Mass percentage* - the mass of solute divided by the mass of the whole solution, times 100. It's also written as "% (w/w)"

$ "mass percentage" = "mass of solute" / "mass of solution" times 100% $

The bottom is the mass of the whole *solution* (solute + solvent), not just the solvent. If you dissolve 5.0 g of sugar in 95.0 g of water, the solution is 100.0 g, so it's 5.0% sugar by mass.

*Ex.* A bottle of bleach is 7.4% sodium hypochlorite (NaOCl) by mass. How many grams of NaOCl are in 1.00 kg of the bleach?

*Solution*

+ 7.4% by mass means 7.4 g NaOCl for every 100 g of solution:
  $ #xq("1.00", "kg bleach") times (#xq($10^3$, "g"))/(#xq("1", "kg")) times (#q("7.4", "g NaOCl"))/(#xq("100", "g bleach")) = #ans[74 g NaOCl] $

=== Parts per Million and Parts per Billion

When there's only a tiny bit of solute, like a pollutant in drinking water, the percent would be a super small decimal. So instead we use parts per million (ppm) or parts per billion (ppb). They're the same idea as percent, just with a bigger multiplier.

$ "ppm" = "mass of solute" / "mass of solution" times 10^6 #h(3em) "ppb" = "mass of solute" / "mass of solution" times 10^9 $

"Percent" really means "parts per hundred," so ppm is "parts per million" and ppb is "parts per billion." @fig3-ppm-scale shows how far apart they are. For a dilute solution in water, 1 kg of solution is about 1 L (since water's density is about 1 g/mL), so 1 ppm is about 1 mg of solute per liter, and 1 ppb is about 1 µg per liter.

#fig("figures/ppm-scale.svg", [Percent, ppm and ppb on one scale. Each one is a fraction of the total mass, and each step to the left is a much smaller fraction], width: 92%) <fig3-ppm-scale>

*Ex.* A 500. g sample of tap water contains 3.0 × 10#super[−4] g of fluoride ion. What's the concentration in ppm?

*Solution*

$ "ppm" = (3.0 times 10^(-4) #x("g")) / (500. #x("g")) times 10^6 = #ans[0.60 ppm #ce("F^-")] $

*Ex.* 1.00 L of a water sample (about 1000 g) has 2.5 µg of lead in it. What's the concentration in ppb?

*Solution*

+ Convert the lead to grams so the units match: 2.5 µg = 2.5 × 10#super[−6] g
+ Divide by the mass of the sample and multiply by 10#super[9]:
  $ "ppb" = (2.5 times 10^(-6) #x("g")) / (1000 #x("g")) times 10^9 = #ans[2.5 ppb Pb] $

This also shows the shortcut from @fig3-ppm-scale: 2.5 µg in 1 L of water is 2.5 ppb.

=== Volume Percentage and Mass-Volume Percentage

- *Volume percentage* - the volume of solute divided by the volume of solution, times 100. It's written as "% (v/v)" and is used when the solute is a liquid, like alcohol
- *Mass-volume percentage* - the grams of solute per 100 mL of solution. It's written as "% (m/v)" and is common in medicine

$ "volume percentage" = "volume of solute" / "volume of solution" times 100% $
$ "mass-volume percentage" = "g of solute" / "mL of solution" times 100% $

Rubbing alcohol that says 70% isopropyl alcohol is 70 mL of isopropyl alcohol in every 100 mL of solution, so a 473 mL bottle of 70.0% (v/v) has 473 × 0.700 = 331 mL of isopropyl alcohol. Normal saline for an IV is 0.9% (m/v) NaCl, which is 0.9 g of NaCl in every 100 mL. A 1.00 L bag has 0.9 g × 10 = 9 g of NaCl in it.

The (w/w), (v/v) and (m/v) labels matter! "5% alcohol" means something different by volume than by mass, so always check which one a label means.

=== Molality

- *Molality* ($m$) - the number of moles of solute in one kilogram of *solvent*

$ m = "mol solute" / "kg solvent" $

It's easy to mix this up with molarity, since the symbols are $M$ and $m$. They're different, as shown in @fig3-m-vs-m. Molarity is per liter of *solution* (solute and water together), and molality is per kilogram of *solvent* (just the water).

#fig("figures/molarity-molality.svg", [Molarity vs. molality. A 1.00 M solution is filled to a total volume of 1.00 L, while a 1.00 m solution starts with exactly 1.00 kg of solvent and ends up a bit bigger], width: 92%) <fig3-m-vs-m>

So why use molality at all? Volume changes when the temperature changes (liquids expand when they get hot), so molarity changes a little with temperature too. Mass doesn't change with temperature, so molality stays the same. That's why molality is used for things like boiling point and freezing point changes, which come up in Chapter 11.

*Ex.* 10.0 g of NaCl is dissolved in 500. g of water. What's the molality?

*Solution*

+ Grams of NaCl → moles:
  $ #xq("10.0", "g NaCl") times (#q("1", "mol NaCl"))/(#xq("58.44", "g NaCl")) = #q("0.171", "mol NaCl") $
+ Divide by kg of water (500. g = 0.500 kg):
  $ m = (0.171 "mol NaCl") / (0.500 "kg water") = #ans[0.342 m NaCl] $

=== Converting Between Units

Sometimes you're given one unit and need another. The trick is the same as always: write out what the unit really means as a fraction, and chain the conversion factors until the units you want are the only ones left. Going between a mass unit and a volume unit needs the *density* of the solution.

*Ex.* Concentrated hydrochloric acid is 37.0% HCl by mass and has a density of 1.19 g/mL. What's its molarity?

*Solution*

+ We want mol HCl / L solution. Start from the density (grams of solution per mL), turn mL into L, then go grams of solution → grams of HCl → moles of HCl. The molar mass of HCl is 1.008 + 35.45 = 36.46 g/mol
+ Chain it all together:
  $ (#xq("1.19", "g soln"))/(#xq("1", "mL soln")) times (#xq($10^3$, "mL soln"))/(#q("1", "L soln")) times (#xq("37.0", "g HCl"))/(#xq("100", "g soln")) times (#q("1", "mol HCl"))/(#xq("36.46", "g HCl")) $
+ Everything cancels except mol HCl on top and L soln on the bottom, which leaves
  #align(center)[#ans[12.1 M HCl]]

Concentrated HCl from a chemical supplier comes out to about 12 M, which is where the 12.0 M stock bottle in the dilution example comes from.

All the concentration units from this chapter are summarized in @tab3-units.

#figure(
  {set par(justify: false)
  table(
    columns: (auto, 1.25fr, auto, 1fr),
    align: (left, center, center, left),
    [*Unit*], [*Formula*], [*Bottom is the*], [*Used for*],
    [molarity (M)], [mol solute / L solution], [solution], [most lab work and stoichiometry],
    [molality (m)], [mol solute / kg solvent], [solvent], [freezing and boiling point (Ch. 11)],
    [mass percentage], [g solute / g solution × 100], [solution], [store products, concentrated acids],
    [ppm], [g solute / g solution × 10#super[6]], [solution], [trace amounts in water or air],
    [ppb], [g solute / g solution × 10#super[9]], [solution], [even smaller trace amounts],
    [volume percentage], [mL solute / mL solution × 100], [solution], [liquid in liquid (alcohol)],
    [mass-volume %], [g solute / mL solution × 100], [solution], [medicine (saline)],
  )},
  placement: none,
  caption: [Concentration units. Molality is the only one with solvent on the bottom, and the rest use the whole solution],
) <tab3-units>

#heading(level: 2, numbering: none)[Chapter 3 Summary] <summary3>

The calculations from this chapter:

- *Formula mass* - add up (number of atoms) × (atomic mass) for every element in the formula
- *Moles from mass* - $n = m slash cal(M)$, where $cal(M)$ is the molar mass in g/mol
- *Particles from moles* - particles = moles × #avo
- *Percent composition* - (mass of element / mass of compound) × 100%
- *Empirical formula* - percent to mass, mass to mole, divide by small, multiply 'til whole
- *Molecular formula* - $n = "molar mass" slash "empirical formula mass"$, then multiply every subscript by $n$
- *Molarity* - $M = "mol solute" slash "L solution"$, so $"mol" = M times V$
- *Dilution* - $M_1 V_1 = M_2 V_2$
- *Molality* - $m = "mol solute" slash "kg solvent"$

The things to *MEMORIZE!!!*

- *Avogadro's number* - #avo particles in one mole
- *Molar mass* - the same number as the formula mass, but in g/mol instead of amu
- *Always go through moles* - grams and particles never convert straight into each other (@fig3-mole-map)
- *Percent by mass is not percent by atoms* - heavy atoms take up more of the mass (@fig3-mass-vs-atoms)
- *Molarity vs. molality* - $M$ is per liter of solution, $m$ is per kilogram of solvent
- *Diluting* - add acid to water, never water to acid
