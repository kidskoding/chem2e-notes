#import "/template.typ": *

#show: notes.with(chapter: 4, title: "Stoichiometry of Chemical Reactions")

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%) = figure(image(path, width: width), caption: caption)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]

This chapter is all about chemical reactions: how to write them down, how to sort them into types, and how to use a balanced equation to figure out how much stuff reacts and how much stuff you get. The math part (stoichiometry) is basically a recipe problem, so if you can scale a cookie recipe you can do this chapter.

#section("4.1", "Writing and Balancing Chemical Equations")

#term("Chemical equation")[a way to show a chemical reaction using formulas instead of words. The stuff on the left reacts and turns into the stuff on the right.]

#term("Reactants")[the substances you start with (left side of the arrow).]

#term("Products")[the substances that get made (right side of the arrow).]

#term("Coefficient")[the big number in front of a formula. It tells you how many units (atoms, molecules or formula units) of that substance react or get made. A coefficient of 1 is never written.]

#term("Subscript")[the small number inside a formula. It tells you how many atoms are in *one* unit of that substance.]

In @fig-anatomy I labeled every part of the equation for burning methane (natural gas). The physical state goes in parentheses after each formula: (s) solid, (l) liquid, (g) gas and (aq) dissolved in water ("aqueous").

#fig("figures/anatomy.svg", [Parts of a chemical equation, using methane burning in oxygen. Coefficients (orange) count units, subscripts count atoms inside one unit, and the state symbol says what phase each substance is in.], width: 92%) <fig-anatomy>

#warn[Coefficients and subscripts are NOT the same thing. If you change a subscript you change what the substance is (#ce("H2O") is water, #ce("H2O2") is hydrogen peroxide). When you balance, you are only allowed to change coefficients.]

#subhead[Balancing equations]

#term("Balanced equation")[an equation with the same number of each kind of atom on both sides. This has to be true because of the law of conservation of matter: atoms don't get created or destroyed in a reaction, they just get rearranged.]

As shown in @fig-methane, one #ce("CH4") and two #ce("O2") on the left give one #ce("CO2") and two #ce("H2O") on the right, and the atom count is the same on both sides (1 C, 4 H, 4 O).

#fig("figures/methane-particles.svg", [Methane combustion drawn as particles. Counting each kind of atom on both sides shows the equation is balanced.], width: 92%) <fig-methane>

Steps I use to balance:
+ Write the correct formulas for every reactant and product (don't touch these again).
+ Count the atoms of each element on both sides. A table like the one in @fig-ethane-tally makes this easy.
+ Change coefficients one element at a time. Save elements that show up by themselves (like #ce("O2")) for last.
+ If you end up with a fraction, multiply *everything* by the denominator so all the coefficients are whole numbers.
+ Recount everything at the end to check.

#example(title: "Balance the combustion of ethane:")[
  #rxn("C2H6(g) + O2(g) -> CO2(g) + H2O(g)")
][
  + Carbon first. There are 2 C on the left, so put a 2 in front of #ce("CO2").
  + Hydrogen next. There are 6 H on the left, so put a 3 in front of #ce("H2O") (3 × 2 = 6).
  + Oxygen last. The right side now has (2 × 2) + (3 × 1) = 7 O atoms, so I need 7/2 #ce("O2") on the left.
  + A fraction isn't allowed in the final answer, so I multiply every coefficient by 2:
    #rxn("2C2H6(g) + 7O2(g) -> 4CO2(g) + 6H2O(g)")
  + Recount (@fig-ethane-tally): C 4 = 4, H 12 = 12, O 14 = 14. #ans[Balanced!]
]

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: center,
    [Element], [Left side], [Right side], [Balanced?],
    [C], [2 × 2 = 4], [4 × 1 = 4], [yes],
    [H], [2 × 6 = 12], [6 × 2 = 12], [yes],
    [O], [7 × 2 = 14], [(4 × 2) + (6 × 1) = 14], [yes],
  ),
  kind: image,
  caption: [Atom tally for #ce("2C2H6 + 7O2 -> 4CO2 + 6H2O"). Every row has to match before the equation counts as balanced.],
) <fig-ethane-tally>

