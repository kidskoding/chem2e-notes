#import "/template.typ": *

#show: chapter.with(17)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
// Cell notation: one line between phases, two lines for the salt bridge.
#let cb = box(inset: (x: 0.25em), sym.bar.v)
#let br = box(inset: (x: 0.25em), sym.bar.v.double)
#let cellrow(body) = align(center, block(above: 1.2em, below: 1.2em, body))
#let Ecell = $E^degree_"cell"$
#let Ecat = $E^degree_"cathode"$
#let Ean = $E^degree_"anode"$

= Electrochemistry

Electrochemistry is where redox reactions from Chapter 4 meet electricity. In a redox reaction, electrons move from one thing to another. If we can make those electrons go through a *wire* on the way, we get an electric current we can actually use. That's all a battery is. And if we push electrons the other way with a power supply, we can force a reaction to happen that never would on its own, like pulling sodium metal out of salt.

The big ideas in this chapter are *galvanic cells* (redox reactions making electricity), *standard reduction potentials* (how hard each half-reaction pulls on electrons), how the cell potential connects to *ΔG and K* from Chapters 13 and 16, and *electrolysis* (electricity making a redox reaction go).

== Review of Redox Chemistry

Everything in this chapter is a redox reaction, so let's go back over the Chapter 4 stuff first.

A *redox reaction* is any reaction where one or more elements change oxidation number. One thing loses electrons and another thing gains them, at the same time.

- *Oxidation* - losing electrons. The oxidation number goes *up*
- *Reduction* - gaining electrons. The oxidation number goes *down*
- *Oxidizing agent* (oxidant) - the thing that gets reduced. It takes electrons, which oxidizes something else
- *Reducing agent* (reductant) - the thing that gets oxidized. It gives up electrons, which reduces something else

*OIL RIG* still works: *O*\xidation *I*\s *L*\oss, *R*\eduction *I*\s *G*\ain (of electrons).

=== Oxidation Numbers

Oxidation numbers are how we keep track of where the electrons went. The rules are the same as in Chapter 4: an element by itself is 0, a monatomic ion is its charge, F is always −1, O is usually −2, H is +1 with nonmetals, and everything adds up to the overall charge.

For example, when sodium reacts with chlorine,

#rxn("2Na(s) + Cl2(g) -> 2NaCl(s)")

Na goes from 0 to +1 (oxidized) and Cl goes from 0 to −1 (reduced). So Na is the reducing agent and #ce("Cl2") is the oxidizing agent.

*Ex.* In the reaction below, what's oxidized, what's reduced, and which one is the oxidizing agent?

#rxn("Ni(s) + 2Co^3+(aq) -> Ni^2+(aq) + 2Co^2+(aq)")

*Solution*

+ Nickel goes from 0 (element) to +2, so the oxidation number went up and #ans[Ni is oxidized]. That makes Ni the reducing agent
+ Cobalt goes from +3 to +2, so the oxidation number went down and #ans[#ce("Co^3+") is reduced]. That makes #ce("Co^3+") the oxidizing agent

=== Balancing Redox Equations

A redox equation has to balance two things: the *atoms* and the *charge*. Balancing just the atoms isn't enough. That's why we split it into half-reactions, so we can see the electrons and count them.

Take the nickel and cobalt reaction from above. To turn a 3+ into a 2+, we need to *add* one electron, so the electron goes on the left:

#rxn("Co^3+(aq) + e^- -> Co^2+(aq)")

Nickel loses two electrons, so they go on the right:

#rxn("Ni(s) -> Ni^2+(aq) + 2e^-")

The electrons have to cancel when we add the two together, so the cobalt half-reaction gets multiplied by 2. Then add them:

#rxn("Ni(s) + 2Co^3+(aq) -> Ni^2+(aq) + 2Co^2+(aq)")

The charge is +6 on the left and +2 + 4 = +6 on the right, so it's balanced. Notice the electrons never show up in the final equation. Every electron Ni gives up gets picked up by a #ce("Co^3+").

For reactions in water with oxygen in them, we also use #ce("H2O") and #ce("H^+") (or #ce("OH^-") in basic solution). These are the half-reaction method steps from Chapter 4, short version:

+ Split it into the oxidation and reduction half-reactions
+ Balance everything except O and H
+ Balance O by adding #ce("H2O"), then balance H by adding #ce("H^+")
+ Balance the charge by adding electrons
+ Multiply the half-reactions so the electrons match, then add them and cancel
+ *Basic solution only:* add one #ce("OH^-") to both sides for every #ce("H^+"), turn each #ce("H^+ + OH^-") into #ce("H2O"), and cancel the extra water

*Ex.* Copper reacts with concentrated nitric acid to make #ce("Cu^2+") and brown #ce("NO2") gas. Balance it in acidic solution:

#rxn("Cu(s) + NO3^-(aq) -> Cu^2+(aq) + NO2(g)")

*Solution*

+ Oxidation: copper goes from 0 to +2, so it loses 2 electrons:
  #rxn("Cu(s) -> Cu^2+(aq) + 2e^-")
+ Reduction: N goes from +5 to +4. The O's aren't balanced yet (3 on the left, 2 on the right), so add one #ce("H2O") on the right, then 2 #ce("H^+") on the left for the H's:
  #rxn("NO3^-(aq) + 2H^+(aq) -> NO2(g) + H2O(l)")
  The charge is −1 + 2 = +1 on the left and 0 on the right, so add 1 electron on the left:
  #rxn("NO3^-(aq) + 2H^+(aq) + e^- -> NO2(g) + H2O(l)")
+ Copper gives 2 electrons and each nitrate takes 1, so multiply the reduction by 2:
  #rxn("2NO3^-(aq) + 4H^+(aq) + 2e^- -> 2NO2(g) + 2H2O(l)")
+ Add the two half-reactions and cancel the 2 electrons:

#align(center, ans(ce("Cu(s) + 2NO3^-(aq) + 4H^+(aq) -> Cu^2+(aq) + 2NO2(g) + 2H2O(l)")))

