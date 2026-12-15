#import "/template.typ": *

#show: chapter.with(11)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let Ratm = $0.08206 #x("L") dot #x("atm") \/ ("mol" dot #x("K"))$

= Solutions and Colloids

We've been using solutions since Chapter 3 (molarity, titrations, precipitation reactions), but we never really asked what happens when something dissolves. This chapter is about that. Why does salt dissolve in water but oil doesn't? Why does a soda go flat faster when it's warm? Why do we salt the roads in winter, and why does a cucumber turn into a pickle?

First we look at what actually happens when a solute dissolves, and the energy that goes in and comes out. Then we sort solutes into electrolytes and nonelectrolytes, and look at how much of something can dissolve (solubility). The big math section is *colligative properties*, which are the properties that only care about *how many* solute particles there are, not what they are. Last, we look at colloids, which are mixtures that sit in between a solution and a suspension.

== The Dissolution Process

- #strong[Solution~]- a homogeneous mixture of two or more substances. Homogeneous means it's the same all the way through
- *Solvent* - the component there's the most of
- *Solute* - the component (or components) there's less of. This is the stuff that gets dissolved
- *Aqueous solution* - a solution where water is the solvent. That's what "(aq)" means after a formula

Every solution has these things in common:

- It's homogeneous, so any sample of it has the same composition
- It's usually in the same state (solid, liquid or gas) as its solvent
- The solute is spread out on a molecular scale, with each particle surrounded by solvent
- The solute doesn't settle out over time
- Its composition can change continuously, up to the limit set by the solubility (more on that in the solubility section)

Solutions aren't only solids dissolved in water. The solute and solvent can be any state, as shown in @tab11-types. Air is a gas dissolved in a gas, and brass is a solid dissolved in a solid!