Another quick one from my old notes: magnesium burning in air. Magnesium reacts with oxygen *molecules* (#ce("O2"), since oxygen is diatomic), not with loose O atoms:
#rxn("2Mg(s) + O2(g) -> 2MgO(s)")

#side[
  #subhead[Physical vs. chemical change]
  - Physical change: the substance stays the same substance (melting ice, dissolving sugar, cutting paper).
  - Chemical change: new substances form. Signs: a color change (like iron rusting from gray to reddish brown), gas bubbles, a precipitate, light, or heat given off or taken in.
][
  *Diatomic elements* (they come in pairs when they're by themselves):

  #ce("H2"), #ce("N2"), #ce("O2"), #ce("F2"), #ce("Cl2"), #ce("Br2"), #ce("I2")

  #shout[MEMORIZE THEM!!!]
]

#subhead[Equations for ionic reactions]

When ionic compounds are dissolved in water, they split up into their ions. So there are three ways to write the same reaction:

#term("Molecular equation")[every substance written as a full formula, even the ones that are really split into ions.]
#term("Complete ionic equation")[every dissolved strong electrolyte (soluble ionic compounds, strong acids, strong bases) written as its separate ions. Solids, liquids, gases and weak electrolytes stay together.]
#term("Spectator ions")[ions that show up exactly the same on both sides. They don't participate in the reaction. Instead, they're just watching the reaction happen.]
#term("Net ionic equation")[the complete ionic equation with the spectator ions crossed out. It shows only what actually reacts.]

#example(title: "Write the molecular, complete ionic and net ionic equations when calcium chloride and silver nitrate solutions are mixed.")[][
  + Molecular equation (the ions swap partners, and silver chloride is insoluble):
    #rxn("CaCl2(aq) + 2AgNO3(aq) -> Ca(NO3)2(aq) + 2AgCl(s)")
  + Complete ionic equation (split up everything that's (aq)):
    #rxn("Ca^2+(aq) + 2Cl^-(aq) + 2Ag^+(aq) + 2NO3^-(aq) -> Ca^2+(aq) + 2NO3^-(aq) + 2AgCl(s)")
  + Cross out the spectators, #ce("Ca^2+") and #ce("NO3^-"):
    #align(center)[#x("Ca^2+(aq)") + #ce("2Cl^-(aq)") + #ce("2Ag^+(aq)") + #x("2NO3^-(aq)") #sym.arrow.r.long #x("Ca^2+(aq)") + #x("2NO3^-(aq)") + #ce("2AgCl(s)")]
  + What's left is #ce("2Ag^+ + 2Cl^- -> 2AgCl") and every coefficient divides by 2, so the net ionic equation is
    #align(center, ans(ce("Ag^+(aq) + Cl^-(aq) -> AgCl(s)")))
]

In @fig-ionic you can see what this looks like in the beaker. The #ce("Ca^2+") and #ce("NO3^-") ions are still floating around after mixing, and the only thing that changed is that #ce("Ag^+") and #ce("Cl^-") found each other and dropped out as a solid.

#fig("figures/ionic-beakers.svg", [Mixing calcium chloride and silver nitrate solutions. Silver chloride falls out as a solid while calcium and nitrate ions stay dissolved as spectators.], width: 95%) <fig-ionic>

#example(title: "Chlorine gas bubbled into sodium hydroxide makes bleach. Write the net ionic equation.")[
  #rxn("2NaOH(aq) + Cl2(g) -> NaCl(aq) + NaClO(aq) + H2O(l)")
][
  + Split up the strong electrolytes (NaOH, NaCl, NaClO). #ce("Cl2") is a gas and #ce("H2O") is a liquid, so they stay together:
    #rxn("2Na^+ + 2OH^- + Cl2(g) -> Na^+ + Cl^- + Na^+ + ClO^- + H2O(l)")
  + The two #ce("Na^+") are spectators. Cross them out:
    #align(center, ans(ce("Cl2(g) + 2OH^-(aq) -> Cl^-(aq) + ClO^-(aq) + H2O(l)")))
]

#warn[Make sure the net ionic equation is balanced for atoms AND for charge. Here the left side is 2(−1) = −2 and the right side is (−1) + (−1) = −2.]

#section("4.2", "Classifying Chemical Reactions")

There are a ton of reactions, so it helps to sort them. This chapter uses three big types, shown in @fig-types: precipitation, acid–base and oxidation–reduction (redox).

#fig("figures/reaction-types.svg", [The three main reaction types in this chapter, what happens in each, and an example net ionic equation for each one.], width: 95%) <fig-types>

#subhead[Precipitation reactions]

#term("Precipitation reaction")[two solutions are mixed and an insoluble solid comes out of the solution.]
#term("Precipitate")[the insoluble solid that forms.]
#term("Solubility")[the most of a substance that can dissolve in a given amount of solvent.]
#term("Soluble / insoluble")[soluble means a lot dissolves; insoluble means barely any dissolves. ("Insoluble" doesn't literally mean zero, just very little.)]