Check: the charge is −2 + 4 = +2 on the left and +2 on the right. (With *dilute* nitric acid you get NO instead of #ce("NO2"), and that one balances to #ce("3Cu + 2NO3^- + 8H^+ -> 3Cu^2+ + 2NO + 4H2O"), which is the example in Chapter 4.)

*Ex.* Permanganate reacts with solid chromium(III) hydroxide in basic solution to make #ce("MnO2") and chromate. Balance it:

#rxn("MnO4^-(aq) + Cr(OH)3(s) -> MnO2(s) + CrO4^2-(aq)")

*Solution*

+ Oxidation: Cr goes from +3 to +6. There are 3 O's on the left and 4 on the right, so add one water to the left. Then the H's are 2 + 3 = 5 on the left and 0 on the right, so add 5 #ce("H^+") to the right. The charge is 0 on the left and −2 + 5 = +3 on the right, so add 3 electrons to the right:
  #rxn("Cr(OH)3(s) + H2O(l) -> CrO4^2-(aq) + 5H^+(aq) + 3e^-")
+ Reduction: Mn goes from +7 to +4. Balance it like it's acidic first:
  #rxn("MnO4^-(aq) + 4H^+(aq) + 3e^- -> MnO2(s) + 2H2O(l)")
+ Both have 3 electrons already, so just add them. The 4 #ce("H^+") on the left cancel with 4 of the 5 on the right, and the one water on the left cancels with one of the 2 on the right:
  #rxn("Cr(OH)3(s) + MnO4^-(aq) -> CrO4^2-(aq) + MnO2(s) + H^+(aq) + H2O(l)")
+ It's basic, so add one #ce("OH^-") to both sides. On the right, #ce("H^+ + OH^-") becomes another #ce("H2O"):

#align(center, ans(ce("Cr(OH)3(s) + MnO4^-(aq) + OH^-(aq) -> CrO4^2-(aq) + MnO2(s) + 2H2O(l)")))

Check: the charge is −2 on both sides. The O's are 3 + 4 + 1 = 8 on the left and 4 + 2 + 2 = 8 on the right.

== Galvanic Cells

If you put a copper wire in a silver nitrate solution, silver crystals start growing on the wire and the solution slowly turns blue. Copper is giving electrons straight to the silver ions:

#rxn("Cu(s) + 2Ag^+(aq) -> Cu^2+(aq) + 2Ag(s)")

The blue is the #ce("Cu^2+") going into the solution. This reaction is spontaneous, but all the energy just comes out as a little bit of heat, since the electrons jump directly from Cu atoms to #ce("Ag^+") ions right on the surface of the wire.

The trick is to *separate* the two halves so the electrons can't jump across directly. Put the copper in one beaker and the silver ions in another, and connect them with a wire. Now the only way for the electrons to get from the Cu to the #ce("Ag^+") is through the wire, and electrons moving through a wire is an electric current. This setup is shown in @fig17-galvanic.

#fig("figures/galvanic.svg", [A galvanic cell made from copper and silver. Copper is oxidized at the anode, the electrons go through the wire to the silver cathode, and #ce("Ag^+") is reduced there. Ions move through the salt bridge to keep each beaker neutral], width: 95%) <fig17-galvanic>

- *Galvanic cell* (or *voltaic cell*) - an electrochemical cell where a *spontaneous* redox reaction makes an electric current
- *Half-cell* - one side of the cell, an electrode in its solution. Each half-cell holds one half-reaction
- *Electrode* - the solid conductor where electrons go in or out (here, the Cu and Ag strips)
- *Anode* - the electrode where *oxidation* happens
- *Cathode* - the electrode where *reduction* happens

An easy way to remember which is which is *AN OX, RED CAT*: *an*\ode is *ox*\idation, *red*\uction is at the *cat*\hode. This works for every electrochemical cell, galvanic or electrolytic.

In @fig17-galvanic, copper is oxidized, so the copper strip is the anode. It slowly dissolves as Cu atoms turn into #ce("Cu^2+"). The electrons they leave behind go through the wire to the silver strip, which is the cathode. There, #ce("Ag^+") ions from the solution pick them up and plate out as Ag metal. Electrons in the wire always flow *from the anode to the cathode*. In a galvanic cell the anode is the negative electrode (it has extra electrons piling up) and the cathode is the positive one.

==== The Salt Bridge

Without the salt bridge, the cell would stop almost right away. As copper dissolves, the left beaker fills up with extra #ce("Cu^2+") and gets positively charged. As #ce("Ag^+") plates out, the right beaker loses positive ions and gets negatively charged. That charge buildup would push back on the electrons and shut the current off.

A *salt bridge* is a tube full of an inert electrolyte like #ce("KNO3") (in a gel, or with plugs on the ends). Its ions don't react with anything, they just move to cancel out the charge buildup:

- *Anions* (#ce("NO3^-")) move toward the *anode*, to balance out the new #ce("Cu^2+")
- *Cations* (#ce("K^+")) move toward the *cathode*, to replace the #ce("Ag^+") that got used up

So the circuit is complete: electrons go through the wire on top, and ions go through the salt bridge on the bottom.

=== Cell Notation

Drawing the whole cell every time takes forever, so there's a shorthand called *cell notation* (or a *cell schematic*). For the copper and silver cell it's

#cellrow[#ce("Cu(s)") #cb #ce("Cu^2+(aq)") (1 M) #br #ce("Ag^+(aq)") (1 M) #cb #ce("Ag(s)")]

The rules are:

- The *anode* goes on the *left* and the *cathode* goes on the *right*
- A single line (#cb) means a phase boundary, like between a solid electrode and its solution
- A double line (#br) is the salt bridge
- Things in the same phase are separated by commas
- Concentrations (or pressures for gases) go in parentheses if they're given

Sometimes neither half of a half-reaction is a solid that can be the electrode. For example, if the cathode reaction is #ce("Fe^3+(aq) + e^- -> Fe^2+(aq)"), both iron species are dissolved. Then we use an *inert electrode*, usually platinum, that just carries the electrons in or out and doesn't react. An electrode that does take part in the reaction, like the Cu and Ag strips, is called an *active electrode*. A cell with a magnesium anode and that iron cathode would be written

#cellrow[#ce("Mg(s)") #cb #ce("Mg^2+(aq)") #br #ce("Fe^3+(aq)"), #ce("Fe^2+(aq)") #cb #ce("Pt(s)")]

#ce("Fe^3+") and #ce("Fe^2+") are in the same solution, so they get a comma, and the Pt is on the far right because it's the cathode's electrode.

*Ex.* A galvanic cell has a chromium wire in 1 M #ce("CrCl3") and a copper wire in 1 M #ce("CuCl2"), connected by a salt bridge. Chromium is the anode. Write the cell notation, the two half-reactions and the overall reaction.

*Solution*

+ The anode (Cr) goes on the left and the cathode (Cu) on the right:
  #cellrow[#ce("Cr(s)") #cb #ce("Cr^3+(aq)") (1 M) #br #ce("Cu^2+(aq)") (1 M) #cb #ce("Cu(s)")]
+ The anode is oxidation and the cathode is reduction:
  #rxn("Cr(s) -> Cr^3+(aq) + 3e^-")
  #rxn("Cu^2+(aq) + 2e^- -> Cu(s)")
+ One gives 3 electrons and the other takes 2, so multiply the anode by 2 and the cathode by 3 (6 electrons each), then add:

#align(center, ans(ce("2Cr(s) + 3Cu^2+(aq) -> 2Cr^3+(aq) + 3Cu(s)")))

== Electrode and Cell Potentials

The voltmeter in @fig17-galvanic reads 0.46 V. That number is the *cell potential*, $E_"cell"$, and it measures how hard the cell pushes the electrons through the wire. A volt is a joule per coulomb (1 V = 1 J/C), so the cell potential is the energy each coulomb of charge gets as it goes around.

The cell potential depends on the concentrations and the temperature, so to compare cells we use *standard conditions*: 1 M for everything dissolved, 1 atm for gases, and usually 25 °C. Under those conditions it's called the *standard cell potential*, #Ecell.

The cell potential is really the *difference* between how strongly the two half-cells pull on electrons. It's like a tug of war, and the voltmeter only sees who's winning and by how much. That means you can never measure one half-cell by itself. You always need two.

==== The Standard Hydrogen Electrode

To give every half-cell its own number, chemists picked one half-cell to be the reference and just *defined* it as 0. That reference is the *standard hydrogen electrode* (SHE), shown in @fig17-she. It's a platinum electrode in 1 M #ce("H^+"), with #ce("H2") gas at 1 atm bubbling over it:

#rxn("2H^+(aq) + 2e^- -> H2(g)")

$ E^degree = 0 "V (by definition)" $

#fig("figures/she.svg", [The standard hydrogen electrode. #ce("H2") gas at 1 atm bubbles over a platinum electrode in 1 M #ce("H^+"). Its potential is defined as exactly 0 V, so every other half-cell is measured against it], width: 80%) <fig17-she>

Now any half-cell can be hooked up to the SHE, and whatever the voltmeter reads is that half-cell's potential. For example, if you connect a #ce("Cu^2+")/Cu half-cell to the SHE, the copper is the cathode and the voltmeter reads 0.34 V. So the standard potential for #ce("Cu^2+ + 2e^- -> Cu") is +0.34 V.

These numbers are always written as *reductions*, so they're called *standard reduction potentials*, $E^degree$. A selection of them is in @tab17-potentials, from the most positive at the top to the most negative at the bottom.

#figure(
  table(
    columns: (1fr, auto),
    align: (left, right),
    [*Half-reaction*], [*$E^degree$ (V)*],
    [#ce("F2(g) + 2e^- -> 2F^-(aq)")], [+2.866],
    [#ce("Co^3+(aq) + e^- -> Co^2+(aq)")], [+1.92],
    [#ce("MnO4^-(aq) + 8H^+(aq) + 5e^- -> Mn^2+(aq) + 4H2O(l)")], [+1.507],
    [#ce("Au^3+(aq) + 3e^- -> Au(s)")], [+1.498],
    [#ce("Cl2(g) + 2e^- -> 2Cl^-(aq)")], [+1.358],
    [#ce("O2(g) + 4H^+(aq) + 4e^- -> 2H2O(l)")], [+1.229],
    [#ce("Br2(aq) + 2e^- -> 2Br^-(aq)")], [+1.087],
    [#ce("Ag^+(aq) + e^- -> Ag(s)")], [+0.7996],
    [#ce("Fe^3+(aq) + e^- -> Fe^2+(aq)")], [+0.771],
    [#ce("I2(s) + 2e^- -> 2I^-(aq)")], [+0.5355],
    [#ce("Cu^2+(aq) + 2e^- -> Cu(s)")], [+0.34],
    table.cell(fill: rgb("#e6f4ea"))[#ce("2H^+(aq) + 2e^- -> H2(g)")], table.cell(fill: rgb("#e6f4ea"))[0.00],
    [#ce("Pb^2+(aq) + 2e^- -> Pb(s)")], [−0.1262],
    [#ce("Ni^2+(aq) + 2e^- -> Ni(s)")], [−0.257],
    [#ce("Co^2+(aq) + 2e^- -> Co(s)")], [−0.28],
    [#ce("Fe^2+(aq) + 2e^- -> Fe(s)")], [−0.447],
    [#ce("Cr^3+(aq) + 3e^- -> Cr(s)")], [−0.744],
    [#ce("Zn^2+(aq) + 2e^- -> Zn(s)")], [−0.7618],
    [#ce("2H2O(l) + 2e^- -> H2(g) + 2OH^-(aq)")], [−0.8277],
    [#ce("Al^3+(aq) + 3e^- -> Al(s)")], [−1.662],
    [#ce("Mg^2+(aq) + 2e^- -> Mg(s)")], [−2.372],
    [#ce("Na^+(aq) + e^- -> Na(s)")], [−2.71],
    [#ce("Li^+(aq) + e^- -> Li(s)")], [−3.04],
  ),
  caption: [Some standard reduction potentials at 25 °C. The SHE (green) is the zero point. Everything above it pulls on electrons harder than #ce("H^+") does, and everything below it pulls less],
) <tab17-potentials>

==== Calculating the Standard Cell Potential

Once we have the table, we can get the standard potential of any cell by subtracting:

$ E^degree_"cell" = E^degree_"cathode" - E^degree_"anode" $

Both values are the *reduction* potentials straight from the table. You don't flip the sign of the anode one yourself, the minus sign in the formula already takes care of that.

*Ex.* What's the standard cell potential of the copper and silver cell in @fig17-galvanic?

*Solution*

+ Silver is reduced, so it's the cathode, and copper is oxidized, so it's the anode. From @tab17-potentials, $E^degree = +0.7996$ V for silver and $+0.34$ V for copper
+ Plug into the formula:
  $ E^degree_"cell" = E^degree_"cathode" - E^degree_"anode" = 0.7996 "V" - 0.34 "V" = #ans[+0.46 V] $

That's exactly what the voltmeter reads.

One thing to watch out for: in the overall reaction the silver half-reaction is multiplied by 2 (#ce("2Ag^+ + 2e^- -> 2Ag")), but you do *NOT* multiply its $E^degree$ by 2. A potential is energy *per coulomb*, so it doesn't matter how many electrons there are. It's like how the temperature of a cup of water doesn't double when you pour in a second cup.

*Ex.* What's #Ecell for the nickel and cobalt reaction from 17.1?

#rxn("Ni(s) + 2Co^3+(aq) -> Ni^2+(aq) + 2Co^2+(aq)")

*Solution*

+ #ce("Co^3+") is reduced, so it's the cathode ($E^degree = +1.92$ V). Ni is oxidized, so it's the anode ($E^degree = -0.257$ V)
+ The cobalt half-reaction is doubled, but the $E^degree$ stays the same:
  $ E^degree_"cell" = 1.92 "V" - (-0.257 "V") = #ans[+2.18 V] $

=== Interpreting Electrode and Cell Potentials

A reduction potential tells you how badly a species *wants electrons*. The more positive $E^degree$ is, the more the left side of the half-reaction wants to be reduced. So the things on the left near the top of @tab17-potentials, like #ce("F2") and #ce("MnO4^-"), are the *strongest oxidizing agents*. The things on the right near the bottom, like Li and Na, give up electrons the easiest, so they're the *strongest reducing agents*. This is shown in @fig17-ladder.

#fig("figures/ladder.svg", [Standard reduction potentials on one scale. Going up, the species on the left of each half-reaction get stronger as oxidizing agents. Going down, the species on the right get stronger as reducing agents. The cell potential is the gap between the cathode and the anode, like 1.10 V for a zinc and copper cell], width: 88%) <fig17-ladder>

When you pair two half-cells, the one *higher* on the scale is the cathode (it wins the tug of war and gets reduced) and the lower one is the anode. That always gives a positive #Ecell, and the bigger the gap in @fig17-ladder, the bigger the voltage.

The sign of #Ecell tells you if a reaction is spontaneous:

- *#Ecell > 0* - the reaction is *spontaneous* as written
- *#Ecell < 0* - it's *nonspontaneous* as written, so the *reverse* reaction is the spontaneous one
- *#Ecell = 0* - it's at equilibrium

So to check if a reaction will happen, figure out what's reduced (cathode) and what's oxidized (anode) *in the reaction as written*, plug into the formula, and look at the sign.

*Ex.* Will #ce("Fe^2+") ions spontaneously oxidize chromium metal under standard conditions?

#rxn("2Cr(s) + 3Fe^2+(aq) -> 2Cr^3+(aq) + 3Fe(s)")

*Solution*

+ As written, #ce("Fe^2+") is reduced (cathode, $-0.447$ V) and Cr is oxidized (anode, $-0.744$ V)
+ Both numbers are negative, so be careful with the signs:
  $ E^degree_"cell" = -0.447 "V" - (-0.744 "V") = +0.297 "V" $
  It's positive, so #ans[yes, it's spontaneous]

*Ex.* Will #ce("I2") oxidize bromide ions (#ce("I2 + 2Br^- -> 2I^- + Br2")), or will #ce("Br2") oxidize iodide ions (#ce("Br2 + 2I^- -> 2Br^- + I2"))?

*Solution*

+ For the first one, #ce("I2") is reduced (cathode) and #ce("Br^-") is oxidized (anode):
  $ E^degree_"cell" = 0.5355 "V" - 1.087 "V" = -0.552 "V" $
  Negative, so #ans[#ce("I2") does not oxidize #ce("Br^-")]
+ The second one is just the first one flipped, so the sign flips too:
  $ E^degree_"cell" = 1.087 "V" - 0.5355 "V" = +0.552 "V" $
  Positive, so #ans[#ce("Br2") does oxidize #ce("I^-")]

That makes sense from the table: #ce("Br2") is higher up than #ce("I2"), so it's the stronger oxidizing agent.

This also explains which metals dissolve in acid. Any metal with a *negative* $E^degree$ is below #ce("H^+") on the scale, so #ce("H^+") can oxidize it. That's why zinc and iron fizz in 1 M HCl and give off #ce("H2") gas, but copper, silver and gold just sit there.

== Potential, Free Energy, and Equilibrium

By now we have three different ways to say whether a reaction is spontaneous: the sign of #Ecell from this chapter, the sign of $Delta G^degree$ from Chapter 16, and the size of K from Chapter 13. They're all really saying the same thing, and this section connects them.

=== E° and ΔG°

When electrons move through the wire, the cell does electrical work. The amount of charge that moves is the moles of electrons times the charge on a mole of electrons, which is called the *Faraday constant*:

$ F = "96,485" "C/mol e"^- $

The electrical work is the charge times the voltage, and the maximum work a reaction can do is $-Delta G$. Putting those together gives

$ Delta G^degree = -n F E^degree_"cell" $

- $n$ - the moles of electrons transferred in the balanced equation (the number that cancels when you add the half-reactions)
- $F$ - 96,485 C/mol #ce("e^-"), and remember that 1 C·V = 1 J

The minus sign is the important part. A positive #Ecell gives a negative $Delta G^degree$, so they agree: both say "spontaneous". @tab17-signs has all three side by side.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (center, center, center, left),
    [*#Ecell*], [*$Delta G^degree$*], [*K*], [*The reaction under standard conditions*],
    [positive], [negative], [$> 1$], [spontaneous, mostly products at equilibrium],
    [0], [0], [$= 1$], [at equilibrium],
    [negative], [positive], [$< 1$], [nonspontaneous, mostly reactants at equilibrium],
  ),
  caption: [How the signs of #Ecell and $Delta G^degree$ and the size of K line up],
) <tab17-signs>

=== E° and K

From Chapter 16, $Delta G^degree$ is also connected to K:

$ Delta G^degree = -R T ln K $

Set the two $Delta G^degree$ equations equal to each other and the $-$ signs cancel, so $n F E^degree_"cell" = R T ln K$:

$ E^degree_"cell" = (R T) / (n F) ln K $

At 25 °C (298.15 K), $R T \/ F$ is always the same number, $(8.314)(298.15) \/ "96,485" = 0.02569$ V. And switching from ln to log means multiplying by 2.303, which gives the version that's easiest to use:

$ E^degree_"cell" = (0.0592 "V") / n log K #h(3em) K = 10^(n E^degree_"cell" \/ 0.0592 "V") $

These three equations make a triangle, shown in @fig17-triangle. If you know any one of #Ecell, $Delta G^degree$ or K, you can get the other two.

#fig("figures/triangle.svg", [The three ways to describe how far a reaction goes, and the equations that connect them. Each arrow works in both directions], width: 72%) <fig17-triangle>

*Ex.* For #ce("2Ag^+(aq) + Fe(s) <=> 2Ag(s) + Fe^2+(aq)") at 25 °C, find #Ecell, $Delta G^degree$ and K. Is it spontaneous?

*Solution*

+ #ce("Ag^+") is reduced (cathode) and Fe is oxidized (anode):
  $ E^degree_"cell" = 0.7996 "V" - (-0.447 "V") = 1.247 "V" $
+ Two electrons are transferred (each Fe gives 2, and each #ce("Ag^+") takes 1, times 2), so $n = 2$:
  $ Delta G^degree = -n F E^degree_"cell" = -(2 #x("mol e^-")) ("96,485" #x("C") / #x("mol e^-")) (1.247 "J" / #x("C")) = -"240,600" "J" = #ans[−240.6 kJ] $
+ Use the log form for K:
  $ K = 10^((2)(1.247) \/ 0.0592) = 10^42.13 = #ans[$1.3 times 10^42$] $
+ #Ecell is positive, $Delta G^degree$ is negative and K is huge, so #ans[it's spontaneous] and at equilibrium it's basically all products

K is giant here because #Ecell sits in the *exponent*. A pretty normal voltage of about 1.25 V gave a K with 42 zeros. That's why most redox reactions with a decent #Ecell basically go to completion.

=== Potentials at Nonstandard Conditions: The Nernst Equation

Real cells aren't at 1 M. When the concentrations change, the cell potential changes too. From Chapter 16, $Delta G = Delta G^degree + R T ln Q$. Divide everything by $-n F$ and it turns into the *Nernst equation*:

$ E_"cell" = E^degree_"cell" - (R T) / (n F) ln Q $

At 25 °C, in the log form,

$ E_"cell" = E^degree_"cell" - (0.0592 "V") / n log Q $

Q is the same reaction quotient from Chapter 13: products over reactants, with pure solids and liquids left out. It works like Le Châtelier. More reactants make Q smaller, so log Q is negative and $E_"cell"$ goes *up*. More products make Q bigger and $E_"cell"$ goes *down*.

*Ex.* Is this reaction spontaneous at these concentrations?

#rxn("Co(s) + Fe^2+(aq) -> Co^2+(aq) + Fe(s)")

$ #ce("[Fe^2+]") = 1.94 "M" #h(3em) #ce("[Co^2+]") = 0.15 "M" $

*Solution*

+ #ce("Fe^2+") is reduced (cathode) and Co is oxidized (anode):
  $ E^degree_"cell" = -0.447 "V" - (-0.28 "V") = -0.17 "V" $
+ The solids are left out of Q, and each Co gives 2 electrons, so $n = 2$:
  $ Q = #ce("[Co^2+]") / #ce("[Fe^2+]") = 0.15 / 1.94 = 0.077 $
+ Plug into the Nernst equation:
  $ E_"cell" = -0.17 "V" - (0.0592 "V") / 2 log(0.077) = -0.17 "V" + 0.033 "V" = -0.14 "V" $
+ The extra #ce("Fe^2+") pushed the potential up a little, but it's still negative, so #ans[it's not spontaneous]

As a cell runs, reactants get used up and products build up, so Q goes up and $E_"cell"$ keeps dropping. When $E_"cell"$ hits 0, the reaction is at equilibrium and Q = K. That's a dead battery!

==== Concentration Cells

You can even make a cell out of the *same* half-reaction on both sides, as long as the concentrations are different. That's a *concentration cell*. Since both sides are the same reaction, #Ecell = 0, so the whole voltage comes from the $log Q$ part.

*Ex.* What's the cell potential of this cell at 25 °C?

#cellrow[#ce("Zn(s)") #cb #ce("Zn^2+(aq)") (0.10 M) #br #ce("Zn^2+(aq)") (0.50 M) #cb #ce("Zn(s)")]

*Solution*

+ The overall reaction just moves #ce("Zn^2+") from one side to the other. Zn is oxidized on the dilute side (anode) and #ce("Zn^2+") is reduced on the concentrated side (cathode):
  #rxn("Zn^2+(aq, 0.50 M) -> Zn^2+(aq, 0.10 M)")
+ It's the same half-reaction on both sides, so #Ecell = 0. Two electrons move, so $n = 2$, and $Q = 0.10 \/ 0.50$:
  $ E_"cell" = 0 - (0.0592 "V") / 2 log(0.10 / 0.50) = #ans[+0.021 V] $

It's positive, so it runs on its own. The dilute side makes more #ce("Zn^2+") and the concentrated side uses it up, until both sides are 0.30 M (if the two beakers are the same size). Then Q = 1 and $E_"cell"$ = 0.

== Batteries and Fuel Cells

A *battery* is just one or more galvanic cells packaged up so you can use them. The voltage depends on which half-reactions are inside, and how long it lasts depends on how much reactant it holds. @tab17-batteries at the end of this section compares the ones below.

=== Single-Use Batteries

*Primary batteries* can't be recharged. Once the reactants are used up, you throw them away.

==== Dry Cell

The *dry cell* (the old Leclanché cell) has a zinc can as the anode and a carbon rod in the middle, surrounded by a moist paste of #ce("MnO2"), #ce("NH4Cl") and #ce("ZnCl2"). It's called "dry" because the electrolyte is a paste, not a liquid. It makes about 1.5 V.

#block(breakable: false, width: 100%)[
#rxn("Zn(s) -> Zn^2+(aq) + 2e^-")
#rxn("2MnO2(s) + 2NH4Cl(aq) + 2e^- -> Mn2O3(s) + 2NH3(aq) + H2O(l) + 2Cl^-(aq)")
]

The top one is the anode and the bottom one is the cathode. The carbon rod doesn't react, it's just the inert electrode that collects the electrons.

==== Alkaline Battery

An *alkaline battery* (your usual AA) uses the same zinc and #ce("MnO2"), but with KOH paste instead of #ce("NH4Cl"). That's why it's called alkaline. It makes about 1.43 V and lasts longer than a dry cell.

#block(breakable: false, width: 100%)[
#rxn("Zn(s) + 2OH^-(aq) -> ZnO(s) + H2O(l) + 2e^-")
#rxn("2MnO2(s) + H2O(l) + 2e^- -> Mn2O3(s) + 2OH^-(aq)")
]

The anode is the top one and the cathode is the bottom one. Adding them, the #ce("OH^-") and #ce("H2O") cancel out, so the overall reaction is just #ce("Zn(s) + 2MnO2(s) -> ZnO(s) + Mn2O3(s)").

=== Rechargeable (Secondary) Batteries

*Secondary batteries* can be recharged. Charging pushes current through the battery *backwards* with an outside power supply, which runs the reaction in reverse and makes the reactants again. (That's electrolysis, from 17.7.) It only works if the products stick to the electrodes instead of floating away.

==== Nickel-Cadmium Battery

The *NiCd battery* uses cadmium and nickel(IV) oxide in a basic solution. It makes about 1.2 V. Cadmium is toxic, so these have mostly been replaced by lithium-ion batteries.

#block(breakable: false, width: 100%)[
#rxn("Cd(s) + 2OH^-(aq) -> Cd(OH)2(s) + 2e^-")
#rxn("NiO2(s) + 2H2O(l) + 2e^- -> Ni(OH)2(s) + 2OH^-(aq)")
]

==== Lithium-Ion Battery

*Lithium-ion batteries* are in phones and laptops. They work a little differently. Lithium ions sit between layers of graphite (#ce("LiC6")) in one electrode, and when the battery runs, they move through the electrolyte and slot into a cobalt oxide electrode (#ce("LiCoO2")). Charging moves them back. Lithium has the most negative $E^degree$ of anything in @tab17-potentials, so these batteries give a high voltage, about 3.7 V, and they're really light.

#align(center, block(above: 1.2em, below: 1.2em)[Li#sub[1−x]CoO#sub[2] #box(inset: (x: 0.15em), "+") #ce("xLiC6") #box(inset: (x: 0.35em), sym.arrow.r.long) #ce("LiCoO2 + xC6")])

==== Lead Acid Battery

The *lead acid battery* is the one in a car. It's six 2-volt cells hooked together, for 12 V total. The anode is lead, the cathode is lead(IV) oxide, and the electrolyte is sulfuric acid:

#block(breakable: false, width: 100%)[
#rxn("Pb(s) + HSO4^-(aq) -> PbSO4(s) + H^+(aq) + 2e^-")
#rxn("PbO2(s) + HSO4^-(aq) + 3H^+(aq) + 2e^- -> PbSO4(s) + 2H2O(l)")
]

Both electrodes turn into #ce("PbSO4") as it discharges. The #ce("PbSO4") stays stuck to the plates, so the car's alternator can turn it back into Pb and #ce("PbO2") while you drive.

=== Fuel Cells

A *fuel cell* is a galvanic cell where the reactants are fed in constantly from outside instead of being stored inside. As long as you keep supplying fuel, it keeps running. The most common one is the hydrogen fuel cell, which uses the same reaction as burning hydrogen, but makes electricity instead of a flame:

#block(breakable: false, width: 100%)[
#rxn("2H2(g) -> 4H^+(aq) + 4e^-")
#rxn("O2(g) + 4H^+(aq) + 4e^- -> 2H2O(g)")
]

The overall reaction is #ce("2H2(g) + O2(g) -> 2H2O(g)"), and it makes about 1.2 V. The only product is water, so there's no pollution at the cell itself. Fuel cells also turn more of the reaction's energy into useful work than an engine that burns the fuel, because burning loses a lot of the energy as heat. The catch is that the electrodes need expensive catalysts (like platinum), and hydrogen is hard to store.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, left, left, center, center),
    [*Battery*], [*Anode*], [*Cathode*], [*Voltage*], [*Rechargeable?*],
    [dry cell], [Zn], [#ce("MnO2") (carbon rod)], [1.5 V], [no],
    [alkaline], [Zn], [#ce("MnO2")], [1.43 V], [no],
    [nickel-cadmium], [Cd], [#ce("NiO2")], [1.2 V], [yes],
    [lithium-ion], [#ce("LiC6")], [#ce("LiCoO2")], [3.7 V], [yes],
    [lead acid (per cell)], [Pb], [#ce("PbO2")], [2 V], [yes],
    [hydrogen fuel cell], [#ce("H2")], [#ce("O2")], [1.2 V], [refueled],
  ),
  caption: [The batteries from this section. A car battery stacks six 2 V lead acid cells to get 12 V],
) <tab17-batteries>

== Corrosion

*Corrosion* is metal breaking down through a natural redox reaction, usually with oxygen and water from the air. It's a huge problem. In the US alone it costs over half a trillion dollars a year to fix and prevent.

==== The Statue of Liberty

The Statue of Liberty is made of copper, and it was originally a shiny reddish-brown. In the air, the copper slowly oxidized, first to red #ce("Cu2O") and then to black CuO. Then those reacted with #ce("CO2"), water and sulfur pollution in the air to make green and blue copper compounds like #ce("Cu2CO3(OH)2") and #ce("Cu4SO4(OH)6"). That green coating is called a *patina*.

The cool thing is that the patina actually protects the copper underneath. It sticks to the surface and keeps air and water off the metal, so the corrosion stops. A metal that protects itself with a coating like this is *passivated*.

==== Rusting of Iron

Iron isn't so lucky. Rust is a galvanic cell that forms right on the surface of the iron, wherever there's a drop of water, as shown in @fig17-rust. In the middle of the drop, where there's the least oxygen, the iron is oxidized and dissolves (the anode). The electrons travel through the iron itself to the edge of the drop, where there's plenty of #ce("O2") from the air, and that's where the oxygen gets reduced (the cathode).

#fig("figures/rust.svg", [Iron rusting under a drop of water. Iron is oxidized in the middle of the drop and leaves a pit. Its electrons go through the metal to the edge of the drop, where #ce("O2") is reduced, and the rust forms there], width: 95%) <fig17-rust>

#block(breakable: false, width: 100%)[
#rxn("Fe(s) -> Fe^2+(aq) + 2e^-")
#rxn("O2(g) + 4H^+(aq) + 4e^- -> 2H2O(l)")
]

The anode is the top one ($E^degree = -0.44$ V) and the cathode is the bottom one ($E^degree = +1.23$ V), so

$ E^degree_"cell" = 1.23 "V" - (-0.44 "V") = +1.67 "V" $

That's very spontaneous. Then the #ce("Fe^2+") ions move out through the water and react with more oxygen to make rust, which is hydrated iron(III) oxide:

#rxn("4Fe^2+(aq) + O2(g) + (4+2x)H2O(l) -> 2Fe2O3·xH2O(s) + 8H^+(aq)")

The x is there because the amount of water in rust varies. Unlike the patina on copper, rust is flaky and falls off, so fresh iron keeps getting exposed and the rusting never stops. Salt makes it way worse, because the extra ions in the water carry charge between the anode and the cathode better. That's why cars rust faster in places that salt the roads.

==== Preventing Corrosion

The ways to stop corrosion all either keep water and oxygen away from the metal, or give the oxygen something else to react with:

- *Painting* - covers the metal so water and air can't reach it. It only works while the paint isn't scratched
- *Alloying* - *stainless steel* has chromium in it, and the chromium forms an oxide layer that passivates the surface, like the patina on copper
- *Galvanizing* - coating iron with a layer of zinc. Zinc is oxidized more easily than iron, so even if the coating gets scratched, the zinc corrodes instead of the iron
- *Cathodic protection* - connecting the iron to a more active metal like magnesium or zinc, called a *sacrificial anode*. The active metal gets oxidized instead, which makes the iron the cathode, and the cathode doesn't corrode. This is how underground pipes, storage tanks and water heaters are protected. The sacrificial anode gets used up, so it has to be checked and replaced

You can check the last two with @tab17-potentials. Zn ($-0.76$ V) and Mg ($-2.37$ V) are both *lower* than Fe ($-0.45$ V), so they're stronger reducing agents and they give up their electrons first.

== Electrolysis

In a galvanic cell, a spontaneous reaction makes electricity. *Electrolysis* is the opposite: we use electricity from an outside power supply to *force* a nonspontaneous reaction to happen. The cell where this happens is an *electrolytic cell*.

The power supply has to push harder than the reaction pushes back. So for a reaction with a negative #Ecell, you need to put in *more* than that many volts (in the opposite direction).

AN OX, RED CAT still works, but the signs of the electrodes switch. The power supply pushes electrons *into* the cathode, so in an electrolytic cell the cathode is the negative electrode and the anode is the positive one. @tab17-cells compares the two kinds of cells.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    [], [*Galvanic cell*], [*Electrolytic cell*],
    [Reaction], [spontaneous (#Ecell > 0)], [nonspontaneous (#Ecell < 0)],
    [Energy], [chemical → electrical], [electrical → chemical],
    [Anode], [oxidation, negative (−)], [oxidation, positive (+)],
    [Cathode], [reduction, positive (+)], [reduction, negative (−)],
    [Electrons in the wire], [anode → cathode], [anode → cathode (pushed by the power supply)],
  ),
  caption: [Galvanic vs. electrolytic cells. Oxidation is always at the anode, but the signs of the electrodes are opposite],
) <tab17-cells>

=== The Electrolysis of Molten Sodium Chloride

Sodium metal is made by electrolyzing *molten* (melted) NaCl. It has to be melted so the ions can move. Solid NaCl doesn't conduct at all, since its ions are stuck in the crystal. The setup is shown in @fig17-electrolytic.

#fig("figures/electrolytic.svg", [Electrolysis of molten sodium chloride. The power supply pushes electrons into the cathode, where #ce("Na^+") is reduced to liquid sodium, and pulls them out of the anode, where #ce("Cl^-") is oxidized to chlorine gas], width: 85%) <fig17-electrolytic>

#block(breakable: false, width: 100%)[
#rxn("Na^+(l) + e^- -> Na(l)")
#rxn("2Cl^-(l) -> Cl2(g) + 2e^-")
]

The top one is at the cathode and the bottom one is at the anode. Doubling the cathode and adding gives the overall reaction:

#rxn("2Na^+(l) + 2Cl^-(l) -> 2Na(l) + Cl2(g)")

Using the table values as a rough guess, $E^degree_"cell" approx -2.71 "V" - 1.36 "V" = -4.07 "V"$, so it takes more than about 4 V to make it go. (It's only a rough guess, since molten salt at 801 °C is nowhere near standard conditions.) The positive #ce("Na^+") ions drift toward the negative cathode and the negative #ce("Cl^-") ions drift toward the positive anode, and that's how charge moves through the liquid.

=== The Electrolysis of Water

Water can be split into hydrogen and oxygen with electricity:

#block(breakable: false, width: 100%)[
#rxn("2H2O(l) -> O2(g) + 4H^+(aq) + 4e^-")
#rxn("2H^+(aq) + 2e^- -> H2(g)")
]

The top one is at the anode ($E^degree = +1.229$ V as a reduction) and the bottom one is at the cathode ($E^degree = 0$ V). Doubling the cathode and adding gives

#rxn("2H2O(l) -> 2H2(g) + O2(g)")

$ E^degree_"cell" = 0 "V" - 1.229 "V" = -1.229 "V" $

So you need more than 1.229 V. In real life it takes a good bit more than that, because the reactions are slow at the electrodes, and the extra voltage you need is called the *overpotential*. Pure water also barely conducts electricity, so a little bit of an electrolyte like #ce("Na2SO4") gets added. You get twice as much #ce("H2") gas as #ce("O2") gas by volume, straight from the 2 : 1 coefficients.

=== The Electrolysis of Aqueous Sodium Chloride

Electrolyzing salt *water* is different from electrolyzing melted salt, because now there's water there too, and water can be oxidized or reduced as well. At each electrode, several reactions are competing, and the one that's easiest wins.

At the *cathode*, either #ce("Na^+") or water could be reduced:

- #ce("Na^+(aq) + e^- -> Na(s)") #h(2em) $E^degree = -2.71$ V
- #ce("2H2O(l) + 2e^- -> H2(g) + 2OH^-(aq)") #h(2em) $E^degree = -0.83$ V

Water's potential is way less negative, so water is reduced and you get #ce("H2") gas, not sodium. That's why you can't make sodium metal from salt water.

At the *anode*, either #ce("Cl^-") or water could be oxidized:

- #ce("2Cl^-(aq) -> Cl2(g) + 2e^-") #h(2em) $E^degree = +1.36$ V
- #ce("2H2O(l) -> O2(g) + 4H^+(aq) + 4e^-") #h(2em) $E^degree = +1.23$ V

Just from the numbers, water should be a little easier to oxidize. But making #ce("O2") has a big overpotential, so in practice chlorine comes out instead. The overall reaction is

#rxn("2H2O(l) + 2Cl^-(aq) -> H2(g) + Cl2(g) + 2OH^-(aq)")

$ E^degree_"cell" = -0.8277 "V" - 1.358 "V" = -2.186 "V" $

This is the *chlor-alkali process*. It makes three useful things at once: chlorine gas, hydrogen gas, and sodium hydroxide (the #ce("OH^-") left behind with the #ce("Na^+")).

==== Electroplating

*Electroplating* uses electrolysis to coat an object with a thin layer of metal, like silver-plated silverware or chrome on a car bumper. The object to be plated is the cathode, and the solution has ions of the plating metal. For silver plating, a silver bar is the anode:

#block(breakable: false, width: 100%)[
#rxn("Ag(s) -> Ag^+(aq) + e^-")
#rxn("Ag^+(aq) + e^- -> Ag(s)")
]

The top one is at the anode and the bottom one is at the cathode. The net effect is that silver moves from the bar to the object, and the #ce("Ag^+") concentration in the solution stays the same. Cadmium, chromium, copper, gold, nickel and tin are all plated this way too.

=== Quantitative Aspects of Electrolysis

How much metal gets plated depends on how many electrons go through the cell. And that depends on the *current* and the *time*.

- *Current* ($I$) - how fast charge flows, in amperes. 1 A = 1 C/s
- *Charge* ($Q$) - $Q = I times t$, in coulombs, with t in *seconds*

(This Q is charge, not the reaction quotient. Same letter, different thing.)

From there, it's just stoichiometry like Chapter 4. The Faraday constant converts coulombs to moles of electrons, and the half-reaction tells you how many electrons it takes per atom. The whole path is in @fig17-road.

#fig("figures/road.svg", [The road map for electrolysis problems. Get the charge from the current and time, turn it into moles of electrons with F, use the half-reaction to get moles of metal, then use the molar mass], width: 98%) <fig17-road>

*Ex.* A silver-plating cell runs at 10.23 A for exactly 1 hour. How many moles of electrons go through, and how many grams of silver get plated from a #ce("AgNO3") solution?

*Solution*

+ Get the charge. Time has to be in seconds:
  $ Q = I t = (10.23 "C") / #x("s") times 3600 #x("s") = "36,830" "C" $
+ Turn the charge into moles of electrons with F:
  $ "36,830" #x("C") times (#q("1", "mol e^-")) / ("96,485" #x("C")) = #ans[0.3817 mol #ce("e^-")] $
+ The cathode reaction is #ce("Ag^+ + e^- -> Ag"), so it's 1 Ag per electron. Then use the molar mass:
  $ #xq("0.3817", "mol e^-") times (#xq("1", "mol Ag")) / (#xq("1", "mol e^-")) times (#q("107.87", "g Ag")) / (#xq("1", "mol Ag")) = #ans[41.17 g Ag] $

*Ex.* How long does it take to plate a 0.010 mm layer of chromium onto a car bumper with a surface area of 3.3 m#super[2], using a current of 33.46 A? The solution has #ce("Cr^3+"), and the density of Cr is 7.19 g/cm#super[3].

*Solution*

This one goes backwards along @fig17-road, from grams to time.

+ Get the volume of the chromium layer in cm#super[3]. The thickness is 0.010 mm = 0.0010 cm, and the area is 3.3 m#super[2] = 33,000 cm#super[2]:
  $ V = 0.0010 "cm" times "33,000" "cm"^2 = "33 cm"^3 $
+ Use the density to get the mass, then the molar mass to get moles:
  $ 33 #x("cm^3") times (7.19 #x("g")) / (1 #x("cm^3")) times (#q("1", "mol Cr")) / (52.00 #x("g")) = #q("4.56", "mol Cr") $
+ The half-reaction is #ce("Cr^3+ + 3e^- -> Cr"), so it takes 3 electrons per Cr. Then F turns that into charge:
  $ #xq("4.56", "mol Cr") times (#xq("3", "mol e^-")) / (#xq("1", "mol Cr")) times ("96,485" "C") / (#xq("1", "mol e^-")) = 1.32 times 10^6 "C" $
+ Solve $Q = I t$ for the time:
  $ t = Q / I = (1.32 times 10^6 #x("C")) / (33.46 #x("C") \/ "s") = 3.95 times 10^4 #x("s") times (1 "h") / (3600 #x("s")) = #ans[11 h] $

That's a lot of electricity just for a thin coat of chrome!

#block(breakable: false, width: 100%)[
#heading(level: 2, numbering: none)[Chapter 17 Summary] <summary17>

The big ideas from this chapter:

- *AN OX, RED CAT* - oxidation is at the anode, reduction is at the cathode, in every kind of cell
- *Galvanic cell* - a spontaneous reaction makes electricity. Electrons go anode → cathode in the wire, and the salt bridge keeps both sides neutral (anions to the anode, cations to the cathode)
- *Cell notation* - anode on the left, cathode on the right, #cb for a phase boundary, #br for the salt bridge
- *Standard reduction potentials* - measured against the SHE (0 V). Higher $E^degree$ means a stronger oxidizing agent. Never multiply $E^degree$ by the coefficients
- *Cell potential* - $E^degree_"cell" = E^degree_"cathode" - E^degree_"anode"$. Positive means spontaneous
- *Free energy and K* - $Delta G^degree = -n F E^degree_"cell"$ and $E^degree_"cell" = (0.0592 "V" \/ n) log K$ at 25 °C, with F = 96,485 C/mol #ce("e^-")
- *Nernst equation* - $E_"cell" = E^degree_"cell" - (0.0592 "V" \/ n) log Q$. $E_"cell"$ = 0 means equilibrium (a dead battery)
- *Corrosion* - a galvanic cell on the metal's surface. Stop it by keeping water and air off, or with a sacrificial anode that's easier to oxidize
- *Electrolysis* - electricity forces a nonspontaneous reaction. Same anode and cathode reactions, but the anode is + and the cathode is −
- *Electrolysis math* - $Q = I t$, then current → charge → mol #ce("e^-") → mol metal → grams
]

Every cell problem starts the same way: figure out what's oxidized (anode) and what's reduced (cathode). After that, it's the #Ecell formula, and then whichever equation connects it to what the question asks for.