#figure(
  table(
    columns: (1.2fr, 1fr, 1fr),
    align: (left, center, center),
    [*Solution*], [*Solute*], [*Solvent*],
    [air], [#ce("O2(g)")], [#ce("N2(g)")],
    [soft drinks], [#ce("CO2(g)")], [#ce("H2O(l)")],
    [hydrogen in palladium], [#ce("H2(g)")], [Pd(s)],
    [rubbing alcohol], [#ce("H2O(l)")], [#ce("C3H8O(l)") (2-propanol)],
    [saltwater], [NaCl(s)], [#ce("H2O(l)")],
    [brass], [Zn(s)], [Cu(s)],
  ),
  caption: [Different types of solutions. The solute and the solvent can each be a solid, a liquid or a gas],
) <tab11-types>

Careful! A soda with bubbles in it isn't a solution *while* it's bubbling. The bubbles are pockets of gas that aren't dissolved, so the mixture isn't homogeneous. The #ce("CO2") that's still dissolved in the water is the solution part.

=== The Formation of Solutions

If you drop sugar or salt into water and wait, it dissolves on its own. Stirring makes it go faster, but you don't have to do anything. That means dissolving is a *spontaneous process*.

- *Spontaneous process* - a process that happens on its own, without a continuous input of energy from outside

There are two things that make a process more likely to be spontaneous. They *favor* it, but neither one guarantees it.

+ *The energy goes down* - the process is exothermic, so the system ends up at lower energy
+ *The matter spreads out more* - the particles become more dispersed. (In Chapter 16 we'll call this an increase in *entropy*)

Dissolving *always* spreads matter out, since the solute particles go from being packed together to being spread through the whole solvent. So the second thing is always on our side. The energy part is what changes from solute to solute.

The easiest case is mixing two gases. If you connect a flask of helium to a flask of argon, they mix into one uniform solution with basically *no* energy change. Gas particles barely attract each other, so there's no attraction to break and none to form. The only reason they mix is that spreading out is favored. Two liquids that are really similar to each other, like methanol and ethanol, or pentane and hexane, do the same thing.

- *Ideal solution* - a solution that forms with no energy change, because the solute-solvent attractions are the same as the attractions in the pure solute and pure solvent

Most solutions aren't ideal, so there *is* an energy change. To figure out its sign, we pretend dissolving happens in three steps (even though it really all happens at once):

+ *Step 1: separate the solute particles.* We have to pull the solute particles apart against their attractions, so this takes energy (endothermic, ΔH > 0)
+ *Step 2: separate the solvent particles.* We have to make room in the solvent for the solute, which also takes energy (endothermic, ΔH > 0)
+ *Step 3: let the solute and solvent attract.* The solute particles get surrounded by solvent and attracted to it. This is called *solvation*, and it releases energy (exothermic, ΔH < 0)

The overall ΔH is the sum of all three steps, and @fig11-steps shows both ways it can turn out. If step 3 gives off more energy than steps 1 and 2 took in, the solution ends up lower in energy than where we started, and dissolving is exothermic. If step 3 gives off less, the solution ends up higher, and dissolving is endothermic.

#fig("figures/steps.svg", [Dissolving as three made-up steps. Steps 1 and 2 cost energy, and step 3 (solvation) gives energy back. Whether the solution ends up lower (left) or higher (right) than where it started decides if dissolving is exothermic or endothermic], width: 98%) <fig11-steps>

So we can predict a few cases:

- *Solute-solvent attractions much stronger than the others* - very exothermic, and the solute is usually really soluble. Sodium hydroxide (lye) is like this, and the solution gets hot when it dissolves
- *Solute-solvent attractions a little weaker* - endothermic, but it can still dissolve because spreading out is favored. Ammonium nitrate, #ce("NH4NO3"), is like this. Instant cold packs are a bag of water inside a bag of solid #ce("NH4NO3"). You squeeze the pack to break the water bag, the #ce("NH4NO3") dissolves, and it pulls heat in from your injury
- *Solute-solvent attractions way weaker* - steps 1 and 2 cost way too much, and spreading out can't make up for it, so the solute doesn't dissolve. Calcium carbonate (what coral reefs are made of) is "insoluble" in water because the attractions holding its ions together are so much stronger than what water can offer

So dissolving comes down to the attractions we have to break versus the attractions we get back.

== Electrolytes

When some substances dissolve in water, they make ions. These are called electrolytes, and we can tell them apart by whether their solution conducts electricity.

- *Electrolyte* - a substance that makes ions when it dissolves, so its solution conducts electricity
- *Nonelectrolyte* - a substance that dissolves without making ions, so its solution doesn't conduct
- *Strong electrolyte* - basically 100% of what dissolves turns into ions
- *Weak electrolyte* - only a small fraction of what dissolves turns into ions

For a solution to conduct, it needs charged particles that can move around. The more ions there are, the better it conducts. The classic way to test this is to put two electrodes in the solution connected to a light bulb, like in @fig11-cond. With ethanol (a nonelectrolyte) there are no ions, so the bulb stays off. With acetic acid (a weak electrolyte) there are a few ions, so the bulb glows dimly. With NaCl (a strong electrolyte) it's all ions, so the bulb is bright.

#fig("figures/conductivity.svg", [Testing a solution's conductivity. No ions means no current (left), a few ions means a dim bulb (middle), and all ions means a bright bulb (right)], width: 92%) <fig11-cond>

=== Ionic Electrolytes

Water is a polar molecule. The O end is partially negative, and the H ends are partially positive. That means water is attracted to ions.

- *Ion-dipole attraction* - the electrostatic attraction between an ion and a polar molecule (a molecule with a dipole)

When an ionic compound like potassium chloride is put in water, the water molecules at the surface of the crystal start tugging on the ions. As shown in @fig11-hydration, the negative O ends of the water molecules point toward the #ce("K^+") ions, and the positive H ends point toward the #ce("Cl^-") ions. The water pulls the ions off the crystal one by one, and each ion ends up surrounded by its own shell of water molecules (it's *hydrated*). Once it's hydrated, each ion moves around on its own.

#fig("figures/hydration.svg", [Potassium chloride dissolving in water. Water's O end faces each #ce("K^+") and its H ends face each #ce("Cl^-"), so every ion that leaves the crystal ends up wrapped in water molecules], width: 92%) <fig11-hydration>

- *Dissociation* - when an ionic compound dissolves, its ions separate and spread out through the solution. This is a *physical* change, since the ions were already there in the solid

#rxn("KCl(s) -> K^+(aq) + Cl^-(aq)")

Ionic compounds dissociate pretty much completely, so *every ionic compound is a strong electrolyte*. This is true even for ionic compounds that are "insoluble." Only a tiny bit of AgCl dissolves, but the tiny bit that does dissolve is all ions.

Careful! Strong and weak are about *how much of what dissolves becomes ions*, not about how much dissolves. AgCl is barely soluble, but it's still a strong electrolyte.

=== Covalent Electrolytes

Pure water conducts electricity really badly. Only about 2 out of every billion water molecules are ionized at 25 °C (this is the autoionization of water from Chapter 14):

#rxn("H2O(l) + H2O(l) <=> H3O^+(aq) + OH^-(aq)")

Some covalent (molecular) compounds also make ions, but not because the ions were already there. They *react* with water to make them. Hydrogen chloride is the classic example. Pure HCl is a gas made of molecules, with no ions at all. But a solution of HCl in water is a great conductor, because HCl gives its #ce("H^+") to water:

#rxn("HCl(aq) + H2O(l) -> H3O^+(aq) + Cl^-(aq)")

This reaction goes basically 100% of the way, so HCl is a strong acid and a strong electrolyte. Weak acids and bases (like acetic acid and ammonia) only react with water a little bit, so they only make a few ions and they're weak electrolytes. Molecular compounds that aren't acids or bases, like sugar and ethanol, don't react with water at all, so they're nonelectrolytes. All of this is summed up in @tab11-electrolytes.

#figure(
  table(
    columns: (auto, 1.3fr, 1fr),
    align: (left, left, left),
    [*Type*], [*What it is*], [*Examples*],
    [strong electrolyte], [all ionic compounds, strong acids, strong bases], [NaCl, KCl, #ce("MgCl2"), HCl, #ce("HNO3"), NaOH],
    [weak electrolyte], [weak acids and weak bases], [#ce("CH3COOH"), HF, #ce("NH3")],
    [nonelectrolyte], [molecular compounds that aren't acids or bases], [sugar (#ce("C12H22O11")), ethanol, ethylene glycol],
  ),
  caption: [Strong electrolytes, weak electrolytes and nonelectrolytes. To classify a solute, first ask if it's ionic, then ask if it's an acid or base],
) <tab11-electrolytes>

== Solubility

- *Solubility* - the maximum concentration of a solute that can dissolve in a solvent under certain conditions (like temperature and pressure). At this point, dissolving and undissolving are at equilibrium
- *Saturated solution* - has exactly as much solute as its solubility. Adding more just sits at the bottom
- *Unsaturated solution* - has *less* solute than its solubility, so more can still dissolve
- *Supersaturated solution* - has *more* solute than its solubility. This isn't stable (it's not at equilibrium), and the extra solute can come out suddenly. A soda that hasn't gone flat yet is supersaturated with #ce("CO2")
- *Dilute* and *concentrated* - just mean a low or a high concentration of solute. They're relative words with no exact cutoff

=== Solutions of Gases in Liquids

Gas particles barely attract each other, so for a gas, step 1 from @fig11-steps costs basically nothing. How soluble a gas is just depends on how well it gets along with the solvent. For example, #ce("O2") is about 3 times more soluble in water than helium, but about 20 times more soluble in hexane than in water, since nonpolar #ce("O2") likes a nonpolar solvent better.

Two things change how much gas dissolves: temperature and pressure.

==== Temperature

Gases get *less* soluble as the temperature goes up. You can see this for every gas in @fig11-gassol. That's why a warm soda goes flat faster than a cold one, and why bubbles show up on the inside of a glass of cold water as it warms up (that's air coming out of solution).

#fig("figures/gas-solubility.svg", [Solubility of some gases in water at 1 atm of the gas. Every curve goes down as the temperature goes up], width: 82%) <fig11-gassol>

This matters a lot for fish. Factories and power plants often use river water for cooling and dump it back in warmer. This is called *thermal pollution*. The warm water holds less dissolved #ce("O2"), and if it drops too low, fish can't get enough and die.

==== Pressure

Gases get *more* soluble as the pressure of the gas above the liquid goes up. A soda is bottled under high #ce("CO2") pressure, so lots of #ce("CO2") dissolves. When you open it, the pressure drops, the #ce("CO2") isn't as soluble anymore, and it comes out as bubbles.

For gases that don't react with the solvent, the solubility is directly proportional to the gas's partial pressure. This is *Henry's law*:

$ C_g = k P_g $

- $C_g$ - the solubility of the gas (usually in mol/L)
- $P_g$ - the partial pressure of the gas above the solution
- $k$ - Henry's law constant. It depends on the gas, the solvent and the temperature

Since it's a direct proportion, doubling the pressure doubles the solubility. So if we know the solubility at one pressure, we can get it at another with $C_2 = C_1 times P_2 \/ P_1$.

*Ex.* At 20 °C, the solubility of #ce("O2") in water exposed to pure #ce("O2") at 101.3 kPa is #box[$1.38 times 10^(-3)$ mol/L]. What is its solubility when the partial pressure of #ce("O2") is 20.7 kPa (about what it is in air)?

*Solution*

+ Henry's law constant from the first set of numbers:
  $ k = C_g / P_g = (1.38 times 10^(-3) "mol/L")/(101.3 "kPa") = 1.36 times 10^(-5) "mol" \/ ("L" dot "kPa") $
+ Use k at the new pressure:
  $ C_g = 1.36 times 10^(-5) "mol" \/ ("L" dot #x("kPa")) times #xq("20.7", "kPa") = #ans[$2.82 times 10^(-4)$ mol/L] $

The pressure went down by a factor of about 5, so the solubility went down by about 5 too. (You can also skip finding k and just do $1.38 times 10^(-3) "mol/L" times (20.7 #x("kPa"))/(101.3 #x("kPa"))$, which gives the same answer.)

*Ex.* A type of trout needs at least 7.5 mg/L of dissolved #ce("O2") to thrive. Could it live in a stream at 30.0 °C where the partial pressure of #ce("O2") is 0.17 atm?

*Solution*

+ Read the #ce("O2") curve in @fig11-gassol at 30 °C: about $1.2 times 10^(-3)$ mol/L at 1 atm. So $k = 1.2 times 10^(-3) "mol" \/ ("L" dot "atm")$
+ Solubility at 0.17 atm:
  $ C_g = 1.2 times 10^(-3) "mol" \/ ("L" dot #x("atm")) times #xq("0.17", "atm") = 2.04 times 10^(-4) "mol/L" $
+ Convert to mg/L with the molar mass of #ce("O2") (32.00 g/mol):
  $ (2.04 times 10^(-4) #x("mol"))/"L" times (32.00 #x("g"))/(1 #x("mol")) times (1000 "mg")/(1 #x("g")) = #ans[6.5 mg/L] $

#align(center, ans[No. 6.5 mg/L is below the 7.5 mg/L the trout needs])

==== Divers and "The Bends"

Pressure underwater goes up by about 1 atm for every 10 m you go down. A scuba diver breathing compressed air at depth has a lot more gas (especially #ce("N2")) dissolved in their blood, because of Henry's law. If they come up too fast, the pressure drops fast and the gas comes out of their blood as bubbles, just like opening a soda. That's *decompression sickness* ("the bends"), and it can cause anything from joint pain to paralysis. Divers prevent it by coming up slowly and stopping on the way, so the extra gas leaves gradually.

==== When Henry's Law Doesn't Work

Henry's law only works when the gas doesn't react with the solvent. Ammonia is *way* more soluble in water than Henry's law predicts, because it reacts with water:

#rxn("NH3(aq) + H2O(l) <=> NH4^+(aq) + OH^-(aq)")

Every #ce("NH3") that reacts gets taken out of the dissolved #ce("NH3"), so more can dissolve to replace it. #ce("CO2") and #ce("SO2") do the same thing a little bit, since they react with water to make acids.

Gases can also be supersaturated, and that can be dangerous. In 1986, Lake Nyos in Cameroon suddenly released a huge amount of #ce("CO2") that had built up dissolved in its deep water. #ce("CO2") is denser than air, so it flowed down into the valley and killed more than 1700 people. Today, pipes vent the gas out of the lake slowly so it can't build up again.

=== Solutions of Liquids in Liquids

- *Miscible* - two liquids that mix in all proportions. Ethanol, sulfuric acid and ethylene glycol (antifreeze) are all miscible with water
- *Immiscible* - two liquids that don't mix and form separate layers. Oil, gasoline, benzene and carbon tetrachloride are immiscible with water
- *Partially miscible* - two liquids that dissolve in each other a moderate amount. Bromine and water are like this. They form two layers: water saturated with bromine on top, and bromine saturated with water on the bottom

The rule for which liquids mix is *like dissolves like*. Liquids with similar polarity are usually miscible. Water and ethanol are both polar and both hydrogen bond, so they mix. Oil is nonpolar, so it can't make attractions with water that are anywhere near as strong as water's hydrogen bonds to itself (that's the step 2 cost from @fig11-steps being way too big). So oil and water stay separate, and the less dense oil floats on top.

"Immiscible" doesn't mean *exactly* zero. Even oil and water dissolve in each other a tiny bit. It's really a scale from "barely at all" to "completely."

=== Solutions of Solids in Liquids

How much solid dissolves also depends on temperature. Most solids get *more* soluble as the temperature goes up, which is the opposite of gases. @fig11-solsol shows the solubility of some ionic compounds in water from 0 to 100 °C.

#fig("figures/solid-solubility.svg", [Solubility of some ionic compounds in water. Most go up with temperature, but the amount changes a lot from compound to compound. NaCl barely changes, #ce("Ce2(SO4)3") goes down, and #ce("Na2SO4") goes up and then down. Any point on a curve is a saturated solution. Values are approximate], width: 92%) <fig11-solsol>

There's a lot going on in that graph:

- *#ce("KNO3")* - its solubility shoots up with temperature (about 14 g at 0 °C to almost 250 g at 100 °C per 100 g of water)
- *NaCl* - barely changes at all, which is why heating water doesn't help much to dissolve more salt
- *#ce("Ce2(SO4)3")* - gets *less* soluble as it gets hotter, so not every solid follows the trend
- *#ce("Na2SO4")* - goes up until about 32 °C, then slowly goes down

The curve for each compound is where its solution is saturated. A point *below* the curve is unsaturated, and a point *above* it is supersaturated. The two points marked in @fig11-solsol are both at 80 °C and are both compared to the #ce("KNO3") curve.

*Ex.* A solution of 110 g of #ce("KNO3") in 100 g of water is saturated at 60 °C. If it's cooled to 20 °C, how much #ce("KNO3") crystallizes out?

*Solution*

+ Read @fig11-solsol: at 20 °C, only about 31.6 g of #ce("KNO3") dissolves in 100 g of water
+ Everything over that has to come out of solution:
  $ 110 "g" - 31.6 "g" = #ans[about 78 g of #ce("KNO3")] $

That's actually how chemists purify solids (*recrystallization*). Dissolve the solid in hot solvent, cool it down, and the pure crystals come out while most impurities stay dissolved.

If you cool a saturated solution *really* carefully, sometimes the extra solute doesn't come out, and you get a supersaturated solution. It's not stable. Drop in a tiny "seed" crystal or shake it, and all the extra solute crystallizes at once. Reusable hand warmers work like this. They hold a supersaturated sodium acetate solution, and clicking the little metal disk inside starts the crystallization. Crystallizing is exothermic, so the pack heats up.

== Colligative Properties

Some properties of a solution change just because solute is in it. The four big ones are vapor pressure lowering, boiling point elevation, freezing point depression and osmotic pressure.

- *Colligative property* - a property of a solution that depends only on the *number* of solute particles, not on what the particles are

So a mole of sugar particles and a mole of ethylene glycol particles in the same amount of water lower the freezing point by the same amount. It doesn't matter that they're totally different molecules.

=== Mole Fraction and Molality

Molarity (mol/L) has a problem for colligative properties. The volume of a solution changes when the temperature changes (liquids expand when heated), so the molarity changes too, even though the amount of solute didn't. And temperature is exactly what we're changing when we boil or freeze something! So we use two concentration units that are based on *mass* and *moles* instead, since those don't change with temperature.

- *Mole fraction ($X$)* - the moles of one component divided by the total moles of everything in the solution
  $ X_A = ("mol" A)/("total mol") $
  It has no units, and all the mole fractions in a solution add up to 1
- *Molality ($m$)* - the moles of solute per *kilogram of solvent*
  $ m = ("mol solute")/("kg solvent") $
  The unit is mol/kg, written as m ("molal")

Careful! Molality is per kg of *solvent*, not per kg of solution, and not per liter. Don't mix up molarity (M) and molality (m)!

*Ex.* An antifreeze solution is made from 2.22 kg of ethylene glycol, #ce("C2H4(OH)2") (62.07 g/mol), and 2.00 kg of water. Find (a) the mole fraction of ethylene glycol and (b) the molality.

*Solution*

+ Moles of ethylene glycol and water:
  $ 2220 #x("g") times (1 "mol")/(62.07 #x("g")) = 35.8 "mol" #h(2em) 2000 #x("g") times (1 "mol")/(18.02 #x("g")) = 111 "mol" $
+ Mole fraction of ethylene glycol:
  $ X = (35.8 #x("mol"))/(35.8 #x("mol") + 111 #x("mol")) = #ans[0.244] $
+ Molality, using kg of *water* only:
  $ m = (35.8 "mol")/(2.00 "kg") = #ans[17.9 m] $

*Ex.* What is the molality of a 0.556 M glucose solution (#ce("C6H12O6"), 180.16 g/mol) that has a density of 1.04 g/mL?

*Solution*

Molarity is per liter of *solution*, so pretend we have exactly 1 L of it and find how much of that is water.

+ Mass of 1 L of solution:
  $ 1000 #x("mL") times (1.04 "g")/(1 #x("mL")) = 1040 "g" $
+ Mass of glucose in that 1 L:
  $ 0.556 #x("mol") times (180.16 "g")/(1 #x("mol")) = 100.2 "g" $
+ The rest is water: 1040 g − 100.2 g = 939.8 g = 0.9398 kg
  $ m = (0.556 "mol")/(0.9398 "kg") = #ans[0.592 m] $

For dilute water solutions, molality and molarity end up pretty close (0.592 vs. 0.556 here), since 1 L of solution is mostly about 1 kg of water.

=== Vapor Pressure Lowering

Back in Chapter 10, every liquid has a vapor pressure, which is the pressure of its vapor when evaporation and condensation are balanced. If we dissolve a *nonvolatile* solute (one that doesn't evaporate itself, like sugar or salt) in a liquid, the vapor pressure goes *down*.

You can see why in @fig11-vp. Only the solvent molecules at the surface can escape. In the solution, some of the surface is taken up by solute particles, so fewer solvent molecules are in a spot to evaporate. Solvent molecules are also attracted to the solute, which holds them back a little more. Condensation isn't affected, so the balance happens at a lower vapor pressure.

#fig("figures/vapor-pressure.svg", [Why a nonvolatile solute lowers vapor pressure. Solute particles take up some of the surface and hold on to the solvent, so fewer solvent molecules escape into the vapor], width: 90%) <fig11-vp>

The amount it goes down follows *Raoult's law*:

$ P_A = X_A P_A^* $

- $P_A$ - the vapor pressure of component A above the solution
- $X_A$ - the mole fraction of A in the solution
- $P_A^*$ - the vapor pressure of pure A

For a solution where only the solvent evaporates, the whole vapor pressure is just $P_"solution" = X_"solvent" P_"solvent"^*$. Since $X_"solvent"$ is always less than 1, the vapor pressure is always lower than pure solvent's. And since $X_"solvent" = 1 - X_"solute"$, the *drop* in vapor pressure is $Delta P = X_"solute" P_"solvent"^*$. That only depends on how many solute particles there are, so it's a colligative property.

*Ex.* What is the vapor pressure of a solution of 92.1 g of glycerin, #ce("C3H5(OH)3") (92.09 g/mol, nonvolatile), in 184.4 g of ethanol, #ce("C2H5OH") (46.07 g/mol), at 40 °C? Pure ethanol's vapor pressure at 40 °C is 0.178 atm.

*Solution*

+ Moles of each:
  $ 92.1 #x("g") times (1 "mol")/(92.09 #x("g")) = 1.00 "mol glycerin" #h(2em) 184.4 #x("g") times (1 "mol")/(46.07 #x("g")) = 4.00 "mol ethanol" $
+ Mole fraction of the solvent (ethanol):
  $ X_"ethanol" = (4.00 #x("mol"))/(1.00 #x("mol") + 4.00 #x("mol")) = 0.800 $
+ Raoult's law:
  $ P_"solution" = 0.800 times 0.178 "atm" = #ans[0.142 atm] $

=== Distillation of Solutions

- *Distillation* - separating the parts of a solution by boiling it, using the fact that some parts are more volatile (evaporate more easily) than others

If *both* liquids in a solution are volatile, Raoult's law applies to each one, and the vapor ends up with more of the more volatile liquid than the solution has. So if you boil the solution, collect the vapor and condense it, the liquid you get is richer in the more volatile part. Do this over and over (or in a tall column where it happens many times on the way up), and you can separate the liquids pretty well. That's *fractional distillation*.

This is how we make whiskey stronger than what fermentation alone can give, purify water, and refine crude oil. In an oil refinery, crude oil is heated at the bottom of a huge tower. The smallest, most volatile molecules (like the ones in gasoline) rise all the way to the top before condensing, and heavier ones like kerosene, diesel and fuel oil condense at lower levels.

=== Boiling Point Elevation

A liquid boils when its vapor pressure equals the pressure around it (Chapter 10). A nonvolatile solute lowers the vapor pressure, so the solution has to get *hotter* than the pure solvent before its vapor pressure reaches the outside pressure. So the boiling point goes up.

$ Delta T_b = K_b m $

- $Delta T_b$ - how much the boiling point goes *up*
- $K_b$ - the *boiling point elevation constant*. It's different for every solvent (in °C/m), and it's in @tab11-k
- $m$ - the molality of the solute particles

Remember $Delta T_b$ is a change, so the new boiling point is the normal boiling point *plus* $Delta T_b$.

#figure(
  table(
    columns: (1.5fr, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    [*Solvent*], [*Boiling point (°C)*], [*$K_b$ (°C/m)*], [*Freezing point (°C)*], [*$K_f$ (°C/m)*],
    [water], [100.0], [0.512], [0.0], [1.86],
    [acetic acid], [118.1], [3.07], [16.6], [3.9],
    [benzene], [80.1], [2.53], [5.5], [5.12],
    [chloroform], [61.26], [3.63], [−63.5], [4.68],
    [nitrobenzene], [210.9], [5.24], [5.67], [8.1],
  ),
  caption: [Boiling point elevation and freezing point depression constants for some solvents. The boiling and freezing points are at 1 atm],
) <tab11-k>

*Ex.* What is the boiling point of a solution of 92.1 g of iodine, #ce("I2") (253.8 g/mol), in 800.0 g of chloroform, #ce("CHCl3")? Assume the #ce("I2") is nonvolatile.

*Solution*

+ Moles of #ce("I2"):
  $ 92.1 #x("g") times (1 "mol")/(253.8 #x("g")) = 0.363 "mol" $
+ Molality (800.0 g = 0.8000 kg of chloroform):
  $ m = (0.363 "mol")/(0.8000 "kg") = 0.454 "m" $
+ Boiling point elevation, with $K_b$ for chloroform from @tab11-k:
  $ Delta T_b = 3.63 "°C" \/ #x("m") times 0.454 #x("m") = 1.65 "°C" $
+ Add it to chloroform's normal boiling point:
  $ 61.26 "°C" + 1.65 "°C" = #ans[62.91 °C] $

=== Freezing Point Depression

Solutions also freeze at a *lower* temperature than the pure solvent. When a solution freezes, the crystals that form are almost always pure solvent, and the solute gets left behind in the liquid. The solute particles get in the way of the solvent molecules lining up into a crystal, so we have to cool it down more before it freezes.

$ Delta T_f = K_f m $

- $Delta T_f$ - how much the freezing point goes *down*
- $K_f$ - the *freezing point depression constant* for the solvent (also in @tab11-k)
- $m$ - the molality of the solute particles

This time we *subtract* $Delta T_f$ from the normal freezing point.

*Ex.* What is the freezing point of a 0.33 m solution of a nonvolatile nonelectrolyte in benzene?

*Solution*

+ $ Delta T_f = 5.12 "°C" \/ #x("m") times 0.33 #x("m") = 1.7 "°C" $
+ Subtract it from benzene's normal freezing point:
  $ 5.5 "°C" - 1.7 "°C" = #ans[3.8 °C] $

Let's go back to the antifreeze from the mole fraction section (17.9 m ethylene glycol in water). Its freezing point drops by $1.86 times 17.9 = 33.3$ °C, so it freezes at −33.3 °C instead of 0 °C, and its boiling point goes up by $0.512 times 17.9 = 9.2$ °C, so it boils at 109.2 °C. That's why antifreeze is in car radiators all year. It keeps the coolant from freezing in the winter *and* from boiling over in the summer.

==== De-icing

This is also why we put salt on icy roads. The salt dissolves in the thin layer of water on the ice and lowers its freezing point, so the ice melts even though it's below 0 °C. #ce("CaCl2") and #ce("MgCl2") work better than NaCl, because each formula unit makes *three* ions instead of two (more on that in the electrolytes section at the end), and they're less corrosive, so they're often mixed in with rock salt. Salts eat away at metal, though, so airplanes are de-iced with glycols (ethylene glycol or propylene glycol) instead. Freezing point depression is also why seawater stays liquid in polar oceans below 0 °C.

=== Phase Diagram for a Solution

All of these effects can be shown on one phase diagram (phase diagrams are from Chapter 10). In @fig11-phase, the solid black lines are the pure solvent and the dashed orange lines are the solution.

#fig("figures/phase-diagram.svg", [Phase diagram of a pure solvent (solid) and a solution of a nonvolatile solute (dashed). The solution's liquid-gas curve is lower (ΔP), so at 1 atm it boils higher (ΔT#sub[b]) and freezes lower (ΔT#sub[f])], width: 85%) <fig11-phase>

- *The liquid-gas line moves down.* At any temperature, the solution's vapor pressure is lower. That's ΔP, vapor pressure lowering
- *So the boiling point moves right.* Follow the 1 atm line across. The solution's liquid-gas line crosses it at a higher temperature. That's $Delta T_b$
- *The solid-liquid line moves left.* The solution freezes at a lower temperature at 1 atm. That's $Delta T_f$
- *The solid-gas line doesn't move.* The solid that forms is pure solvent with no solute in it, so going between solid and gas is the same as for the pure solvent

Notice that the freezing point drops by more than the boiling point goes up. For water, $K_f$ (1.86) is more than 3 times $K_b$ (0.512), so it's true there too.

=== Osmosis and Osmotic Pressure of Solutions

- *Semipermeable membrane* - a membrane that lets some molecules through but not others. Usually it lets small solvent molecules like water through, but blocks bigger solute particles
- *Osmosis* - the net flow of solvent through a semipermeable membrane, from the *less* concentrated side into the *more* concentrated side
- *Osmotic pressure ($Pi$)* - the pressure needed to stop osmosis

Look at @fig11-osmosis. Pure water and a solution are on two sides of a U-tube, with a semipermeable membrane at the bottom. Water molecules hit the membrane from both sides, but on the solution side some of the membrane is "blocked" by solute particles, so water goes from the pure water side to the solution side faster than it comes back. The level on the solution side goes up. As it rises, the extra height of liquid pushes back, and eventually it pushes hard enough that the flow is the same in both directions. The pressure of that extra height is the osmotic pressure.

#fig("figures/osmosis.svg", [Osmosis in a U-tube. Water moves through the membrane into the solution (a) until the extra height of the solution pushes back hard enough to balance the flow (b). That pressure is the osmotic pressure Π], width: 90%) <fig11-osmosis>

The equation looks a lot like the ideal gas law:

$ Pi = M R T $

- $Pi$ - osmotic pressure (in atm when we use this R)
- $M$ - the *molarity* of the solute particles (mol/L)
- $R$ - 0.08206 L·atm/(mol·K)
- $T$ - temperature in *kelvin*

Careful! This one uses molarity, not molality.

*Ex.* What is the osmotic pressure of a 0.30 M glucose solution at body temperature (37 °C)?

*Solution*

+ T = 37 + 273.15 = 310.15 K
+ $ Pi = M R T = (0.30 #x("mol"))/#x("L") times 0.08206 #x("L") dot "atm" \/ (#x("mol") dot #x("K")) times #xq("310.15", "K") = #ans[7.6 atm] $

7.6 atm from a pretty dilute solution! Osmotic pressures are big, and that's what makes osmotic pressure the most sensitive colligative property to measure.

==== Reverse Osmosis

If we push on the solution side with *more* than the osmotic pressure, solvent gets forced the other way, out of the solution and into the pure solvent. That's *reverse osmosis*. It's how a lot of places turn seawater into drinking water (*desalination*), and it's how water purifiers under sinks work. There are even small hand-pump versions for hikers and the military.

==== Osmosis in Cells

Cell membranes are semipermeable, so osmosis happens in our bodies all the time. Blood has an osmotic pressure of about 7.7 atm, so anything injected into the blood (like an IV) needs to match it. As shown in @fig11-cells:

- *Isotonic* - same osmotic pressure as the cell. Water goes in and out at the same rate, so the cell stays normal. IV fluids are isotonic
- *Hypotonic* - lower osmotic pressure than the cell (more dilute). Water goes *into* the cell, so it swells and can burst (*hemolysis*)
- *Hypertonic* - higher osmotic pressure than the cell (more concentrated). Water goes *out* of the cell, so it shrivels up (*crenation*)

#fig("figures/cells.svg", [Red blood cells in three solutions. Water flows toward the side with more solute, so cells swell in a hypotonic solution and shrivel in a hypertonic one], width: 90%) <fig11-cells>

This is also why a limp carrot gets crispy again in water (water flows in), and why a cucumber in salty brine shrinks into a pickle (water flows out).

=== Determination of Molar Masses

Since colligative properties depend on the number of solute particles, we can flip them around to count the particles. If we know the mass of solute we dissolved and measure something like the freezing point, we can figure out how many moles that mass was, which gives us the molar mass. The plan is always the same:

#align(center)[measured ΔT or Π #sym.arrow.r molality or molarity #sym.arrow.r moles #sym.arrow.r molar mass = g/mol]

*Ex.* A solution of 4.00 g of a nonelectrolyte in 55.0 g of benzene freezes at 2.32 °C. What is the molar mass of the solute?

*Solution*

+ Find $Delta T_f$. Benzene normally freezes at 5.5 °C:
  $ Delta T_f = 5.5 "°C" - 2.32 "°C" = 3.2 "°C" $
+ Solve $Delta T_f = K_f m$ for the molality:
  $ m = (Delta T_f)/K_f = (3.18 #x("°C"))/(5.12 #x("°C") \/ "m") = 0.621 "m" $
+ Moles of solute in 55.0 g = 0.0550 kg of benzene:
  $ 0.0550 #x("kg") times (0.621 "mol")/(1 #x("kg")) = 0.0342 "mol" $
+ Molar mass:
  $ (4.00 "g")/(0.0342 "mol") = #ans[$1.2 times 10^2$ g/mol] $

The answer only gets 2 significant figures, because 5.5 °C only goes to the tenths place, so $Delta T_f$ = 3.2 °C. (I kept the extra digit in the middle so the rounding doesn't add up.)

*Ex.* A solution of 10.0 g of hemoglobin in enough water to make 0.500 L has an osmotic pressure of 5.9 torr at 22 °C. What is the molar mass of hemoglobin?

*Solution*

+ Convert Π to atm, since that's what R uses:
  $ #xq("5.9", "torr") times (1 "atm")/(#xq("760", "torr")) = 7.8 times 10^(-3) "atm" $
+ Solve $Pi = M R T$ for the molarity, with T = 22 + 273.15 = 295.15 K:
  $ M = Pi / (R T) = (7.8 times 10^(-3) #x("atm"))/(0.08206 "L" dot #x("atm") \/ ("mol" dot #x("K")) times 295.15 #x("K")) = 3.2 times 10^(-4) "mol/L" $
+ Moles in 0.500 L:
  $ 0.500 #x("L") times (3.2 times 10^(-4) "mol")/(1 #x("L")) = 1.6 times 10^(-4) "mol" $
+ Molar mass:
  $ (10.0 "g")/(1.6 times 10^(-4) "mol") = #ans[$6.2 times 10^4$ g/mol] $

That's a huge molecule, and that's why osmotic pressure is the go-to for proteins and polymers. A 5.9 torr osmotic pressure is easy to measure, but the freezing point of this solution would only drop by about 0.0006 °C, which is basically impossible to measure.

=== Colligative Properties of Electrolytes

So far every solute was a nonelectrolyte, where one molecule dissolved is one particle in solution. But colligative properties care about the number of *particles*, and electrolytes break apart into ions. One NaCl gives two particles (#ce("Na^+") and #ce("Cl^-")), and one #ce("CaCl2") gives three (#ce("Ca^2+") and two #ce("Cl^-")). So a 1 m NaCl solution has about 2 m of particles, and it should lower the freezing point about twice as much as 1 m sugar.

- *van't Hoff factor ($i$)* - the moles of particles in solution per mole of solute dissolved

$ Delta T_b = i K_b m #h(3em) Delta T_f = i K_f m #h(3em) Pi = i M R T $

For a nonelectrolyte, $i = 1$. For a strong electrolyte, the *predicted* $i$ is just the number of ions in the formula. But what we actually measure is usually a little less, as shown in @tab11-vanthoff.

#figure(
  table(
    columns: (auto, auto, 1fr, auto, auto),
    align: (left, left, left, center, center),
    [*Solute*], [*Type*], [*Particles*], [*$i$ predicted*], [*$i$ measured*],
    [#ce("C12H22O11") (sucrose)], [nonelectrolyte], [#ce("C12H22O11")], [1], [1.0],
    [NaCl], [strong electrolyte], [#ce("Na^+"), #ce("Cl^-")], [2], [1.9],
    [HCl], [strong electrolyte (acid)], [#ce("H3O^+"), #ce("Cl^-")], [2], [1.9],
    [#ce("MgSO4")], [strong electrolyte], [#ce("Mg^2+"), #ce("SO4^2-")], [2], [1.3],
    [#ce("MgCl2")], [strong electrolyte], [#ce("Mg^2+"), 2 #ce("Cl^-")], [3], [2.7],
    [#ce("FeCl3")], [strong electrolyte], [#ce("Fe^3+"), 3 #ce("Cl^-")], [4], [3.4],
  ),
  caption: [Predicted and measured van't Hoff factors for 0.050 m solutions in water. The measured value is always a little low for electrolytes, and it's lowest when the ions have bigger charges],
) <tab11-vanthoff>

Why is it low? In 1923, Debye and Hückel explained it. Even though water surrounds the ions, a positive and a negative ion still attract each other, and sometimes they stick together for a moment as an *ion pair*. An ion pair moves around as one particle, so there are fewer particles than predicted. This happens more with bigger charges (look at #ce("MgSO4"), with +2 and −2 ions, measuring only 1.3 instead of 2) and in more concentrated solutions. The more dilute the solution, the closer $i$ gets to the predicted value. For example, 1.0 m NaCl should lower the freezing point by $2 times 1.86 times 1.0 = 3.7$ °C, but it really only drops by 3.4 °C, which works out to $i = 1.8$.

Unless a problem gives you a measured $i$, assume the ions separate completely and use the predicted $i$.

*Ex.* Seawater has about the same ion concentration as 4.2 g of NaCl dissolved in 125 g of water. Assuming the NaCl fully dissociates and the solution is ideal, what is the freezing point of seawater?

*Solution*

+ Moles of NaCl:
  $ 4.2 #x("g") times (1 "mol")/(58.44 #x("g")) = 0.0719 "mol NaCl" $
+ Each NaCl gives 2 ions:
  $ 0.0719 #x("mol NaCl") times (2 "mol ions")/(1 #x("mol NaCl")) = 0.144 "mol ions" $
+ Molality of ions (125 g = 0.125 kg):
  $ m = (0.144 "mol")/(0.125 "kg") = 1.15 "m" $
+ Freezing point depression:
  $ Delta T_f = 1.86 "°C" \/ #x("m") times 1.15 #x("m") = 2.1 "°C" $
+ Subtract from 0.0 °C:
  $ 0.0 "°C" - 2.1 "°C" = #ans[−2.1 °C] $

Compare three 0.10 m solutions in water. Glucose ($i = 1$) lowers the freezing point by 0.19 °C, NaCl ($i = 2$) by about 0.37 °C, and #ce("CaCl2") ($i = 3$) by about 0.56 °C. Same molality of *solute*, but different numbers of *particles*.

== Colloids

Mixtures come in three sizes. Compared side by side in @fig11-mixtures:

- #strong[Solution~]- particles are single molecules or ions (less than about 1 nm). It's homogeneous and clear, and nothing settles out (saltwater)
- *Suspension* - particles are big enough to see (bigger than about 1000 nm). It's cloudy, and the particles settle to the bottom if you leave it (muddy water)
- *Colloid* - in between. The particles are about 1 to 1000 nm, which is bigger than a molecule but still too small to settle out. Milk, fog and mayonnaise are colloids

#fig("figures/mixtures.svg", [A solution, a colloid and a suspension. The particle size is what's different. Colloid particles are too small to settle but big enough to scatter a beam of light], width: 92%) <fig11-mixtures>

Colloid particles are big enough to scatter light, so a lot of colloids look cloudy, like milk. If you shine a beam of light through a colloid, you can see the beam (the middle beaker in @fig11-mixtures), but in a true solution you can't. This is the *Tyndall effect*. It's why you can see a car's headlight beams in fog, or sunbeams through dusty air.

The word "colloid" was made up by Thomas Graham in 1861, from Greek words that mean "glue-like." A colloid particle can be a clump of hundreds or thousands of small molecules, or one really big molecule like a protein or a polymer (with a molar mass from a few thousand to millions of g/mol).

- *Dispersed phase* - the stuff that's in particles (like the solute of a colloid)
- *Dispersion medium* - the stuff the particles are spread through (like the solvent of a colloid)

Either one can be a solid, a liquid or a gas (except gas in gas, which always makes a solution). All the combinations are in @tab11-colloids.

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    align: (left, left, left, left),
    [*Dispersed phase*], [*Dispersion medium*], [*Examples*], [*Name*],
    [solid], [gas], [smoke, dust], [],
    [solid], [liquid], [starch in water, some inks, paints, milk of magnesia], [sol],
    [solid], [solid], [some colored gems, some alloys], [],
    [liquid], [gas], [clouds, fog, mist, sprays], [aerosol],
    [liquid], [liquid], [milk, mayonnaise, butter], [emulsion],
    [liquid], [solid], [jellies, gels, pearl, opal], [gel],
    [gas], [liquid], [foams, whipped cream, beaten egg whites], [foam],
    [gas], [solid], [pumice, floating soaps], [],
  ),
  caption: [Types of colloids. The name depends on what's dispersed and what it's dispersed in],
) <tab11-colloids>

=== Preparation of Colloidal Systems

There are two ways to make a colloid. We can break big particles down to colloid size, or we can build small particles up to colloid size.

- *Dispersion methods* - break big particles down. Paint pigments get ground up in special mills until they're colloid sized
- *Condensation methods* - build small particles (molecules or ions) up. Clouds form when water vapor condenses into droplets that are colloid sized. If the particles keep growing past colloid size, they become a precipitate instead

Some things are already the right size, so they form colloids on their own when mixed with water. Gelatin, glue, starch and powdered milk all do this.

An *emulsion* is a colloid of one liquid in another, made by shaking or blending two immiscible liquids until one breaks up into tiny droplets. They usually separate back out over time, so we add an *emulsifying agent* to keep them mixed. In milk, a protein called casein keeps the butterfat droplets spread out. In mayonnaise, stuff in the egg yolk keeps the oil spread through the vinegar. Soap is the emulsifying agent that lets water hold onto grease.

Two colloids made by condensation are worth knowing. Adding iron(III) chloride to hot water makes a red colloid of iron(III) hydroxide:

#rxn("Fe^3+(aq) + 3Cl^-(aq) + 6H2O(l) -> Fe(OH)3(s) + 3H3O^+(aq) + 3Cl^-(aq)")

And reducing a really dilute gold(III) chloride solution makes a colloid of gold metal (a *gold sol*). Michael Faraday made gold sols in the 1850s, and some of them are still colloids today!

#rxn("Au^3+ + 3e^- -> Au")

=== Soaps and Detergents

Soap is made by boiling animal fat with a strong base like NaOH. This gives glycerol and *soap*, which is a salt of a long-chain fatty acid. A typical one is sodium stearate, #ce("C17H35CO2Na").

The structure of a soap molecule is what makes it clean. As shown in @fig11-soap, it has two very different ends:

- *A long hydrocarbon tail* - nonpolar, so it's *hydrophobic* ("water fearing") and dissolves in oil and grease
- *An ionic head* - the #ce("-CO2^-") end, which is charged, so it's *hydrophilic* ("water loving") and is attracted to water

A molecule with a hydrophobic part and a hydrophilic part is *amphiphilic*. When soap meets a grease spot, the tails stick into the grease and the heads stay out in the water. The grease gets surrounded by soap molecules into a tiny ball with charged heads all over the outside. That ball is a colloid particle that water can hold onto, so the grease washes away. The heads are all negative, so the balls repel each other and don't clump back together.

#fig("figures/soap.svg", [A soap molecule (left) and how soap holds an oil droplet in water (right). The nonpolar tails stick into the oil and the ionic heads face the water, with positive ions around the outside], width: 92%) <fig11-soap>

*Detergents* are synthetic soaps with the same idea: a long nonpolar hydrocarbon chain (like #ce("C12H25")) with an ionic sulfate (#ce("-OSO3^-")) or sulfonate (#ce("-SO3^-")) group on the end. The big advantage is in *hard water*, which has a lot of #ce("Ca^2+") and #ce("Mg^2+") in it. Soap reacts with those ions to make an insoluble scum (that ring in the bathtub). Detergents don't, because their calcium and magnesium salts are soluble, so they keep working.

Soaps and detergents also get used on oil spills. Waves break the oil up into an emulsion in the ocean, and chemical dispersants (which act like detergents) were sprayed on the 2010 Deepwater Horizon spill in the Gulf of Mexico to break the oil into smaller droplets.

=== Electrical Properties of Colloidal Particles

Colloid particles are often electrically charged. Take the iron(III) hydroxide colloid from before. Its particles have fewer #ce("OH^-") ions than they need to balance the #ce("Fe^3+"), so they're positively charged, and the extra #ce("OH^-") ions floating around in the water keep the whole thing neutral.

- Most *metal hydroxide* colloids are *positive*
- Most *metal* and *metal sulfide* colloids are *negative*

Every particle in one colloid has the same charge, so they all repel each other. That's a big reason they don't clump together into big particles and settle out.

We can use these charges to clean up smoke. In a *Cottrell precipitator*, smoke passes between electrodes with a really high charge. The charged smoke particles are pulled onto the electrodes, lose their charge and fall off as dust. Factories use these to clean the smoke going out their smokestacks, and they can even collect valuable stuff from the dust. Frederick Cottrell invented it in the early 1900s and used the money from it to start a nonprofit that funds scientific research. Some home air purifiers work the same way.

=== Gels

Jell-O is a colloid. When you mix gelatin into hot water and let it cool, it sets into a *gel*.

- *Gel* - a colloid of a liquid spread through a solid. The solid makes a 3D network of fibers, and the liquid fills in the spaces

So a gelatin dessert is mostly sugary, flavored water held in place by a network of protein fibers. Some other gels:

- *Pectin* - from fruit, used to make jelly
- *Silica gel* - hydrated silicon dioxide, made by adding dilute HCl to dilute sodium silicate. Those little "do not eat" packets in shoe boxes are silica gel, used to soak up moisture
- *Canned Heat (Sterno)* - a gel of alcohol in calcium acetate that burns, used to keep food warm

#heading(level: 2, numbering: none)[Chapter 11 Summary] <summary11>

The big ideas from this chapter:

- *Dissolving* - a competition. Breaking solute-solute and solvent-solvent attractions costs energy, and making solute-solvent attractions gives it back. Spreading out always helps
- *Electrolytes* - ionic compounds and strong acids and bases are strong electrolytes, weak acids and bases are weak electrolytes, and other molecular compounds are nonelectrolytes (@tab11-electrolytes)
- *Gas solubility* - goes *down* when temperature goes up, and goes *up* with pressure (Henry's law, $C_g = k P_g$)
- *Solid solubility* - usually goes *up* with temperature (not always!)
- *Like dissolves like* - polar with polar, nonpolar with nonpolar
- *Colligative properties* - only care about how many solute particles there are
- *Molality* - $m = "mol solute" \/ "kg solvent"$. Use it for $Delta T_b$ and $Delta T_f$
- *Electrolytes in colligative problems* - multiply by $i$, the number of ions per formula unit
- *Colloids* - particles 1 to 1000 nm. They don't settle, but they scatter light (Tyndall effect)
- *Soap* - nonpolar tail in the grease, ionic head in the water

The equations to *MEMORIZE!!!* are all in @tab11-eqs.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, center, left),
    [*Property*], [*Equation*], [*Notes*],
    [Henry's law], [$C_g = k P_g$], [gas solubility is proportional to its pressure],
    [Raoult's law], [$P_"solution" = X_"solvent" P_"solvent"^*$], [uses mole fraction of the *solvent*],
    [boiling point elevation], [$Delta T_b = i K_b m$], [molality, add to the normal boiling point],
    [freezing point depression], [$Delta T_f = i K_f m$], [molality, subtract from the normal freezing point],
    [osmotic pressure], [$Pi = i M R T$], [*molarity*, T in kelvin, R = 0.08206],
  ),
  caption: [The equations for this chapter. For a nonelectrolyte, $i = 1$],
) <tab11-eqs>
