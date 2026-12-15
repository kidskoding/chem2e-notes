#import "/template.typ": *

#show: chapter.with(4)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]

= Stoichiometry of Chemical Reactions

This chapter is all about chemical reactions. We will learn how to write them down, how to sort them into types, and how to use a balanced equation to figure out how much stuff reacts and how much stuff gets made. The math part of this chapter is called *stoichiometry*, and it's really just a recipe problem. If you can scale a cookie recipe, you can do stoichiometry!

== Writing and Balancing Chemical Equations

A *chemical equation* is a way to show a chemical reaction using formulas instead of words. The stuff on the left reacts and turns into the stuff on the right.

- *Reactants* - what is on the left side of a chemical equation. They are what actually undergo a chemical change, where their bonds are broken to form new ones
- *Products* - what is on the right side of a chemical equation. They are what form after the reactants have reacted
- *Coefficient* - the big number in front of a formula. It tells you how many units (atoms, molecules or formula units) of that substance react or get made. A coefficient of 1 is never written
- *Subscript* - the small number inside a formula. It tells you how many atoms are in *one* unit of that substance

The arrow shows the transformation that occurs between the reactants and products. In parentheses after each formula, we write the state of matter: (s) for solid, (l) for liquid, (g) for gas and (aq) for dissolved in water ("aqueous").

To understand this better, let's use a concrete example: methane (natural gas) burning in oxygen. In @fig4-anatomy, I labeled every part of this equation.

#fig("figures/anatomy.svg", [The parts of a chemical equation for methane burning in oxygen. Coefficients count units, subscripts count atoms in one unit, and the state symbol is the phase of each substance], width: 92%) <fig4-anatomy>

Coefficients and subscripts are *not* the same thing! If you change a subscript, you change what the substance is. #ce("H2O") is water, but #ce("H2O2") is hydrogen peroxide. When we balance an equation, we are only allowed to change the coefficients.

=== Balancing Equations

A *balanced equation* has the same number of each kind of atom on both sides. This has to be true because of the *law of conservation of matter*: atoms don't get created or destroyed in a reaction, they just get rearranged.

Think of it like taking apart a LEGO set and building something new out of the same pieces. You might end up with a totally different shape, but you didn't gain or lose any bricks. In a reaction the bonds between the atoms are what change, and the atoms themselves just move to new partners. If 4 hydrogen atoms go in, then 4 hydrogen atoms have to come out.

Notice in @fig4-methane how one #ce("CH4") and two #ce("O2") on the left give one #ce("CO2") and two #ce("H2O") on the right. The atoms are the same on both sides (1 C, 4 H and 4 O), so the equation is balanced.

#fig("figures/methane-particles.svg", [Methane combustion drawn as particles. There's 1 C, 4 H and 4 O on each side, so the equation is balanced], width: 92%) <fig4-methane>

These are the steps I use to balance an equation:

+ Write the correct formulas for every reactant and product, and don't touch them again
+ Count the atoms of each element on both sides. A table like @tab4-ethane-tally makes this easy
+ Change the coefficients one element at a time. Save elements that show up by themselves (like #ce("O2")) for last
+ If you end up with a fraction, multiply *everything* by the denominator so all the coefficients are whole numbers
+ Recount everything at the end to check

*Ex.* Balance the combustion of ethane:

#rxn("C2H6(g) + O2(g) -> CO2(g) + H2O(g)")

*Solution*

+ Carbon first. There are 2 C on the left, so put a 2 in front of #ce("CO2")
+ Hydrogen next. There are 6 H on the left, so put a 3 in front of #ce("H2O") (3 × 2 = 6)
+ Oxygen last. The right side now has (2 × 2) + (3 × 1) = 7 O atoms, so we need 7/2 #ce("O2") on the left
+ A fraction isn't allowed in the final answer, so multiply every coefficient by 2:
  #rxn("2C2H6(g) + 7O2(g) -> 4CO2(g) + 6H2O(g)")
+ Recount using @tab4-ethane-tally. C is 4 = 4, H is 12 = 12 and O is 14 = 14, so the equation is #ans[balanced]

#figure(
  table(
    columns: 4,
    align: center,
    [*Element*], [*Left side*], [*Right side*], [*Balanced?*],
    [C], [2 × 2 = 4], [4 × 1 = 4], [yes],
    [H], [2 × 6 = 12], [6 × 2 = 12], [yes],
    [O], [7 × 2 = 14], [(4 × 2) + (6 × 1) = 14], [yes],
  ),
  caption: [Atom tally for #ce("2C2H6 + 7O2 -> 4CO2 + 6H2O"). Every row has to match for the equation to be balanced],
) <tab4-ethane-tally>

Let's look at one more: magnesium burning in air. Magnesium reacts with oxygen *molecules* (#ce("O2")), not with loose O atoms, because oxygen is diatomic:

#rxn("2Mg(s) + O2(g) -> 2MgO(s)")

The *diatomic elements* come in pairs when they're by themselves: #ce("H2"), #ce("N2"), #ce("O2"), #ce("F2"), #ce("Cl2"), #ce("Br2") and #ce("I2"). *MEMORIZE THEM!!!*

=== Physical vs. Chemical Change

Only one of these actually needs a chemical equation, so it helps to know the difference.

- *Physical change* - the substance stays the same substance (melting ice, dissolving sugar, cutting paper)
- *Chemical change* - new substances form. Signs of a chemical change are a color change (like iron rusting from gray to reddish brown), gas bubbles, a precipitate, light, or heat given off or taken in

The easiest way to tell them apart is to look at the molecules. In @fig4-physchem, the ice on the left melts, and every molecule is still an #ce("H2O") molecule afterwards. They just moved apart and started sliding around. On the right, the #ce("H2") and #ce("O2") molecules break apart and the atoms come back together as #ce("H2O"), which is a completely different substance. If the bonds inside the molecules break and new ones form, it's a chemical change.

#fig("figures/phys-chem.svg", [A physical change (ice melting) next to a chemical change (hydrogen burning). Melting keeps the same molecules, while burning breaks bonds and makes new molecules (highlighted)], width: 95%) <fig4-physchem>

Be careful with the signs, because they're only clues. Boiling water makes bubbles too, but that's still a physical change, since the gas is just water vapor.

=== Equations for Ionic Reactions

When ionic compounds dissolve in water, they split up into their ions. This means there are three ways to write the same reaction:

- *Molecular equation* - every substance is written as a full formula, even the ones that are really split into ions
- *Complete ionic equation* - every dissolved strong electrolyte (soluble ionic compounds, strong acids and strong bases) is written as its separate ions. Solids, liquids, gases and weak electrolytes stay together
- *Spectator ions* - ions that show up exactly the same on both sides. They don't participate in the reaction, they're just watching it happen
- *Net ionic equation* - the complete ionic equation with the spectator ions crossed out. It shows only what actually reacts

Why are we allowed to cross the spectators out? It works just like algebra. If the same thing shows up on both sides of an equals sign, you can subtract it from both sides and the equation is still true. A spectator ion is in the same form before and after, so it didn't do anything, and removing it leaves only the part that actually changed.

*Ex.* Write the molecular, complete ionic and net ionic equations when calcium chloride and silver nitrate solutions are mixed.

*Solution*

+ Molecular equation. The ions swap partners, and silver chloride is insoluble:
  #rxn("CaCl2(aq) + 2AgNO3(aq) -> Ca(NO3)2(aq) + 2AgCl(s)")
+ Complete ionic equation. Split up everything that's (aq):
  #rxn("Ca^2+(aq) + 2Cl^-(aq) + 2Ag^+(aq) + 2NO3^-(aq) -> Ca^2+(aq) + 2NO3^-(aq) + 2AgCl(s)")
+ Cross out the spectators, #ce("Ca^2+") and #ce("NO3^-"):
  #align(center)[#x("Ca^2+(aq)") + #ce("2Cl^-(aq)") + #ce("2Ag^+(aq)") + #x("2NO3^-(aq)") #sym.arrow.r.long #x("Ca^2+(aq)") + #x("2NO3^-(aq)") + #ce("2AgCl(s)")]
+ What's left is #ce("2Ag^+ + 2Cl^- -> 2AgCl"). Every coefficient divides by 2, so the net ionic equation is
  #align(center, ans(ce("Ag^+(aq) + Cl^-(aq) -> AgCl(s)")))

@fig4-ionic shows what this looks like in the beaker. The #ce("Ca^2+") and #ce("NO3^-") ions are still floating around after mixing. The only thing that changed is that #ce("Ag^+") and #ce("Cl^-") found each other and dropped out as a solid.

#fig("figures/ionic-beakers.svg", [Mixing calcium chloride and silver nitrate solutions. Silver chloride comes out as a solid, and the calcium and nitrate ions stay dissolved as spectators], width: 95%) <fig4-ionic>

*Ex.* Chlorine gas bubbled into sodium hydroxide makes bleach. Write the net ionic equation.

#rxn("2NaOH(aq) + Cl2(g) -> NaCl(aq) + NaClO(aq) + H2O(l)")

*Solution*

+ Split up the strong electrolytes (NaOH, NaCl and NaClO). #ce("Cl2") is a gas and #ce("H2O") is a liquid, so they stay together:
  #rxn("2Na^+ + 2OH^- + Cl2(g) -> Na^+ + Cl^- + Na^+ + ClO^- + H2O(l)")
+ The two #ce("Na^+") are spectators, so cross them out:
  #align(center, ans(ce("Cl2(g) + 2OH^-(aq) -> Cl^-(aq) + ClO^-(aq) + H2O(l)")))

Make sure the net ionic equation is balanced for atoms *and* for charge! Here the left side is 2(−1) = −2 and the right side is (−1) + (−1) = −2.

== Classifying Chemical Reactions

There are a ton of reactions out there, so it helps to sort them. This chapter uses three big types: precipitation, acid–base and oxidation–reduction (redox). Each one is summarized in @fig4-types.

#fig("figures/reaction-types.svg", [The three main reaction types in this chapter, with what happens in each and an example net ionic equation], width: 95%) <fig4-types>

=== Precipitation Reactions

- *Precipitation reaction* - two solutions are mixed and an insoluble solid comes out of the solution
- *Precipitate* - the insoluble solid that forms
- *Solubility* - the most of a substance that can dissolve in a given amount of solvent
- *Soluble* - a lot of it dissolves
- *Insoluble* - barely any of it dissolves ("insoluble" doesn't literally mean zero, just very little)

So why does a precipitate form at all? When an ionic compound dissolves, water molecules surround each ion and pull it away from the crystal. Some ion pairs (like #ce("Ag^+") and #ce("Cl^-")) attract each other so strongly that water can't keep them apart. The second they meet in solution, they stick together and fall out as a solid. That's exactly what happened in @fig4-ionic.

To predict if a precipitate forms, we need the solubility rules in @tab4-solubility. Watch out for the chlorides, bromides and iodides. They're soluble *except* with #ce("Ag^+"), #ce("Hg2^2+") and #ce("Pb^2+"). Also remember that every nitrate is soluble!

#figure(
  table(
    columns: (1.2fr, 1fr),
    align: (left, left),
    table.cell(colspan: 2, fill: accent-soft)[*Soluble compounds contain*],
    [Group 1 ions (#ce("Li^+"), #ce("Na^+"), #ce("K^+"), ...) and #ce("NH4^+")], [no exceptions],
    [nitrate #ce("NO3^-"), acetate #ce("CH3COO^-"), hydrogen carbonate #ce("HCO3^-"), chlorate #ce("ClO3^-")], [no exceptions],
    [chloride #ce("Cl^-"), bromide #ce("Br^-"), iodide #ce("I^-")], [except with #ce("Ag^+"), #ce("Hg2^2+"), #ce("Pb^2+")],
    [fluoride #ce("F^-")], [except with Group 2 ions, #ce("Pb^2+"), #ce("Fe^3+")],
    [sulfate #ce("SO4^2-")], [except with #ce("Ag^+"), #ce("Ba^2+"), #ce("Ca^2+"), #ce("Hg2^2+"), #ce("Pb^2+"), #ce("Sr^2+")],
    table.cell(colspan: 2, fill: warn-soft)[*Insoluble compounds contain*],
    [carbonate #ce("CO3^2-"), chromate #ce("CrO4^2-"), phosphate #ce("PO4^3-"), sulfide #ce("S^2-")], [except with Group 1 ions and #ce("NH4^+")],
    [hydroxide #ce("OH^-")], [except with Group 1 ions and #ce("Ba^2+")],
  ),
  caption: [Solubility rules for ionic compounds in water (from Chemistry 2e). Soluble ones stay as ions in solution, and insoluble ones come out as a precipitate],
) <tab4-solubility>

For a "does it precipitate?" problem, follow the steps in @fig4-precip-flow: swap the partners, then check both new compounds against the table.

#fig("figures/precip-flow.svg", [How to decide whether mixing two ionic solutions makes a precipitate], width: 88%) <fig4-precip-flow>

*Ex.* What happens when potassium iodide and lead(II) nitrate solutions are mixed?

*Solution*

+ Swap partners. #ce("Pb^2+") with #ce("I^-") gives #ce("PbI2"), and #ce("K^+") with #ce("NO3^-") gives #ce("KNO3")
+ Check @tab4-solubility. #ce("KNO3") is soluble (Group 1 and nitrate). #ce("PbI2") is an iodide with #ce("Pb^2+"), which is one of the exceptions, so it's insoluble
+ The molecular equation is #ce("Pb(NO3)2(aq) + 2KI(aq) -> PbI2(s) + 2KNO3(aq)")
+ #ce("K^+") and #ce("NO3^-") are spectators, so the net ionic equation is
  #align(center, ans(ce("Pb^2+(aq) + 2I^-(aq) -> PbI2(s)")))

=== Acid–Base Reactions

- *Acid–base reaction* - a reaction where a hydrogen ion (#ce("H^+")) gets transferred from one thing to another
- *Acid* - a substance that donates #ce("H^+"). In water, it makes hydronium (#ce("H3O^+"))
- *Base* - a substance that accepts #ce("H^+"). In water, it makes hydroxide (#ce("OH^-"))
- *Strong acid / strong base* - breaks apart (ionizes) completely in water, so it's a strong electrolyte
- *Weak acid / weak base* - only partly ionizes in water, so most of it stays as the original molecule (weak electrolyte). We use a double arrow for these because the reaction goes both ways

A strong acid in water uses a single arrow, because it goes all the way:

#rxn("HCl(aq) + H2O(l) -> H3O^+(aq) + Cl^-(aq)")

A weak acid in water uses a double arrow:

#rxn("HF(aq) + H2O(l) <=> H3O^+(aq) + F^-(aq)")

The difference is easy to see if you zoom in on the solutions. As shown in @fig4-strongweak, every HCl molecule has handed its #ce("H^+") to water, so the beaker is full of #ce("H3O^+") and #ce("Cl^-") ions and there's no HCl left at all. In the HF beaker, almost all of it is still sitting there as HF molecules, and only a few have made #ce("H3O^+") and #ce("F^-"). "Weak" doesn't mean the acid is dilute or harmless (HF is actually super dangerous). It just means most of it doesn't ionize.

#fig("figures/strong-weak.svg", [A strong acid (HCl) and a weak acid (HF) in water. HCl is completely ionized, while most of the HF stays as molecules and only a few ions form], width: 92%) <fig4-strongweak>

A weak base like ammonia grabs an #ce("H^+") from water:

#rxn("NH3(aq) + H2O(l) <=> NH4^+(aq) + OH^-(aq)")

A *conjugate acid–base pair* is two species that differ by just one #ce("H^+"). Let's use the HF reaction as the example. In @fig4-conjugate, HF gives away its #ce("H^+"), so what's left (#ce("F^-")) is its *conjugate base*. Water takes that #ce("H^+"), so what it becomes (#ce("H3O^+")) is its *conjugate acid*. Every acid–base reaction has two of these pairs, one on each side of the arrow.

#fig("figures/conjugate.svg", [The two conjugate acid–base pairs in the reaction of HF with water. Each pair differs by exactly one #ce("H^+")], width: 82%) <fig4-conjugate>

The same thing works for the HCl reaction. #ce("HCl") and #ce("Cl^-") are a pair (#ce("Cl^-") is the conjugate base of HCl), and #ce("H2O") and #ce("H3O^+") are a pair. The #ce("Na^+") in a salt like NaCl is just a spectator, so it isn't part of the pair.

There are only a few strong acids and strong bases, so it's easiest to just know them:

- *Strong acids* - HCl, HBr, HI, #ce("HNO3"), #ce("HClO4") and #ce("H2SO4") (some lists also add chloric acid, #ce("HClO3"))
- *Strong bases* - Group 1 hydroxides (NaOH, KOH, ...) and the heavier Group 2 ones like #ce("Ca(OH)2") and #ce("Ba(OH)2")

*MEMORIZE THEM!!!*

- *Neutralization reaction* - acid + base → salt + water. The #ce("H^+") from the acid and the #ce("OH^-") from the base make water
- *Salt* - an ionic compound made of the cation from the base and the anion from the acid

#rxn("HCl(aq) + NaOH(aq) -> NaCl(aq) + H2O(l)")

This one uses a single arrow because a strong acid plus a strong base goes to completion. Notice in @fig4-neutral how the only real change is the #ce("H^+") jumping from hydronium onto hydroxide to make two waters. #ce("Na^+") and #ce("Cl^-") are spectators. This means the net ionic equation for *any* strong acid + strong base is

#rxn("H3O^+(aq) + OH^-(aq) -> 2H2O(l)")

#fig("figures/neutralization.svg", [HCl neutralized by NaOH. Hydroxide takes an #ce("H^+") from hydronium to make water, and the sodium and chloride ions are spectators], width: 95%) <fig4-neutral>

*Ex.* Write the balanced molecular equation for barium hydroxide reacting with nitric acid.

*Solution*

+ Acid + base → salt + water. The salt is #ce("Ba^2+") with #ce("NO3^-"), which is #ce("Ba(NO3)2")
+ #ce("Ba(OH)2") has 2 #ce("OH^-"), so it needs 2 #ce("HNO3") and makes 2 waters:
  #align(center, ans(ce("Ba(OH)2(aq) + 2HNO3(aq) -> Ba(NO3)2(aq) + 2H2O(l)")))

=== Oxidation–Reduction (Redox) Reactions

- *Oxidation* - losing electrons. The oxidation number goes *up*
- *Reduction* - gaining electrons. The oxidation number goes *down* (it's "reduced")
- *Oxidizing agent* - the thing that causes something else to be oxidized. It gets reduced itself
- *Reducing agent* - the thing that causes something else to be reduced. It gets oxidized itself

An easy way to remember this is *OIL RIG*: *O*\xidation *I*\s *L*\oss, *R*\eduction *I*\s *G*\ain (of electrons).

Oxidation and reduction always happen together, because the electrons one thing loses have to go somewhere. In @fig4-zncu, a zinc atom hands 2 electrons to a #ce("Cu^2+") ion. Zinc lost electrons, so it was oxidized and became #ce("Zn^2+"). Copper gained them, so it was reduced and became a neutral Cu atom.

#fig("figures/zn-cu.svg", [Zinc giving two electrons to a copper(II) ion. Zinc is oxidized (0 to +2) and copper is reduced (+2 to 0)], width: 85%) <fig4-zncu>

The part that confuses people is that "reduced" means the number goes *down* even though the atom *gained* something. That's because electrons are negative. Adding negative charges makes the number smaller, just like adding −2 to +2 gives 0.

An *oxidation number* is an imaginary "charge" an atom would have if all its bonds were completely ionic. It's a bookkeeping tool that keeps track of where the electrons go. These are the rules for assigning them, in this order:

+ An atom in an element by itself is 0 (Na, #ce("O2"), #ce("Cl2") and #ce("S8") are all 0)
+ A monatomic ion is its charge (#ce("Na^+") is +1 and #ce("S^2-") is −2)
+ Hydrogen is +1 with nonmetals and −1 with metals (like in NaH)
+ Oxygen is usually −2. The exceptions are −1 in peroxides like #ce("H2O2"), and positive when it's with fluorine
+ Fluorine is always −1. The other halogens are −1 unless they're bonded to oxygen or to a lighter halogen
+ All the oxidation numbers add up to the overall charge (0 for a neutral compound, or the ion's charge for a polyatomic ion)

*Ex.* Find the oxidation number of sulfur in (a) #ce("H2S"), (b) #ce("SO3^2-") and (c) #ce("Na2SO4").

*Solution*

+ #ce("H2S"): each H is +1 and the total is 0. #h(0.3em) $2(+1) + S = 0$, so #ans[S = −2]
+ #ce("SO3^2-"): each O is −2 and the total is −2. #h(0.3em) $S + 3(-2) = -2$, so #ans[S = +4]
+ #ce("Na2SO4"): Na is +1, O is −2 and the total is 0. #h(0.3em) $2(+1) + S + 4(-2) = 0$, so #ans[S = +6]

Now let's use oxidation numbers on iron rusting:

#rxn("4Fe(s) + 3O2(g) -> 2Fe2O3(s)")

Iron starts at 0 (it's an element) and ends at +3 in #ce("Fe2O3"). Oxygen starts at 0 and ends at −2. As shown in @fig4-oxline, iron went *up*, so iron is oxidized (it's the reducing agent). Oxygen went *down*, so oxygen is reduced (it's the oxidizing agent).

#fig("figures/oxnum-line.svg", [Oxidation numbers for iron rusting. Iron goes from 0 to +3 (oxidized) and oxygen goes from 0 to −2 (reduced)], width: 85%) <fig4-oxline>

Some redox reactions have their own names:

- *Combustion* - something reacts quickly with #ce("O2") and gives off heat and light, like #ce("CH4 + 2O2 -> CO2 + 2H2O") (carbon goes from −4 to +4)
- *Single displacement* - an element kicks another element out of a compound, like #ce("Zn(s) + Cu^2+(aq) -> Zn^2+(aq) + Cu(s)")
- *Disproportionation* - the same element is both oxidized and reduced, like #ce("2H2O2(aq) -> 2H2O(l) + O2(g)") (O goes from −1 to −2 and to 0)

=== Balancing Redox Reactions: the Half-Reaction Method

A *half-reaction* is the oxidation part or the reduction part of a redox reaction written by itself, with the electrons shown.

For example, to turn #ce("Co^3+") into #ce("Co^2+"), it has to *gain* one electron, so the electron goes on the left:

#rxn("Co^3+(aq) + e^- -> Co^2+(aq)")

A half-reaction is balanced when both the atoms *and* the total charge are the same on both sides. Here it's +3 − 1 = +2 on the left and +2 on the right. The charge doesn't have to be zero, it just has to match!

The full method is laid out step by step in @tab4-halfrxn.

#figure(
  table(
    columns: (auto, 1fr),
    align: (center, left),
    [*Step*], [*What to do*],
    [1], [Write the two half-reactions (oxidation and reduction)],
    [2], [Balance every element except O and H],
    [3], [Balance O by adding #ce("H2O")],
    [4], [Balance H by adding #ce("H^+")],
    [5], [Balance charge by adding electrons (#ce("e^-"))],
    [6], [Multiply each half-reaction so both have the same number of electrons],
    [7], [Add the half-reactions together and cancel the electrons],
    [8], [Cancel anything else that shows up on both sides (#ce("H2O"), #ce("H^+"))],
    [9], [Check atoms and charge one more time],
    table.cell(fill: warn-soft)[basic], table.cell(fill: warn-soft)[After step 8, add #ce("OH^-") to *both* sides, one for every #ce("H^+"). Combine #ce("H^+ + OH^-") into #ce("H2O") and cancel the extra water],
  ),
  caption: [The half-reaction method for balancing redox equations in acidic solution, with the extra step for basic solution],
) <tab4-halfrxn>

*Ex.* Balance in acidic solution:

#rxn("Cu(s) + NO3^-(aq) -> Cu^2+(aq) + NO(g)")

*Solution*

+ Oxidation: #ce("Cu -> Cu^2+ + 2e^-") (Cu goes from 0 to +2)
+ Reduction: N goes from +5 to +2. Balance O with water, H with #ce("H^+"), then charge with electrons:
  #rxn("NO3^- + 4H^+ + 3e^- -> NO + 2H2O")
  The charge is −1 + 4 − 3 = 0 on the left and 0 on the right
+ Make the electrons match (6 each) by multiplying the oxidation by 3 and the reduction by 2:
  #rxn("3Cu -> 3Cu^2+ + 6e^-")
  #rxn("2NO3^- + 8H^+ + 6e^- -> 2NO + 4H2O")
+ Add them and cancel the 6 electrons:
  #align(center, ans(ce("3Cu(s) + 2NO3^-(aq) + 8H^+(aq) -> 3Cu^2+(aq) + 2NO(g) + 4H2O(l)")))
+ Check: the charge is −2 + 8 = +6 on the left and +6 on the right, and the atoms match too

*Ex.* Balance in basic solution:

#rxn("MnO4^-(aq) + I^-(aq) -> MnO2(s) + I2(s)")

*Solution*

+ Oxidation: #ce("2I^- -> I2 + 2e^-")
+ Reduction (balance it like it's acidic first): #ce("MnO4^- + 4H^+ + 3e^- -> MnO2 + 2H2O")
+ The electrons are 2 and 3, so multiply the oxidation by 3 and the reduction by 2 (6 electrons each), then add:
  #rxn("2MnO4^- + 8H^+ + 6I^- -> 2MnO2 + 4H2O + 3I2")
+ It's basic, so add 8 #ce("OH^-") to both sides. On the left, #ce("8H^+ + 8OH^-") becomes #ce("8H2O"):
  #rxn("2MnO4^- + 8H2O + 6I^- -> 2MnO2 + 4H2O + 3I2 + 8OH^-")
+ Cancel 4 waters from each side:
  #align(center, ans(ce("2MnO4^-(aq) + 6I^-(aq) + 4H2O(l) -> 2MnO2(s) + 3I2(s) + 8OH^-(aq)")))
+ Check: the charge is −2 − 6 = −8 on both sides

In basic form, the reduction half by itself is #ce("MnO4^- + 2H2O + 3e^- -> MnO2 + 4OH^-"). Don't forget the 4 #ce("OH^-") on that one!

== Reaction Stoichiometry

- *Stoichiometry* - using the balanced equation to figure out the amounts of reactants and products (how much reacts and how much gets made)
- *Stoichiometric factor* - a ratio made from the coefficients of a balanced equation, like 3 mol #ce("I2") / 2 mol Al. It's how you convert moles of one substance into moles of another

The coefficients in a balanced equation work like a recipe, but in *moles*. In @fig4-ratio, the equation #ce("2Al + 3I2 -> 2AlI3") says that 2 mol of Al react with exactly 3 mol of #ce("I2") to make 2 mol of #ce("AlI3"). Any two coefficients can be turned into a conversion factor, and you can flip it if you need to go the other way.

#fig("figures/mole-ratio.svg", [Mole ratios from a balanced equation. Each pair of coefficients gives one stoichiometric factor], width: 92%) <fig4-ratio>

The mole ratio only works with *moles*. You can't put grams into a mole ratio! You always go grams → moles → moles → grams.

Here's why. The coefficients count *particles*, like "2 aluminum atoms for every 3 iodine molecules." Grams don't count particles, because different atoms weigh different amounts. One gram of aluminum and one gram of iodine have a totally different number of atoms in them. A mole is just a counting number, like a dozen, except it's 6.022 × 10#super[23] instead of 12. If a recipe says 2 eggs for every 3 cups of flour, then 2 dozen eggs go with 3 dozen cups. Moles work the exact same way, so the ratio of the coefficients is also the ratio of the moles.

That path is drawn in @fig4-molemap. Whatever the question gives you, convert it to moles first, use the mole ratio to switch substances, and then convert to whatever the question asks for.

#fig("figures/mole-map.svg", [The stoichiometry map. Every problem goes through moles, and the only way to get from substance A to substance B is the mole ratio from the balanced equation], width: 92%) <fig4-molemap>

For the dimensional analysis, I write the conversion factors as fractions multiplied in a row and cross out every unit that cancels. Whatever unit is left at the end should be what the question asked for.

*Ex.* How many moles of #ce("I2") are needed to react with 0.429 mol of Al?

#rxn("2Al(s) + 3I2(s) -> 2AlI3(s)")

*Solution*

+ We have moles of Al and want moles of #ce("I2"), so this is just one step: the mole ratio
+ $ #xq("0.429", "mol Al") times (#q("3", "mol I2"))/(#xq("2", "mol Al")) = #ans[0.644 mol #ce("I2")] $

*Ex.* Let's say I had 5.10 g of #ce("BaCl2"). How many kilograms of AgF would I need to react with all of it?

#rxn("BaCl2(aq) + 2AgF(aq) -> BaF2(s) + 2AgCl(s)")

*Solution*

+ The molar masses are #ce("BaCl2") = 208.23 g/mol and AgF = 126.87 g/mol
+ Go from grams of #ce("BaCl2") → moles of #ce("BaCl2") → moles of AgF → grams of AgF:
  $ #xq("5.10", "g BaCl2") times (#q("1", "mol BaCl2"))/(#xq("208.23", "g BaCl2")) times (#q("2", "mol AgF"))/(#xq("1", "mol BaCl2")) times (#q("126.87", "g AgF"))/(#xq("1", "mol AgF")) = #q("6.21", "g AgF") $
+ Convert to kilograms:
  $ #xq("6.21", "g AgF") times (#q("1", "kg"))/(#xq("1000", "g")) = #ans[0.00621 kg AgF] $

*Ex.* Propane (#ce("C3H8")) burns in a gas grill. How many grams of #ce("CO2") are made when 25.0 g of propane burns?

#rxn("C3H8(g) + 5O2(g) -> 3CO2(g) + 4H2O(l)")

*Solution*

+ The molar masses are #ce("C3H8") = 44.10 g/mol and #ce("CO2") = 44.01 g/mol
+ $ #xq("25.0", "g C3H8") times (#q("1", "mol C3H8"))/(#xq("44.10", "g C3H8")) times (#q("3", "mol CO2"))/(#xq("1", "mol C3H8")) times (#q("44.01", "g CO2"))/(#xq("1", "mol CO2")) = #ans[74.8 g #ce("CO2")] $

That's about three times the mass of the propane. This makes sense, because every propane gives 3 #ce("CO2"), and most of the extra mass is oxygen from the air.

*Ex.* Airbags inflate when sodium azide breaks down. How many moles of #ce("N2") come from 2.88 mol of #ce("NaN3")?

#rxn("2NaN3(s) -> 2Na(s) + 3N2(g)")

*Solution*

$ #xq("2.88", "mol NaN3") times (#q("3", "mol N2"))/(#xq("2", "mol NaN3")) = #ans[4.32 mol #ce("N2")] $

== Reaction Yields

In real life, you almost never have the exact amounts the recipe calls for. One reactant runs out first, and that stops the reaction.

- *Limiting reactant* - the reactant that runs out first. It decides (limits) how much product you can make
- *Excess reactant* - the reactant that's left over when the reaction stops

To understand this better, let's use a concrete example that has nothing to do with chemistry: making sandwiches. As shown in @fig4-sandwich, a sandwich needs 2 slices of bread and 1 slice of cheese. With 10 slices of bread and 3 slices of cheese, I can only make 3 sandwiches, because the cheese runs out first. Cheese is the limiting reactant and bread is in excess (4 slices left over).

#fig("figures/sandwich.svg", [Limiting reactants as a sandwich problem. Whatever ingredient runs out first decides how many sandwiches you can make], width: 92%) <fig4-sandwich>

The same thing happens with molecules. In @fig4-h2cl2, 3 #ce("H2") and 2 #ce("Cl2") are mixed. Each #ce("Cl2") needs one #ce("H2"), so the 2 #ce("Cl2") get used up after making 4 HCl, and 1 #ce("H2") is left over.

#fig("figures/h2-cl2.svg", [Hydrogen and chlorine reacting as particles. Chlorine runs out first (limiting reactant), so one hydrogen molecule is left over], width: 95%) <fig4-h2cl2>

The limiting reactant is *not* just whichever one you have fewer grams (or fewer moles) of. You have to use the mole ratio! Whichever reactant makes *less* product is the limiting reactant.

To find it, convert the grams of both reactants into the grams of one of the products. Make sure to convert both reactants to the *same* product, otherwise the comparison doesn't mean anything.

*Ex.* Let's say I had 7.10 g of #ce("BaCl2") and 5.45 g of AgF. Which reactant is limiting, how much #ce("BaF2") can form, and how much of the excess reactant is left over?

#rxn("BaCl2(aq) + 2AgF(aq) -> BaF2(s) + 2AgCl(s)")

*Solution*

+ The molar masses are #ce("BaCl2") = 208.23 g/mol, AgF = 126.87 g/mol and #ce("BaF2") = 175.32 g/mol (Ba + 2 F, don't forget the second fluorine)
+ We know that for every mole of #ce("BaCl2"), there is one mole of #ce("BaF2"). Use this to get the grams of #ce("BaF2") the #ce("BaCl2") could make:
  $ #xq("7.10", "g BaCl2") times (#q("1", "mol BaCl2"))/(#xq("208.23", "g BaCl2")) times (#q("1", "mol BaF2"))/(#xq("1", "mol BaCl2")) times (#q("175.32", "g BaF2"))/(#xq("1", "mol BaF2")) = #q("5.98", "g BaF2") $
+ Do the same for the grams of AgF. Our mole ratio is 2 mol AgF : 1 mol #ce("BaF2"):
  $ #xq("5.45", "g AgF") times (#q("1", "mol AgF"))/(#xq("126.87", "g AgF")) times (#q("1", "mol BaF2"))/(#xq("2", "mol AgF")) times (#q("175.32", "g BaF2"))/(#xq("1", "mol BaF2")) = #q("3.77", "g BaF2") $
+ AgF makes less, which you can see in @fig4-limiting. That means AgF runs out first and #ce("BaCl2") is in excess:

  #ans[Limiting reactant: AgF] #h(1em) #ans[Theoretical yield: 3.77 g #ce("BaF2")]
+ To find the leftover, figure out how much #ce("BaCl2") actually gets used up by all the AgF:
  $ #xq("5.45", "g AgF") times (#q("1", "mol AgF"))/(#xq("126.87", "g AgF")) times (#q("1", "mol BaCl2"))/(#xq("2", "mol AgF")) times (#q("208.23", "g BaCl2"))/(#xq("1", "mol BaCl2")) = #q("4.47", "g BaCl2 used") $
+ So the amount left over is 7.10 g − 4.47 g = #ans[2.63 g #ce("BaCl2") in excess]

#fig("figures/limiting-bars.svg", [How much barium fluoride each reactant could make by itself. AgF makes less, so it's the limiting reactant], width: 82%) <fig4-limiting>

=== Theoretical, Actual and Percent Yield

- *Theoretical yield* - the most product you could possibly make, calculated from the limiting reactant (what we just did!)
- *Actual yield* - how much product you really get in the lab (you weigh it)
- *Percent yield* - how close the actual yield got to the theoretical yield

$ "percent yield" = "actual yield" / "theoretical yield" times 100% $

Usually the actual yield is less than the theoretical yield. Some product sticks to the glassware, some gets lost while filtering, the reaction might not go all the way, or side reactions use up some of the reactant.

*Ex.* In the #ce("BaCl2") + AgF reaction above, I collected and dried 3.12 g of #ce("BaF2"). What's my percent yield?

*Solution*

+ The theoretical yield (from the limiting reactant) is 3.77 g, and the actual yield is 3.12 g
+ $ "percent yield" = (3.12 #x("g")) / (3.77 #x("g")) times 100% = #ans[82.8%] $

@fig4-yield shows the two yields next to each other.

#fig("figures/yield.svg", [Actual vs. theoretical yield for the barium fluoride example. Actual divided by theoretical, times 100, is the percent yield], width: 82%) <fig4-yield>

If your percent yield comes out *over* 100%, something went wrong. Usually the product is still wet or has impurities mixed in (that extra mass isn't product), or there was a measurement or math mistake.

== Quantitative Chemical Analysis

This section uses stoichiometry to figure out how much of something is in a sample. There are three methods: titration, gravimetric analysis and combustion analysis.

=== Titration

- *Titration* - slowly adding a solution of known concentration to a sample until the reaction is exactly complete, then using the volume you added to calculate how much of the other substance was there
- *Titrant* - the solution of *known* concentration in the buret
- *Analyte* - the solution of *unknown* concentration in the flask (the thing you're analyzing)
- *Equivalence point* - the point where the amount of titrant added is exactly enough to react with all the analyte (the moles match the mole ratio)
- *Indicator* - a dye that changes color around the equivalence point (phenolphthalein goes from colorless to pink)
- *End point* - the point where the indicator actually changes color. A good indicator makes the end point really close to the equivalence point

The setup is shown in @fig4-titsetup. You read the buret before and after, and the difference is the volume of titrant you used.

#fig("figures/titration-setup.svg", [Titration setup. The buret adds the titrant (known concentration) into the flask with the analyte and the indicator], width: 62%) <fig4-titsetup>

Why does this work? At the equivalence point, the moles of titrant you added match the moles of analyte through the mole ratio. You know the titrant's concentration and how many liters you added, so you know its moles. Then the mole ratio gives you the moles of analyte, and that's the number you were looking for.

Molarity is the main tool here:

$ M = "mol solute" / "L solution" $

so $"mol" = M times V$, with $V$ in liters. To go from mL to L, divide by 1000 (35.23 mL = 0.03523 L). Molality, $m = "mol solute" / "kg solvent"$, is a different unit, so don't mix them up!

*Ex.* The end point in a titration of a 50.00 mL sample of HCl was reached by adding 35.23 mL of 0.250 M NaOH. What's the molarity of the HCl?

#rxn("HCl(aq) + NaOH(aq) -> NaCl(aq) + H2O(l)")

*Solution*

+ Get the moles of NaOH from M × V, then use the 1 : 1 mole ratio:
  $ #xq("0.03523", "L NaOH") times (#q("0.250", "mol NaOH"))/(#xq("1", "L NaOH")) times (#q("1", "mol HCl"))/(#xq("1", "mol NaOH")) = #q($8.81 times 10^(-3)$, "mol HCl") $
+ Divide by the volume of the HCl sample:
  $ M_"HCl" = (8.81 times 10^(-3) "mol HCl") / (0.05000 "L") = #ans[0.176 M HCl] $

The titration curve for this exact example is in @fig4-titcurve. The pH stays low while there's still extra HCl, shoots up really fast right at the equivalence point (35.2 mL), and then levels off high once there's extra NaOH. The jump is so steep because right before the equivalence point there's barely any HCl left in the flask. One more drop of NaOH uses up the last of it, and the next drop has nothing to react with, so the pH shoots up by several units. For a strong acid with a strong base, the equivalence point is at pH 7. Phenolphthalein changes color on the steep part, so the end point lines up with it.

#fig("figures/titration-curve.svg", [Calculated titration curve for 50.00 mL of 0.176 M HCl titrated with 0.250 M NaOH. The steep jump is the equivalence point, and the shaded band is where phenolphthalein changes color], width: 82%) <fig4-titcurve>

Titrations don't have to be acid–base. Let's look at a redox titration.

*Ex.* 14.56 mL of 0.135 M #ce("KMnO4") was needed to react with all the oxalate in 50.0 mL of a #ce("Na2C2O4") solution. What's the oxalate concentration?

#rxn("2MnO4^-(aq) + 5C2O4^2-(aq) + 16H^+(aq) -> 2Mn^2+(aq) + 10CO2(g) + 8H2O(l)")

*Solution*

+ Permanganate is the titrant. It's purple, so it acts as its own indicator: the end point is the first lasting pink color. The oxalate gets used up, so we're solving for how much oxalate was in the flask
+ Each #ce("KMnO4") gives one #ce("MnO4^-") and each #ce("Na2C2O4") gives one #ce("C2O4^2-"), so we can use the compound names in the ratio:
  $ #xq("0.01456", "L KMnO4") times (#q("0.135", "mol KMnO4"))/(#xq("1", "L KMnO4")) times (#q("5", "mol Na2C2O4"))/(#xq("2", "mol KMnO4")) = #q($4.91 times 10^(-3)$, "mol Na2C2O4") $
+ Divide by the volume of the oxalate sample:
  $ M = (4.91 times 10^(-3) "mol") / (0.0500 "L") = #ans[0.0983 M #ce("Na2C2O4")] $

=== Gravimetric Analysis

In *gravimetric analysis*, the substance you're measuring gets turned into a precipitate (or some other solid) that you filter, dry and weigh. "Gravimetric" just means measuring by mass.

The steps are shown in @fig4-grav. The only numbers come from the two weighings, and the balanced equation connects them.

Two things make this work. First, the precipitate has to be really insoluble, so basically none of it stays dissolved (#ce("BaSO4") is one of the sulfate exceptions in @tab4-solubility). Second, we add the other reactant in *excess*. That makes sure the substance we're measuring is the limiting reactant, so every bit of it ends up in the solid we weigh.

#fig("figures/gravimetric.svg", [Steps in a gravimetric analysis for the magnesium sulfate example below], width: 95%) <fig4-grav>

*Ex.* A 0.4550 g solid mixture containing #ce("MgSO4") is dissolved and treated with excess #ce("Ba(NO3)2"), giving 0.6168 g of #ce("BaSO4"). What's the percent by mass of #ce("MgSO4") in the mixture?

#rxn("MgSO4(aq) + Ba(NO3)2(aq) -> BaSO4(s) + Mg(NO3)2(aq)")

*Solution*

+ The molar masses are #ce("BaSO4") = 233.43 g/mol and #ce("MgSO4") = 120.37 g/mol
+ $ #xq("0.6168", "g BaSO4") times (#q("1", "mol BaSO4"))/(#xq("233.43", "g BaSO4")) times (#q("1", "mol MgSO4"))/(#xq("1", "mol BaSO4")) times (#q("120.37", "g MgSO4"))/(#xq("1", "mol MgSO4")) = #q("0.3181", "g MgSO4") $
+ $ "percent MgSO"_4 = (0.3181 #x("g")) / (0.4550 #x("g")) times 100% = #ans[69.91% #ce("MgSO4")] $

=== Combustion Analysis

In *combustion analysis*, you burn a sample in excess oxygen and trap the #ce("CO2") and #ce("H2O") that come out. All the carbon ends up in the #ce("CO2") and all the hydrogen ends up in the #ce("H2O"), so weighing them tells you how much C and H were in the sample.

The oxygen is added in excess so the sample burns completely. If some of it only half burned, there'd be carbon that never made it into the #ce("CO2") trap.

The apparatus in @fig4-comb has two traps. Each one is weighed before and after, and the mass it gained is the mass of #ce("H2O") or #ce("CO2") it caught.

#fig("figures/combustion.svg", [Combustion analysis setup. The sample burns in oxygen, and the water and carbon dioxide get caught in separate absorbers that are weighed before and after], width: 95%) <fig4-comb>

*Ex.* Burning 0.00126 g of polyethylene (it contains only C and H) gives 0.00394 g of #ce("CO2") and 0.00161 g of #ce("H2O"). What's the empirical formula?

*Solution*

+ Get the moles of C (one C per #ce("CO2")):
  $ #xq("0.00394", "g CO2") times (#q("1", "mol CO2"))/(#xq("44.01", "g CO2")) times (#q("1", "mol C"))/(#xq("1", "mol CO2")) = #q($8.95 times 10^(-5)$, "mol C") $
+ Get the moles of H (two H per #ce("H2O")):
  $ #xq("0.00161", "g H2O") times (#q("1", "mol H2O"))/(#xq("18.02", "g H2O")) times (#q("2", "mol H"))/(#xq("1", "mol H2O")) = #q($1.79 times 10^(-4)$, "mol H") $
+ Divide both by the smaller one. C = 1 and H = 1.79 × 10#super[−4] / 8.95 × 10#super[−5] = 2.00, so the ratio is 1 C : 2 H and the #ans[empirical formula is #ce("CH2")]
+ Check: 8.95 × 10#super[−5] mol C × 12.01 = 0.00107 g C, and 1.79 × 10#super[−4] mol H × 1.008 = 0.000180 g H. Together that's 0.00125 g, which matches the 0.00126 g sample, so there's no oxygen in it. If the C and H had added up to less than the sample, the missing mass would have been oxygen (we can't measure it directly, because we added oxygen ourselves)

The whole calculation is mapped out in @fig4-combmath.

#fig("figures/combustion-math.svg", [Combustion analysis math. Each product's mass turns into moles of one element, and the mole ratio of the elements gives the empirical formula], width: 92%, placement: none) <fig4-combmath>

#heading(level: 2, numbering: none)[Chapter 4 Summary] <summary4>

The calculations from this chapter:

- *Moles from mass* - $n = m / M$, where $M$ is the molar mass
- *Molarity* - $M = "mol solute" / "L solution"$
- *Moles from a solution* - $n = M times V$, with $V$ in liters
- *Mole ratio* - $"mol B" = "mol A" times ("coef B") / ("coef A")$
- *Percent yield* - $"actual" / "theoretical" times 100%$
- *Percent by mass* - $"mass of part" / "mass of sample" times 100%$

Every problem follows the same path: given amount → moles → (mole ratio) → moles → what's asked. The limiting reactant is the one that makes the *least* product.

The things to *MEMORIZE!!!*

- *Diatomics* - #ce("H2"), #ce("N2"), #ce("O2"), #ce("F2"), #ce("Cl2"), #ce("Br2"), #ce("I2")
- *Strong acids* - HCl, HBr, HI, #ce("HNO3"), #ce("HClO4"), #ce("H2SO4")
- *Strong bases* - Group 1 hydroxides, #ce("Ca(OH)2"), #ce("Sr(OH)2"), #ce("Ba(OH)2")
- *Always soluble* - Group 1, #ce("NH4^+"), nitrates and acetates (@tab4-solubility has the rest)
- *Oxidation numbers* - an element is 0, F is −1, O is usually −2, H is +1 (−1 with metals), and everything adds up to the charge
- *OIL RIG* - oxidation is loss, reduction is gain