To predict if a precipitate forms you need the solubility rules in @fig-solubility. Make sure to watch the chlorides/bromides/iodides (they're soluble *except* with #ce("Ag^+"), #ce("Hg2^2+") and #ce("Pb^2+")), and remember that every nitrate is soluble.

#figure(
  table(
    columns: (1fr, 1.25fr),
    align: (left, left),
    table.cell(colspan: 2, fill: accent-soft)[Soluble compounds contain...],
    [Group 1 ions (#ce("Li^+"), #ce("Na^+"), #ce("K^+"), ...) and #ce("NH4^+")], [no exceptions],
    [nitrate #ce("NO3^-"), acetate #ce("CH3COO^-"), hydrogen carbonate #ce("HCO3^-"), chlorate #ce("ClO3^-")], [no exceptions],
    [chloride #ce("Cl^-"), bromide #ce("Br^-"), iodide #ce("I^-")], [except with #ce("Ag^+"), #ce("Hg2^2+"), #ce("Pb^2+")],
    [fluoride #ce("F^-")], [except with Group 2 ions, #ce("Pb^2+"), #ce("Fe^3+")],
    [sulfate #ce("SO4^2-")], [except with #ce("Ag^+"), #ce("Ba^2+"), #ce("Ca^2+"), #ce("Hg2^2+"), #ce("Pb^2+"), #ce("Sr^2+")],
    table.cell(colspan: 2, fill: warn-soft)[Insoluble compounds contain...],
    [carbonate #ce("CO3^2-"), chromate #ce("CrO4^2-"), phosphate #ce("PO4^3-"), sulfide #ce("S^2-")], [except with Group 1 ions and #ce("NH4^+")],
    [hydroxide #ce("OH^-")], [except with Group 1 ions and #ce("Ba^2+")],
  ),
  kind: image,
  caption: [Solubility rules for ionic compounds in water (from Chemistry 2e). Soluble compounds stay as ions in solution; insoluble ones come out as a precipitate.],
) <fig-solubility>

The steps for a "does it precipitate?" problem are in @fig-precip-flow: swap the partners, then check both new compounds against the table.

#fig("figures/precip-flow.svg", [How to decide whether mixing two ionic solutions makes a precipitate.], width: 88%) <fig-precip-flow>

#example(title: "What happens when potassium iodide and lead(II) nitrate solutions are mixed?")[][
  + Swap partners: #ce("Pb^2+") with #ce("I^-") gives #ce("PbI2"), and #ce("K^+") with #ce("NO3^-") gives #ce("KNO3").
  + Check the table (@fig-solubility). #ce("KNO3") is soluble (Group 1 and nitrate). #ce("PbI2") is an iodide with #ce("Pb^2+"), which is one of the exceptions, so it's insoluble.
  + Molecular: #ce("Pb(NO3)2(aq) + 2KI(aq) -> PbI2(s) + 2KNO3(aq)")
  + Net ionic (#ce("K^+") and #ce("NO3^-") are spectators):
    #align(center, ans(ce("Pb^2+(aq) + 2I^-(aq) -> PbI2(s)")))
]

#subhead[Acid–base reactions]

#term("Acid–base reaction")[a reaction where a hydrogen ion (#ce("H^+")) gets transferred from one thing to another.]
#term("Acid")[a substance that donates #ce("H^+") (in water, it makes hydronium, #ce("H3O^+")).]
#term("Base")[a substance that accepts #ce("H^+") (in water, it makes hydroxide, #ce("OH^-")).]
#term("Strong acid / strong base")[breaks apart (ionizes) completely in water, so it's a strong electrolyte.]
#term("Weak acid / weak base")[only partly ionizes in water, so most of it stays as the original molecule (weak electrolyte). We use a double arrow for these because the reaction goes both ways.]

Strong acid in water (single arrow, it goes all the way):
#rxn("HCl(aq) + H2O(l) -> H3O^+(aq) + Cl^-(aq)")
Weak acid in water (double arrow):
#rxn("HF(aq) + H2O(l) <=> H3O^+(aq) + F^-(aq)")
Weak base in water (ammonia grabs an #ce("H^+") from water):
#rxn("NH3(aq) + H2O(l) <=> NH4^+(aq) + OH^-(aq)")

#side[
  #term("Conjugate acid–base pair")[two species that differ by just one #ce("H^+"). In the HCl reaction above, #ce("HCl") and #ce("Cl^-") are a pair (#ce("Cl^-") is the conjugate base of HCl), and #ce("H2O") and #ce("H3O^+") are a pair. The #ce("Na^+") in a salt like NaCl is just a spectator, it isn't part of the pair.]
][
  *Strong acids* (6):

  HCl, HBr, HI, #ce("HNO3"), #ce("HClO4"), #ce("H2SO4")

  (some lists also add chloric acid, #ce("HClO3"))

  *Strong bases:* Group 1 hydroxides (NaOH, KOH, ...) and the heavier Group 2 ones like #ce("Ca(OH)2") and #ce("Ba(OH)2").

  #shout[MEMORIZE THEM!!!]
]

#term("Neutralization reaction")[acid + base → salt + water. The #ce("H^+") from the acid and the #ce("OH^-") from the base make water.]
#term("Salt")[an ionic compound made of the cation from the base and the anion from the acid.]

#rxn("HCl(aq) + NaOH(aq) -> NaCl(aq) + H2O(l)")

This one uses a single arrow because a strong acid plus a strong base goes to completion. In @fig-neutral you can see the only real change: the #ce("H^+") jumps from hydronium onto hydroxide and makes two waters, while #ce("Na^+") and #ce("Cl^-") are spectators. So the net ionic equation for *any* strong acid + strong base is
#rxn("H3O^+(aq) + OH^-(aq) -> 2H2O(l)")

#fig("figures/neutralization.svg", [Neutralization of HCl by NaOH. Hydroxide accepts an #ce("H^+") from hydronium to give water; sodium and chloride ions are spectators.], width: 95%) <fig-neutral>

#example(title: "Write the balanced molecular equation for barium hydroxide reacting with nitric acid.")[][
  + Acid + base → salt + water. The salt is #ce("Ba^2+") with #ce("NO3^-"), which is #ce("Ba(NO3)2").
  + #ce("Ba(OH)2") has 2 #ce("OH^-"), so it needs 2 #ce("HNO3") and makes 2 waters:
    #align(center, ans(ce("Ba(OH)2(aq) + 2HNO3(aq) -> Ba(NO3)2(aq) + 2H2O(l)")))
]

#subhead[Oxidation–reduction (redox) reactions]

#term("Oxidation")[losing electrons. The oxidation number goes *up*.]
#term("Reduction")[gaining electrons. The oxidation number goes *down* (it's "reduced").]
#term("Oxidizing agent")[the thing that causes something else to be oxidized. It gets reduced itself.]
#term("Reducing agent")[the thing that causes something else to be reduced. It gets oxidized itself.]

#align(center, block(stroke: 1pt + ink, inset: 8pt, radius: 2pt)[*OIL RIG*: Oxidation Is Loss, Reduction Is Gain (of electrons)])

#term("Oxidation number")[an imaginary "charge" an atom would have if all its bonds were completely ionic. It's a bookkeeping tool to keep track of where electrons go.]

Rules for assigning oxidation numbers (go in this order):
+ An atom in an element by itself is 0 (Na, #ce("O2"), #ce("Cl2"), #ce("S8") are all 0).
+ A monatomic ion is its charge (#ce("Na^+") is +1, #ce("S^2-") is −2).
+ Hydrogen is +1 with nonmetals and −1 with metals (like in NaH).
+ Oxygen is usually −2 (exceptions: −1 in peroxides like #ce("H2O2"), and positive when it's with fluorine).
+ Fluorine is always −1. The other halogens are −1 unless they're bonded to oxygen or to a lighter halogen.
+ All the oxidation numbers add up to the overall charge (0 for a neutral compound, the ion's charge for a polyatomic ion).

#example(title: [Find the oxidation number of sulfur in (a) #ce("H2S"), (b) #ce("SO3^2-"), (c) #ce("Na2SO4").])[][
  + #ce("H2S"): each H is +1, the total is 0. #h(0.3em) $2(+1) + S = 0$ #h(0.5em) so #ans[S = −2]
  + #ce("SO3^2-"): each O is −2, the total is −2. #h(0.3em) $S + 3(-2) = -2$ #h(0.5em) so #ans[S = +4]
  + #ce("Na2SO4"): Na is +1, O is −2, the total is 0. #h(0.3em) $2(+1) + S + 4(-2) = 0$ #h(0.5em) so #ans[S = +6]
]

Now let's use oxidation numbers on iron rusting:
#rxn("4Fe(s) + 3O2(g) -> 2Fe2O3(s)")
Iron starts at 0 (element) and ends at +3 in #ce("Fe2O3"). Oxygen starts at 0 and ends at −2. As shown in @fig-oxline, iron went *up*, so iron is oxidized (it's the reducing agent), and oxygen went *down*, so oxygen is reduced (it's the oxidizing agent).

#fig("figures/oxnum-line.svg", [Oxidation numbers for iron rusting on a number line. Iron goes up from 0 to +3 (oxidized); oxygen goes down from 0 to −2 (reduced).], width: 85%) <fig-oxline>

Some redox reactions with their own names:
- *Combustion:* something reacts quickly with #ce("O2") and gives off heat and light, like #ce("CH4 + 2O2 -> CO2 + 2H2O") (carbon goes from −4 to +4).
- *Single displacement:* an element kicks another element out of a compound, like #ce("Zn(s) + Cu^2+(aq) -> Zn^2+(aq) + Cu(s)").
- *Disproportionation:* the same element is both oxidized and reduced, like #ce("2H2O2(aq) -> 2H2O(l) + O2(g)") (O goes from −1 to −2 and to 0).

#subhead[Balancing redox reactions: the half-reaction method]

#term("Half-reaction")[the oxidation part or the reduction part of a redox reaction written by itself, with the electrons shown.]

For example, to turn #ce("Co^3+") into #ce("Co^2+") it has to *gain* one electron, so the electron goes on the left:
#rxn("Co^3+(aq) + e^- -> Co^2+(aq)")
A half-reaction is balanced when both the atoms AND the total charge are the same on both sides (here +3 − 1 = +2 on the left and +2 on the right). The charge doesn't have to be zero, it just has to match.

The full method is in @fig-halfrxn.

#figure(
  block(width: 96%, stroke: 0.8pt + accent, radius: 4pt, inset: 10pt)[
    #set text(size: 9.5pt)
    #set align(left)
    #grid(
      columns: (1fr, 1fr), column-gutter: 14pt, row-gutter: 6pt,
      [*1)* Write the two half-reactions (oxidation and reduction).],
      [*6)* Multiply each half-reaction so both have the same number of electrons.],
      [*2)* Balance every element except O and H.],
      [*7)* Add the half-reactions together and cancel the electrons.],
      [*3)* Balance O by adding #ce("H2O").],
      [*8)* Cancel anything else that shows up on both sides (#ce("H2O"), #ce("H^+")).],
      [*4)* Balance H by adding #ce("H^+").],
      [*9)* Check atoms and charge one more time.],
      [*5)* Balance charge by adding electrons (#ce("e^-")).],
      [#text(fill: warn-line)[*Basic solution:* after step 8, add #ce("OH^-") to *both* sides, one for every #ce("H^+"). Combine #ce("H^+ + OH^-") into #ce("H2O") and cancel extra water.]],
    )
  ],
  kind: image,
  caption: [The half-reaction method for balancing redox equations in acidic solution, with the extra step for basic solution.],
) <fig-halfrxn>

#example(title: "Balance in acidic solution:")[
  #rxn("Cu(s) + NO3^-(aq) -> Cu^2+(aq) + NO(g)")
][
  + Oxidation: #ce("Cu -> Cu^2+ + 2e^-") (Cu goes from 0 to +2)
  + Reduction: N goes from +5 to +2. Balance O with water, H with #ce("H^+"), then charge with electrons:
    #rxn("NO3^- + 4H^+ + 3e^- -> NO + 2H2O")
    Charge check: −1 + 4 − 3 = 0 on the left and 0 on the right.
  + Make the electrons match (6 each): multiply the oxidation by 3 and the reduction by 2.
    #rxn("3Cu -> 3Cu^2+ + 6e^-")
    #rxn("2NO3^- + 8H^+ + 6e^- -> 2NO + 4H2O")
  + Add them and cancel the 6 electrons:
    #align(center, ans(ce("3Cu(s) + 2NO3^-(aq) + 8H^+(aq) -> 3Cu^2+(aq) + 2NO(g) + 4H2O(l)")))
  + Check: charge is −2 + 8 = +6 on the left and +6 on the right. Atoms match too.
]

#example(title: "Balance in basic solution:")[
  #rxn("MnO4^-(aq) + I^-(aq) -> MnO2(s) + I2(s)")
][
  + Oxidation: #ce("2I^- -> I2 + 2e^-")
  + Reduction (balance like it's acidic first): #ce("MnO4^- + 4H^+ + 3e^- -> MnO2 + 2H2O")
  + Electrons: 2 and 3, so multiply the oxidation by 3 and the reduction by 2 (6 electrons each), then add:
    #rxn("2MnO4^- + 8H^+ + 6I^- -> 2MnO2 + 4H2O + 3I2")
  + It's basic, so add 8 #ce("OH^-") to both sides. On the left, #ce("8H^+ + 8OH^-") becomes #ce("8H2O"):
    #rxn("2MnO4^- + 8H2O + 6I^- -> 2MnO2 + 4H2O + 3I2 + 8OH^-")
  + Cancel 4 waters from each side:
    #align(center, ans(ce("2MnO4^-(aq) + 6I^-(aq) + 4H2O(l) -> 2MnO2(s) + 3I2(s) + 8OH^-(aq)")))
  + Check: charge is −2 − 6 = −8 on both sides. (In basic form, the reduction half by itself is #ce("MnO4^- + 2H2O + 3e^- -> MnO2 + 4OH^-"). Don't forget the 4 #ce("OH^-") on that one.)
]

#section("4.3", "Reaction Stoichiometry")

#term("Stoichiometry")[using the balanced equation to figure out the amounts of reactants and products (how much reacts, how much gets made).]
#term("Stoichiometric factor")[a ratio made from the coefficients of a balanced equation, like 3 mol #ce("I2") / 2 mol Al. It's how you convert moles of one substance into moles of another.]

The coefficients in a balanced equation work like a recipe, but in *moles*. In @fig-ratio the equation #ce("2Al + 3I2 -> 2AlI3") says that 2 mol of Al react with exactly 3 mol of #ce("I2") to make 2 mol of #ce("AlI3"). Any two coefficients can be turned into a conversion factor (and flipped if you need the other way).

#fig("figures/mole-ratio.svg", [A balanced equation read as a mole recipe. Every pair of coefficients gives a stoichiometric factor.], width: 92%) <fig-ratio>

#warn[The mole ratio only works with MOLES. You can't put grams into a mole ratio. You always go grams → moles → moles → grams.]

That path is drawn in @fig-molemap. Whatever the question gives you, convert it to moles first, use the mole ratio to switch substances, and then convert to whatever the question asks for.

#fig("figures/mole-map.svg", [The stoichiometry map. Every problem goes through moles, and the mole ratio from the balanced equation is the only bridge between substance A and substance B.], width: 92%) <fig-molemap>

For the dimensional analysis, I write the conversion factors as fractions multiplied in a row and cross out every unit that cancels. Whatever unit is left at the end should be what the question asked for.

#example(title: [How many moles of #ce("I2") are needed to react with 0.429 mol of Al?])[
  #rxn("2Al(s) + 3I2(s) -> 2AlI3(s)")
][
  + I have moles of Al and want moles of #ce("I2"), so this is one step: the mole ratio.
  + $ #xq("0.429", "mol Al") times (#q("3", "mol I2"))/(#xq("2", "mol Al")) = #ans[0.644 mol #ce("I2")] $
]

#example(title: [Let's say I had 5.10 g of #ce("BaCl2"). How many kilograms of AgF would I need to react with all of it?])[
  #rxn("BaCl2(aq) + 2AgF(aq) -> BaF2(s) + 2AgCl(s)")
][
  + Molar masses: #ce("BaCl2") = 208.23 g/mol and AgF = 126.87 g/mol.
  + Grams of #ce("BaCl2") → moles of #ce("BaCl2") → moles of AgF → grams of AgF → kg:
    $ #xq("5.10", "g BaCl2") times (#q("1", "mol BaCl2"))/(#xq("208.23", "g BaCl2")) times (#q("2", "mol AgF"))/(#xq("1", "mol BaCl2")) times (#q("126.87", "g AgF"))/(#xq("1", "mol AgF")) = #q("6.21", "g AgF") $
  + Convert to kilograms:
    $ #xq("6.21", "g AgF") times (#q("1", "kg"))/(#xq("1000", "g")) = #ans[0.00621 kg AgF] $
]

#example(title: [Propane (#ce("C3H8")) burns in a gas grill. How many grams of #ce("CO2") are made when 25.0 g of propane burns?])[
  #rxn("C3H8(g) + 5O2(g) -> 3CO2(g) + 4H2O(l)")
][
  + Molar masses: #ce("C3H8") = 44.10 g/mol and #ce("CO2") = 44.01 g/mol.
  + $ #xq("25.0", "g C3H8") times (#q("1", "mol C3H8"))/(#xq("44.10", "g C3H8")) times (#q("3", "mol CO2"))/(#xq("1", "mol C3H8")) times (#q("44.01", "g CO2"))/(#xq("1", "mol CO2")) = #ans[74.8 g #ce("CO2")] $
  + (That's about three times the mass of the propane, which makes sense because every propane gives 3 #ce("CO2"), and most of the extra mass is the oxygen from the air.)
]

#example(title: [Airbags inflate when sodium azide breaks down. How many moles of #ce("N2") come from 2.88 mol of #ce("NaN3")?])[
  #rxn("2NaN3(s) -> 2Na(s) + 3N2(g)")
][
  + $ #xq("2.88", "mol NaN3") times (#q("3", "mol N2"))/(#xq("2", "mol NaN3")) = #ans[4.32 mol #ce("N2")] $
]

#section("4.4", "Reaction Yields")

In real life you almost never have the exact amounts the recipe calls for. One reactant runs out first and that stops the reaction.

#term("Limiting reactant")[the reactant that runs out first. It decides (limits) how much product you can make.]
#term("Excess reactant")[the reactant that's left over when the reaction stops.]

The sandwich example in @fig-sandwich is an easy way to think about this. A sandwich needs 2 slices of bread and 1 slice of cheese. With 10 bread and 3 cheese I can only make 3 sandwiches, because the cheese runs out first. Cheese is limiting and bread is in excess (4 slices left).

#fig("figures/sandwich.svg", [The sandwich analogy for limiting reactants. The ingredient that runs out first sets how many sandwiches you can make.], width: 92%) <fig-sandwich>

The same thing happens with molecules. In @fig-h2cl2, 3 #ce("H2") and 2 #ce("Cl2") are mixed. Each #ce("Cl2") needs one #ce("H2"), so the 2 #ce("Cl2") get used up after making 4 HCl, and 1 #ce("H2") is left over.

#fig("figures/h2-cl2.svg", [Hydrogen and chlorine reacting at the particle level. Chlorine is the limiting reactant and one hydrogen molecule is left in excess.], width: 95%) <fig-h2cl2>

#warn[The limiting reactant is NOT just whichever one you have fewer grams (or fewer moles) of. You have to use the mole ratio. Whichever reactant makes LESS product is the limiting reactant.]

To find the limiting reactant, convert the grams of both reactants into the grams of one of the products. To do this, it is vital to have a balanced equation and a mole ratio.

#warn[Make sure to convert both reactants to the same product (choose one product to convert to for both). If you don't do this, then it will mess up the calculations.]

#subhead[Applying Stoichiometry Example]

#example(title: [Analyze the chemical equation below. If 7.10 g of #ce("BaCl2") is mixed with 5.45 g of AgF, which reactant is limiting, how much #ce("BaF2") can form, and how much of the excess reactant is left over?])[
  #rxn("BaCl2(aq) + 2AgF(aq) -> BaF2(s) + 2AgCl(s)")
][
  + Molar masses: #ce("BaCl2") = 208.23 g/mol, AgF = 126.87 g/mol, #ce("BaF2") = 175.32 g/mol (Ba + 2 F, don't forget the second fluorine).
  + How much #ce("BaF2") could the #ce("BaCl2") make?
    $ #xq("7.10", "g BaCl2") times (#q("1", "mol BaCl2"))/(#xq("208.23", "g BaCl2")) times (#q("1", "mol BaF2"))/(#xq("1", "mol BaCl2")) times (#q("175.32", "g BaF2"))/(#xq("1", "mol BaF2")) = #q("5.98", "g BaF2") $
  + How much #ce("BaF2") could the AgF make?
    $ #xq("5.45", "g AgF") times (#q("1", "mol AgF"))/(#xq("126.87", "g AgF")) times (#q("1", "mol BaF2"))/(#xq("2", "mol AgF")) times (#q("175.32", "g BaF2"))/(#xq("1", "mol BaF2")) = #q("3.77", "g BaF2") $
  + AgF makes less (compare the bars in @fig-limiting), so AgF runs out first and #ce("BaCl2") is in excess.

    #ans[Limiting reactant: AgF] #h(1em) #ans[Theoretical yield: 3.77 g #ce("BaF2")]
  + How much #ce("BaCl2") actually gets used up by all the AgF?
    $ #xq("5.45", "g AgF") times (#q("1", "mol AgF"))/(#xq("126.87", "g AgF")) times (#q("1", "mol BaCl2"))/(#xq("2", "mol AgF")) times (#q("208.23", "g BaCl2"))/(#xq("1", "mol BaCl2")) = #q("4.47", "g BaCl2 used") $
  + Left over: 7.10 g − 4.47 g = #ans[2.63 g #ce("BaCl2") in excess]
]

#fig("figures/limiting-bars.svg", [How much barium fluoride each reactant could make on its own. The reactant that makes less product (AgF) is the limiting reactant.], width: 82%) <fig-limiting>

#subhead[Theoretical, actual and percent yield]

#term("Theoretical yield")[the most product you could possibly make, calculated from the limiting reactant (what we just did).]
#term("Actual yield")[how much product you really get in the lab (you weigh it).]
#term("Percent yield")[how close the actual yield got to the theoretical yield.]

$ "percent yield" = "actual yield" / "theoretical yield" times 100% $

Usually the actual yield is less than the theoretical yield. Some product sticks to the glassware, some gets lost while filtering, the reaction might not go all the way, or side reactions use up some reactant.

#example(title: [In the #ce("BaCl2") + AgF reaction above, I collected and dried 3.12 g of #ce("BaF2"). What's my percent yield?])[][
  + Theoretical yield (from the limiting reactant) = 3.77 g. Actual yield = 3.12 g.
  + $ "percent yield" = (3.12 #x("g")) / (3.77 #x("g")) times 100% = #ans[82.8%] $
]

@fig-yield shows the two yields next to each other.

#fig("figures/yield.svg", [Actual yield compared with theoretical yield for the barium fluoride example. The ratio of the two bars is the percent yield.], width: 82%) <fig-yield>

#warn[If your percent yield comes out OVER 100%, something went wrong. Usually the product is still wet or has impurities mixed in (that extra mass isn't product), or there was a measurement or math mistake.]

#section("4.5", "Quantitative Chemical Analysis")

This section uses stoichiometry to figure out how much of something is in a sample. Three methods: titration, gravimetric analysis and combustion analysis.

#subhead[Titration]

#term("Titration")[slowly adding a solution of known concentration to a sample until the reaction is exactly complete, then using the volume you added to calculate how much of the other substance was there.]
#term("Titrant")[the solution of KNOWN concentration in the buret.]
#term("Analyte")[the solution of UNKNOWN concentration in the flask (the thing you're analyzing).]
#term("Equivalence point")[the point where the amount of titrant added is exactly enough to react with all the analyte (moles match the mole ratio).]
#term("Indicator")[a dye that changes color around the equivalence point (phenolphthalein goes from colorless to pink).]
#term("End point")[the point where the indicator actually changes color. A good indicator makes the end point really close to the equivalence point.]

The setup is in @fig-titsetup. You read the buret before and after, and the difference is the volume of titrant you used.

#fig("figures/titration-setup.svg", [Titration setup. The buret delivers titrant of known concentration into the flask holding the analyte and indicator.], width: 62%) <fig-titsetup>

#side[
  Molarity is the main tool here:
  $ M = "mol solute" / "L solution" $
  so $"mol" = M times V$ (with V in liters).

  (Molality, $m = "mol solute" / "kg solvent"$, is a different unit. Don't mix them up.)
][
  *mL → L*

  divide by 1000

  35.23 mL = 0.03523 L
]

#example(title: "The end point in a titration of a 50.00 mL sample of HCl was reached by adding 35.23 mL of 0.250 M NaOH. What's the molarity of the HCl?")[
  #rxn("HCl(aq) + NaOH(aq) -> NaCl(aq) + H2O(l)")
][
  + Moles of NaOH from M × V, then the mole ratio (1 : 1), then divide by the HCl volume:
    $ #xq("0.03523", "L NaOH") times (#q("0.250", "mol NaOH"))/(#xq("1", "L NaOH")) times (#q("1", "mol HCl"))/(#xq("1", "mol NaOH")) = #q($8.81 times 10^(-3)$, "mol HCl") $
  + $ M_"HCl" = (8.81 times 10^(-3) "mol HCl") / (0.05000 "L") = #ans[0.176 M HCl] $
]

The titration curve for this exact example is in @fig-titcurve. The pH stays low while there's still extra HCl, shoots up really fast right at the equivalence point (35.2 mL), and then levels off high once there's extra NaOH. For a strong acid with a strong base the equivalence point is at pH 7, and phenolphthalein changes color on the steep part, so the end point lines up with it.

#fig("figures/titration-curve.svg", [Calculated titration curve for 50.00 mL of 0.176 M HCl titrated with 0.250 M NaOH. The steep jump marks the equivalence point, and the shaded band is where phenolphthalein changes color.], width: 82%) <fig-titcurve>

#example(title: [A redox titration: 14.56 mL of 0.135 M #ce("KMnO4") was needed to react with all the oxalate in 50.0 mL of a #ce("Na2C2O4") solution. What's the oxalate concentration?])[
  #rxn("2MnO4^-(aq) + 5C2O4^2-(aq) + 16H^+(aq) -> 2Mn^2+(aq) + 10CO2(g) + 8H2O(l)")
][
  + Permanganate is the titrant (purple, so it acts as its own indicator: the end point is the first lasting pink color). The oxalate gets used up, so I'm solving for how much oxalate was in the flask.
  + Each #ce("KMnO4") gives one #ce("MnO4^-") and each #ce("Na2C2O4") gives one #ce("C2O4^2-"), so I can use the compound names in the ratio:
    $ #xq("0.01456", "L KMnO4") times (#q("0.135", "mol KMnO4"))/(#xq("1", "L KMnO4")) times (#q("5", "mol Na2C2O4"))/(#xq("2", "mol KMnO4")) = #q($4.91 times 10^(-3)$, "mol Na2C2O4") $
  + $ M = (4.91 times 10^(-3) "mol") / (0.0500 "L") = #ans[0.0983 M #ce("Na2C2O4")] $
]

#subhead[Gravimetric analysis]

#term("Gravimetric analysis")[the substance you're measuring gets turned into a precipitate (or some other solid) that you filter, dry and weigh. "Gravimetric" just means measuring by mass.]

The steps are in @fig-grav. The only numbers come from the two weighings; the balanced equation connects them.

#fig("figures/gravimetric.svg", [Steps in a gravimetric analysis for the magnesium sulfate example below.], width: 95%) <fig-grav>

#example(title: [A 0.4550 g solid mixture containing #ce("MgSO4") is dissolved and treated with excess #ce("Ba(NO3)2"), giving 0.6168 g of #ce("BaSO4"). What's the percent by mass of #ce("MgSO4") in the mixture?])[
  #rxn("MgSO4(aq) + Ba(NO3)2(aq) -> BaSO4(s) + Mg(NO3)2(aq)")
][
  + Molar masses: #ce("BaSO4") = 233.43 g/mol and #ce("MgSO4") = 120.37 g/mol.
  + $ #xq("0.6168", "g BaSO4") times (#q("1", "mol BaSO4"))/(#xq("233.43", "g BaSO4")) times (#q("1", "mol MgSO4"))/(#xq("1", "mol BaSO4")) times (#q("120.37", "g MgSO4"))/(#xq("1", "mol MgSO4")) = #q("0.3181", "g MgSO4") $
  + $ "percent MgSO"_4 = (0.3181 #x("g")) / (0.4550 #x("g")) times 100% = #ans[69.91% #ce("MgSO4")] $
]

#subhead[Combustion analysis]

#term("Combustion analysis")[burn a sample in excess oxygen and trap the #ce("CO2") and #ce("H2O") that come out. All the carbon ends up in the #ce("CO2") and all the hydrogen ends up in the #ce("H2O"), so weighing them tells you how much C and H were in the sample.]

The apparatus in @fig-comb has two traps. Each one is weighed before and after, and the mass it gained is the mass of #ce("H2O") or #ce("CO2") it caught.

#fig("figures/combustion.svg", [Combustion analysis apparatus. The sample burns in oxygen, then water and carbon dioxide are caught in separate absorbers that are weighed before and after.], width: 95%) <fig-comb>

#example(title: [Burning 0.00126 g of polyethylene (contains only C and H) gives 0.00394 g of #ce("CO2") and 0.00161 g of #ce("H2O"). What's the empirical formula?])[][
  + Moles of C (one C per #ce("CO2")):
    $ #xq("0.00394", "g CO2") times (#q("1", "mol CO2"))/(#xq("44.01", "g CO2")) times (#q("1", "mol C"))/(#xq("1", "mol CO2")) = #q($8.95 times 10^(-5)$, "mol C") $
  + Moles of H (two H per #ce("H2O")):
    $ #xq("0.00161", "g H2O") times (#q("1", "mol H2O"))/(#xq("18.02", "g H2O")) times (#q("2", "mol H"))/(#xq("1", "mol H2O")) = #q($1.79 times 10^(-4)$, "mol H") $
  + Divide both by the smaller one: C = 1, H = 1.79 × 10#super[−4] / 8.95 × 10#super[−5] = 2.00. So the ratio is 1 C : 2 H. #ans[Empirical formula: #ce("CH2")]
  + Check: 8.95 × 10#super[−5] mol C × 12.01 = 0.00107 g C, and 1.79 × 10#super[−4] mol H × 1.008 = 0.000180 g H. Together that's 0.00125 g, which matches the 0.00126 g sample (so there's no oxygen in it).
]

The whole calculation is mapped out in @fig-combmath.

#fig("figures/combustion-math.svg", [Combustion analysis math. Each product's mass converts to moles of one element, and the mole ratio of the elements gives the empirical formula.], width: 92%) <fig-combmath>

#v(0.6em)
#summary[Chapter 4 Calculations][
  #set par(spacing: 0.75em)
  #grid(
    columns: (1fr, 1fr), column-gutter: 16pt, row-gutter: 9pt,
    [*Moles from mass:* $n = m / M$ (M = molar mass)],
    [*Moles from solution:* $n = M times V$ (V in L)],
    [*Mole ratio:* $"mol B" = "mol A" times ("coef B") / ("coef A")$],
    [*Percent yield:* $"actual" / "theoretical" times 100%$],
    [*Molarity:* $M = "mol solute" / "L solution"$],
    [*Percent by mass:* $"mass part" / "mass sample" times 100%$],
  )
  #v(4pt)
  *Path for every problem:* given amount → moles → (mole ratio) → moles → what's asked. Limiting reactant = the one that makes the LEAST product.
]

#summary[MEMORIZE THEM!!!][
  - *Diatomics:* #ce("H2"), #ce("N2"), #ce("O2"), #ce("F2"), #ce("Cl2"), #ce("Br2"), #ce("I2")
  - *Strong acids:* HCl, HBr, HI, #ce("HNO3"), #ce("HClO4"), #ce("H2SO4")
  - *Strong bases:* Group 1 hydroxides, #ce("Ca(OH)2"), #ce("Sr(OH)2"), #ce("Ba(OH)2")
  - *Always soluble:* Group 1, #ce("NH4^+"), nitrates, acetates (@fig-solubility has the rest)
  - *Oxidation numbers:* element = 0, F = −1, O usually −2, H +1 (−1 with metals), everything adds to the charge
  - *OIL RIG:* oxidation is loss, reduction is gain
]
