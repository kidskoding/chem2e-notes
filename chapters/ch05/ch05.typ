#import "/template.typ": *

#show: chapter.with(5)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let shu = [J/(g·°C)]
#let cfrac(c) = $(#q(c, "J"))/(#x("g") dot #x("°C"))$
#let dHf = $Delta H^degree_"f"$
#let dHrxn = $Delta H^degree_"rxn"$
#let dHc = $Delta H^degree_"c"$

= Thermochemistry

This chapter is all about energy, and mostly about heat. Every reaction from Chapter 4 either gives off heat or takes it in. Burning gas in a stove gives off heat, a hand warmer gets hot because iron is rusting inside it, and an instant cold pack gets cold because a salt dissolving in it takes heat in. *Thermochemistry* is the part of chemistry that measures how much heat goes in or out.

The chapter has three parts. First we figure out what energy and heat actually are and how to calculate heat from a temperature change. Then we measure the heat of a reaction with a calorimeter. Last, we use *enthalpy* to predict the heat of reactions we never even ran, which is where Hess's law comes in.

== Energy Basics

- *Energy* - the capacity to supply heat or do work
- *Work (w)* - moving matter against a force that opposes it, like lifting a box against gravity or a gas pushing a piston up
- *Heat (q)* - energy that moves from one thing to another because they're at different temperatures
- *Kinetic energy (KE)* - energy of motion. $"KE" = 1/2 m v^2$, so heavier and faster things have more of it
- *Potential energy (PE)* - stored energy because of position or composition. A rock at the top of a hill has it, and so do the bonds in gasoline

Energy can change from one form to another, but it's never created or destroyed. This is the *law of conservation of energy*. To understand this better, let's use a concrete example: a ball rolling down a hill and up the other side. In @fig5-kepe, the ball starts at A sitting still, so all of its energy is potential. At B (the bottom) all of that has turned into kinetic energy and the ball is moving the fastest. At C it's partway back up, so it has some of each. The bars on the right show that the total never changes. It just switches between the two forms.

#fig("figures/ke-pe.svg", [A ball rolling down a hill and up the other side. Potential energy (orange) turns into kinetic energy (blue) and back, but the total energy stays the same at A, B and C (ignoring friction)], width: 95%) <fig5-kepe>

Chemistry works the same way. The *chemical energy* in a substance is potential energy stored in how its atoms are arranged and bonded. When gasoline burns, the arrangement of the atoms in #ce("CO2") and #ce("H2O") has a lot less potential energy than gasoline and #ce("O2") did, and the difference comes out as heat and work that moves the car.

=== Energy Units

The SI unit of energy is the *joule (J)*. One joule is $1 "kg" dot "m"^2 \/ "s"^2$, which is about the energy it takes to lift a small apple 1 meter. That's tiny for chemistry, so we usually use kilojoules (kJ).

The older unit is the *calorie (cal)*. It was originally the heat needed to raise 1 g of water by 1 °C. Now it's defined as exactly 4.184 J. The Calorie on food labels (with a capital C) is actually a *kilocalorie*. All of these are compared in @tab5-units.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (center, center, left),
    [*Unit*], [*Symbol*], [*Equal to*],
    [joule], [J], [$1 "kg" dot "m"^2 \/ "s"^2$ (the SI unit)],
    [kilojoule], [kJ], [1000 J],
    [calorie], [cal], [4.184 J (exactly)],
    [nutritional Calorie], [Cal], [1 kcal = 1000 cal = 4.184 kJ],
  ),
  caption: [Energy units. The food Calorie is 1000 times bigger than the calorie, which is why the capital C matters],
) <tab5-units>

=== Thermal Energy, Temperature and Heat

- *Thermal energy* - the kinetic energy of all the atoms and molecules in a sample, moving around randomly
- *Temperature* - a measure of the *average* kinetic energy of those particles. Hotter means the particles are moving faster on average

Temperature and heat are *not* the same thing! Temperature tells you how fast the particles are moving on average. Heat is energy that moves from one thing to another. You can see the temperature part in @fig5-thermal. The water molecules on the right are at 80 °C, and they're zooming around a lot faster than the ones at 10 °C on the left.

#fig("figures/thermal.svg", [Water molecules at two temperatures. The arrows show how fast each molecule is moving. The hot water has the higher average kinetic energy, which is what a higher temperature means], width: 92%) <fig5-thermal>

Heat always flows from the hotter object to the colder one, never the other way. When a hot piece of metal touches a cold one, the fast particles in the hot one bump into the slow particles in the cold one and speed them up. The hot one slows down and the cold one speeds up until they're at the same temperature. Then there's no more net heat flow, and we say they're at *thermal equilibrium*. That's what happens in @fig5-heatflow.

#fig("figures/heat-flow.svg", [Two pieces of the same metal with the same mass touching. Heat flows from hot to cold until both reach the same temperature (thermal equilibrium)], width: 95%) <fig5-heatflow>

To keep track of where the heat goes, we split everything into two parts:

- *System* - the part we care about (usually the reaction, or the chemicals in it)
- *Surroundings* - everything else (the water, the beaker, the air, your hand)
- *Exothermic* - heat leaves the system and goes into the surroundings, so the surroundings warm up. q is negative for the system
- *Endothermic* - heat goes into the system from the surroundings, so the surroundings cool down. q is positive for the system

Notice in @fig5-exoendo that the arrows point out of the system for exothermic and into the system for endothermic. A hand warmer is exothermic. The iron powder inside is rusting, which gives off heat that goes into your hands. An instant cold pack is endothermic. Ammonium nitrate dissolving in the water inside it takes heat *from* your skin, and that's why it feels cold.

#fig("figures/exo-endo.svg", [Exothermic vs. endothermic. The sign of q is always from the point of view of the system], width: 95%) <fig5-exoendo>

The sign is always from the system's point of view. This trips a lot of people up! A reaction that makes the beaker feel hot has a *negative* q, because the reaction (the system) lost that heat to the beaker.

=== Heat Capacity and Specific Heat

Different things warm up by different amounts when you add the same heat. A metal spoon in a hot pan gets hot fast, but the water in the pan takes forever.

- *Heat capacity (C)* - the heat needed to raise the temperature of a whole object by 1 °C. Units are J/°C. It depends on how much stuff there is (a swimming pool has a way bigger heat capacity than a cup of water)
- *Specific heat (c)* - the heat needed to raise *1 gram* of a substance by 1 °C. Units are #shu. It's a property of the substance, so it doesn't matter how much you have
- *Molar heat capacity* - the heat needed to raise *1 mole* of a substance by 1 °C. Units are J/(mol·°C)

A few common specific heats are in @tab5-spec. Water's specific heat (4.184 #shu) is really high compared to almost everything else. *MEMORIZE THIS ONE!!!* It shows up in basically every problem in this chapter.

#figure(
  table(
    columns: (1fr, auto, 1fr, auto),
    align: (left, center, left, center),
    [*Substance*], [*c, #shu*], [*Substance*], [*c, #shu*],
    [water (l)], [4.184], [copper (s)], [0.385],
    [ice (s)], [2.09], [silver (s)], [0.235],
    [aluminum (s)], [0.897], [lead (s)], [0.129],
    [iron (s)], [0.449], [gold (s)], [0.129],
  ),
  caption: [Specific heats of some common substances near room temperature. Water's is about 5 to 30 times bigger than the metals'],
) <tab5-spec>

To find the heat that goes into (or out of) a sample, we use

$ q = m c Delta T $

where $Delta T = T_"final" - T_"initial"$. Each piece of this is labeled in @fig5-qmcdt. If the sample warms up, $Delta T$ is positive and q is positive (heat went in). If it cools down, both are negative (heat came out). Always do final minus initial, even if it gives you a negative number.

#fig("figures/qmcdt.svg", [The heat equation. q is the heat in joules, m is the mass in grams, c is the specific heat and ΔT is final minus initial temperature], width: 80%) <fig5-qmcdt>

Since $q = m c Delta T$, for the same heat and the same mass, a small c means a big temperature change. In @fig5-spech, I put the same 1000 J into 100 g of each substance. The water only warms up 2.4 °C, but the lead jumps up 77.5 °C! That's why a metal pan handle can burn you while the water in the pan is still cool, and why towns next to the ocean don't swing between hot and cold as much as towns in the desert. The water soaks up a ton of heat without changing temperature much.

#fig("figures/specific-heat.svg", [How much 100 g of each substance warms up when 1000 J of heat goes in. The smaller the specific heat, the bigger the temperature jump], width: 82%) <fig5-spech>

*Ex.* A flask has 800. g of water in it. It's heated from 21.0 °C to 85.0 °C. How much heat did the water absorb?

*Solution*

+ $Delta T$ = 85.0 °C − 21.0 °C = 64.0 °C, and c for water is 4.184 #shu
+ Plug into $q = m c Delta T$ and cross out the units that cancel:
  $ q = #xq("800.", "g") times #cfrac("4.184") times #xq("64.0", "°C") = #q($2.14 times 10^5$, "J") $
+ Convert to kilojoules:
  $ #xq($2.14 times 10^5$, "J") times (#q("1", "kJ"))/(#xq("1000", "J")) = #ans[214 kJ] $

The answer is positive because the water absorbed the heat (it warmed up).

*Ex.* A 15.0 g iron nail cools from 75.0 °C to 25.0 °C. How much heat does it give off?

*Solution*

+ $Delta T$ = 25.0 °C − 75.0 °C = −50.0 °C (final minus initial, so it's negative)
+ $ q = #xq("15.0", "g") times #cfrac("0.449") times (#xq("−50.0", "°C")) = #ans[−337 J] $

q is negative, which means 337 J of heat *left* the nail and went into the air around it.

We can also flip the equation around to find c, and that lets us figure out what something is made of. Every substance has its own specific heat, kind of like a fingerprint.

*Ex.* A 348 g piece of metal takes 6.64 kJ of heat to warm up from 22.4 °C to 43.6 °C. What's the metal?

*Solution*

+ Change kJ to J, since c is in joules: 6.64 kJ = 6640 J. $Delta T$ = 43.6 °C − 22.4 °C = 21.2 °C
+ Solve $q = m c Delta T$ for c:
  $ c = q / (m Delta T) = (#q("6640", "J"))/((#q("348", "g")) (#q("21.2", "°C"))) = 0.900 "J"/("g" dot "°C") $
+ Compare with @tab5-spec. As shown in @fig5-metalid, 0.900 is right next to aluminum (0.897), and nothing else is even close, so the metal is #ans[aluminum]

#fig("figures/metal-id.svg", [Identifying a metal from its specific heat. The measured value of 0.900 #shu lands right next to aluminum], width: 85%) <fig5-metalid>

== Calorimetry

- *Calorimetry* - measuring how much heat moves during a chemical or physical change
- *Calorimeter* - the device we do it in. It's insulated so (ideally) no heat gets in or out from the outside

The whole idea comes from conservation of energy. If the calorimeter is sealed off from the rest of the world, then any heat that one thing loses, something else inside has to gain. They're equal in size and opposite in sign:

$ q_"lost" + q_"gained" = 0 #h(2em) "or" #h(2em) q_"hot thing" = -q_"cold thing" $

Say you drop a hot piece of copper into some cold water. The copper cools down and the water warms up until they're the same temperature (thermal equilibrium again, like in @fig5-heatflow). Every joule the copper loses, the water picks up.

*Ex.* A 248 g piece of copper is dropped into 390. mL of water at 22.6 °C. The final temperature of the water (and the copper) is 39.9 °C. What was the starting temperature of the copper?

*Solution*

+ The water's mass is 390. g, since water's density is 1.00 g/mL. Find the heat the water gained. $Delta T$ = 39.9 °C − 22.6 °C = 17.3 °C:
  $ q_"water" = #xq("390.", "g") times #cfrac("4.184") times #xq("17.3", "°C") = #q($+2.823 times 10^4$, "J") $
+ The copper lost exactly that much heat, so $q_"copper" = -2.823 times 10^4 "J"$
+ Set up $q = m c Delta T$ for the copper. The only unknown is the starting temperature $T_i$:
  $ -28230 "J" = (248 "g") (0.385 "J"/("g" dot "°C")) (39.9 "°C" - T_i) $
+ $248 times 0.385 = 95.48$, so $39.9 - T_i = -28230 \/ 95.48 = -295.7$, and $T_i = 39.9 + 295.7 =$ #ans[336 °C]

@fig5-cuwater shows how lopsided this is. The copper dropped almost 300 degrees, but the water only went up 17.3 degrees, even though the heat was the same. The water has a bigger mass *and* about 11 times the specific heat. @fig5-balance shows the two q's side by side. One is negative, one is positive, and they add up to zero.

#fig("figures/cu-water.svg", [Hot copper dropped into cold water. Both end at 39.9 °C. The copper's temperature changes way more because copper has a much smaller specific heat and less mass than the water], width: 82%) <fig5-cuwater>

#fig("figures/heat-balance.svg", [The heat lost by the copper and the heat gained by the water are the same size with opposite signs, so they add to zero], width: 62%) <fig5-balance>

Sometimes the final temperature is the unknown instead. Then both $Delta T$'s have the same unknown in them, and you solve for it with algebra.

*Ex.* A 50.0 g piece of iron at 95.0 °C is dropped into 100.0 g of water at 20.0 °C. What's the final temperature?

*Solution*

+ The iron's heat plus the water's heat has to equal zero, and they both end at the same $T_f$:
  $ (50.0)(0.449)(T_f - 95.0) + (100.0)(4.184)(T_f - 20.0) = 0 $
+ Multiply it out: $22.45 T_f - 2132.75 + 418.4 T_f - 8368 = 0$
+ Combine like terms: $440.85 T_f = 10500.75$, so #ans[$T_f$ = 23.8 °C]
+ Check: $q_"iron" = (50.0)(0.449)(23.8 - 95.0) approx -1600 "J"$ and $q_"water" = (100.0)(4.184)(23.8 - 20.0) approx +1600 "J"$. They cancel, so it works

The final temperature is way closer to the water's starting temperature than the iron's. That's the high specific heat of water again.

=== Coffee-Cup Calorimeters

A *coffee-cup calorimeter* is literally two foam cups stacked together with a lid, a thermometer and a stirrer, as shown in @fig5-coffee. It's open to the air, so it works at constant pressure. We use it for reactions in solution, like neutralizations or something dissolving.

#fig("figures/coffee-cup.svg", [A coffee-cup calorimeter. The foam cups keep heat from leaking out, and the thermometer measures how much the solution warms up or cools down], width: 62%) <fig5-coffee>

Here, the reaction is the system, and the water it's dissolved in is the surroundings. The reaction gives heat to the solution (or takes heat from it), so

$ q_"rxn" = -q_"solution" $

We usually make two assumptions to keep the math simple: the solution has the same density as water (1.00 g/mL) and the same specific heat as water (4.184 #shu). We also ignore the tiny bit of heat the cup itself absorbs.

*Ex.* 50.0 mL of 1.00 M HCl and 50.0 mL of 1.00 M NaOH, both at 22.0 °C, are mixed in a coffee-cup calorimeter. The temperature goes up to 28.9 °C. How much heat did the reaction give off, and what's $Delta H$ per mole of water formed?

#rxn("HCl(aq) + NaOH(aq) -> NaCl(aq) + H2O(l)")

*Solution*

+ The total volume is 100.0 mL, so the mass of the solution is about 100.0 g. $Delta T$ = 28.9 °C − 22.0 °C = 6.9 °C (the jump in @fig5-neutemp)
+ Heat the solution gained:
  $ q_"solution" = #xq("100.0", "g") times #cfrac("4.184") times #xq("6.9", "°C") = #q($2.9 times 10^3$, "J") = #q("2.9", "kJ") $
+ The reaction gave that heat away, so #ans[$q_"rxn"$ = −2.9 kJ] (exothermic)
+ Moles of water made: $0.0500 "L" times 1.00 "mol/L" = 0.0500$ mol of each reactant, and the mole ratio is 1 : 1, so 0.0500 mol #ce("H2O")
+ $ (#q("−2.9", "kJ"))/(#q("0.0500", "mol")) = #ans[−58 kJ/mol] $

#fig("figures/neutral-temp.svg", [Temperature in the coffee cup during the neutralization. It jumps 6.9 °C right after mixing and then slowly drifts down as a little heat leaks out], width: 80%) <fig5-neutemp>

The accepted value is about −56 kJ/mol. Ours is a little off because of the assumptions (the solution isn't exactly water, and the cup absorbs a bit of heat).

=== Bomb Calorimeters

Coffee cups don't work for combustion, since you can't really light something on fire in a foam cup. For that, we use a *bomb calorimeter*, drawn in @fig5-bomb. The sample goes in a sealed steel container (the "bomb") filled with pure oxygen. The bomb sits in a known mass of water, and the whole thing is inside an insulated jacket. An electric spark through the ignition wires sets the sample on fire, and the thermometer measures how much the water warms up.

#fig("figures/bomb.svg", [A bomb calorimeter. The sample burns inside the sealed steel bomb, and the heat goes into the bomb and the water around it], width: 70%) <fig5-bomb>

The heat from the reaction goes into *two* things now: the water *and* the steel bomb. So we have to add both:

$ q_"rxn" = -(q_"water" + q_"bomb") #h(2em) "where" #h(1em) q_"bomb" = C_"bomb" Delta T $

The bomb's heat capacity ($C_"bomb"$, in J/°C) is measured ahead of time by burning something with a known heat of combustion. The bomb is sealed, so the volume can't change. The two kinds of calorimeters are compared in @tab5-cal.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    [], [*Coffee-cup calorimeter*], [*Bomb calorimeter*],
    [What stays constant], [pressure (open to the air)], [volume (sealed steel bomb)],
    [Used for], [reactions in solution, dissolving], [combustion],
    [Heat goes into], [the solution], [the water *and* the bomb],
    [Equation], [$q_"rxn" = -m c Delta T$], [$q_"rxn" = -(m c Delta T + C_"bomb" Delta T)$],
    [How accurate], [rough (some heat leaks out)], [very accurate],
  ),
  caption: [Coffee-cup vs. bomb calorimeters],
) <tab5-cal>

*Ex.* When 3.12 g of glucose (#ce("C6H12O6")) burns in a bomb calorimeter, the temperature goes up from 23.8 °C to 35.6 °C. The calorimeter has 775 g of water, and the bomb's heat capacity is 893 J/°C. How much heat was given off per gram and per mole of glucose?

*Solution*

+ $Delta T$ = 35.6 °C − 23.8 °C = 11.8 °C
+ Heat absorbed by the water:
  $ q_"water" = #xq("775", "g") times #cfrac("4.184") times #xq("11.8", "°C") = #q("38260", "J") $
+ Heat absorbed by the bomb:
  $ q_"bomb" = (#q("893", "J"))/(#x("°C")) times #xq("11.8", "°C") = #q("10540", "J") $
+ Add them and flip the sign: $q_"rxn" = -(38260 + 10540) "J" = -48800 "J" = -48.8 "kJ"$
+ Per gram: $(-48.8 "kJ") \/ (3.12 "g") =$ #ans[−15.6 kJ/g]
+ Per mole, the molar mass of glucose is 180.16 g/mol:
  $ #xq("3.12", "g") times (#q("1", "mol"))/(#xq("180.16", "g")) = #q("0.01732", "mol") #h(2em) (#q("−48.8", "kJ"))/(#q("0.01732", "mol")) = #ans[$-2.82 times 10^3$ kJ/mol] $

=== Measuring the Energy in Food

The Calories on a nutrition label were originally measured just like the glucose example: burn the food in a bomb calorimeter and see how much heat comes out. Now most labels estimate it from the grams of each nutrient instead. Carbohydrates and proteins give about 4 Cal/g and fats give about 9 Cal/g, which is why fatty foods are so calorie-dense. Our glucose example matches this: 15.6 kJ/g ÷ 4.184 = 3.73 Cal/g, which is close to 4.

*Ex.* A snack bar has 250 Calories. How many kilojoules is that?

*Solution*

$ #xq("250", "Cal") times (#q("4.184", "kJ"))/(#xq("1", "Cal")) = #ans[$1.05 times 10^3$ kJ] $

== Enthalpy

=== The First Law of Thermodynamics

- *Thermodynamics* - the study of energy and how it changes form, including heat and work
- *Internal energy (U)* - the total of all the kinetic and potential energy of all the particles in the system. We can't measure U directly, but we can measure how much it *changes* ($Delta U$)
- *First law of thermodynamics* - the energy of the universe is constant. Any energy the system gains, the surroundings lose (it's conservation of energy again)

There are only two ways the internal energy of a system can change: heat goes in or out, or work is done on or by the system. So

$ Delta U = q + w $

The signs are all about which way the energy goes, and they're laid out in @fig5-signs. Energy coming *into* the system is positive and energy going *out* is negative. That's true for both heat and work. All the sign rules are in @tab5-signs.

#fig("figures/q-w-signs.svg", [Signs for heat and work. Anything that adds energy to the system is positive, and anything that takes energy away is negative], width: 85%) <fig5-signs>

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (center, left, left),
    [*Quantity*], [*Positive (+) means*], [*Negative (−) means*],
    [q], [heat goes into the system (endothermic)], [heat comes out of the system (exothermic)],
    [w], [work is done *on* the system (it gets squeezed)], [the system does work (it pushes out)],
    [$Delta U$], [the system gains energy], [the system loses energy],
    [$Delta H$], [endothermic], [exothermic],
  ),
  caption: [Sign conventions for thermochemistry. Every sign is from the point of view of the system],
) <tab5-signs>

The kind of work that matters most in chemistry is *pressure–volume work*, where a gas expands and pushes back the air (or a piston) around it. As shown in @fig5-piston, the gas has to push the piston up against the outside pressure, so the system is doing work and losing energy:

$ w = -P Delta V $

The minus sign is there so that an expanding gas ($Delta V > 0$) gives a negative w. If P is in atm and V is in L, w comes out in L·atm, and 1 L·atm = 101.3 J.

#fig("figures/piston.svg", [A gas expanding against a constant outside pressure. The gas does work pushing the piston up, so w is negative for the gas], width: 80%) <fig5-piston>

*Ex.* The gas in @fig5-piston absorbs 650. J of heat and expands from 2.0 L to 5.0 L against a constant pressure of 1.00 atm. What's w, and what's $Delta U$?

*Solution*

+ $Delta V$ = 5.0 L − 2.0 L = 3.0 L, so $w = -P Delta V = -(1.00 "atm")(3.0 "L") = -3.0 "L·atm"$
+ Convert to joules:
  $ #xq("−3.0", "L·atm") times (#q("101.3", "J"))/(#xq("1", "L·atm")) = #ans[w = −304 J] $
+ The gas absorbed heat, so q = +650. J:
  $ Delta U = q + w = 650. "J" + (-304 "J") = #ans[+346 J] $

The gas took in 650 J but spent 304 J of it pushing the piston, so only 346 J actually stayed in the system.

=== State Functions

A *state function* is a property that only depends on the current state of the system (its temperature, pressure, amount and so on), not on how it got there. U, H, T, P and V are all state functions. Heat (q) and work (w) are *not*. They depend on the path.

Think about hiking up a mountain. In @fig5-state, there are two trails from the same start to the same summit. The steep trail is short, and the switchback trail is way longer. But the change in height is +1200 m either way. Height is like a state function. The distance you walked is like q and w, because it depends on the trail you took.

#fig("figures/state-function.svg", [Two trails up the same mountain, drawn as a map with height lines. The change in height is the same either way (a state function), but the distance walked depends on the path], width: 88%) <fig5-state>

This is super important for the rest of the chapter. Since $Delta H$ is a state function, it doesn't matter what steps a reaction goes through. Only the start and the end matter. That's why Hess's law works.

=== What Is Enthalpy?

Most reactions we run happen in an open container, at the constant pressure of the air. For that, chemists use a quantity called *enthalpy (H)*:

$ H = U + P V $

At constant pressure, the change in enthalpy works out to be exactly the heat that goes in or out:

$ Delta H = Delta U + P Delta V = q_p $

(The little p means "at constant pressure.") So $Delta H$ is just "the heat of the reaction" when it's done in an open container, like in a coffee-cup calorimeter. That makes it super useful.

- *Exothermic* - $Delta H < 0$. The products have less enthalpy than the reactants, and the extra comes out as heat
- *Endothermic* - $Delta H > 0$. The products have more enthalpy than the reactants, so heat has to go in

The easiest way to see this is with an *enthalpy diagram*, like in @fig5-levels. Higher up means more enthalpy. Methane burning goes *down* (it gives off 890.8 kJ), and nitrogen reacting with oxygen to make NO goes *up* (it takes in 180.5 kJ).

#fig("figures/enthalpy-levels.svg", [Enthalpy diagrams. In an exothermic reaction the products end up lower than the reactants, and in an endothermic reaction they end up higher], width: 92%) <fig5-levels>

A bomb calorimeter works at constant *volume*, not constant pressure, so it really measures $Delta U$, not $Delta H$. The difference is just the $P Delta V$ part, and it's tiny unless the moles of gas change a lot. For glucose burning (6 #ce("O2") in, 6 #ce("CO2") out) the moles of gas don't change at all, so $Delta U$ and $Delta H$ are basically the same.

=== Thermochemical Equations

A *thermochemical equation* is a balanced equation with its $Delta H$ written next to it:

#rxn("CH4(g) + 2O2(g) -> CO2(g) + 2H2O(l)")
#align(center)[$Delta H = -890.8 "kJ"$]

These are the rules for reading and using one:

+ The coefficients mean *moles*. So this says burning 1 mol of #ce("CH4") with 2 mol of #ce("O2") gives off 890.8 kJ
+ The states matter. Making #ce("H2O(l)") gives off more heat than making #ce("H2O(g)"), because the gas still has to condense to become a liquid (and that gives off heat too)
+ If you *multiply* the equation by a number, multiply $Delta H$ by the same number
+ If you *reverse* the equation, *flip the sign* of $Delta H$. If going forward gives off 285.8 kJ, going backward has to take in 285.8 kJ

Rules 3 and 4 are shown in @fig5-manip using water. Making 1 mol of liquid water from hydrogen and oxygen is −285.8 kJ. Reversing it (breaking water apart) is +285.8 kJ, and making 2 mol is twice as much, −571.6 kJ.

#fig("figures/manipulate.svg", [What happens to ΔH when you reverse or multiply a thermochemical equation. Reversing flips the sign, and doubling doubles the size], width: 95%) <fig5-manip>

*Ex.* Given #ce("H2(g) + 1/2O2(g) -> H2O(l)") with $Delta H = -285.8$ kJ, find $Delta H$ for

#rxn("2H2O(l) -> 2H2(g) + O2(g)")

*Solution*

+ The water is on the left now, so the equation is reversed: $Delta H = +285.8$ kJ
+ Everything is doubled, so $Delta H = 2(+285.8) =$ #ans[+571.6 kJ]

It's positive, which makes sense, because splitting water apart takes a lot of energy (that's why you need electricity to do it).

=== Using ΔH in Stoichiometry

$Delta H$ from a thermochemical equation works just like a mole ratio from Chapter 4. Burning 1 mol of #ce("CH4") gives off 890.8 kJ, so "−890.8 kJ per 1 mol #ce("CH4")" is a conversion factor. The path is drawn in @fig5-stoich: grams to moles like always, then moles to kJ using $Delta H$.

#fig("figures/stoich-map.svg", [Heat stoichiometry. Convert grams to moles first, then use ΔH from the thermochemical equation like a mole ratio], width: 85%) <fig5-stoich>

*Ex.* How much heat is given off when 25.0 g of methane burns?

#rxn("CH4(g) + 2O2(g) -> CO2(g) + 2H2O(l)")
#align(center)[$Delta H = -890.8 "kJ"$]

*Solution*

+ The molar mass of #ce("CH4") is 16.04 g/mol, and $Delta H$ is per 1 mol of #ce("CH4") (its coefficient is 1)
+ $ #xq("25.0", "g CH4") times (#q("1", "mol CH4"))/(#xq("16.04", "g CH4")) times (#q("−890.8", "kJ"))/(#xq("1", "mol CH4")) = #ans[$-1.39 times 10^3$ kJ] $

So 1390 kJ of heat comes out (the minus sign just means it's leaving the reaction).

*Ex.* Let's say I wanted to heat 1.00 L of water from 20.0 °C to 100.0 °C for tea using a methane (natural gas) stove. If all the heat went into the water, how many grams of methane would I need to burn?

*Solution*

+ Heat the water needs (1.00 L of water is 1000. g):
  $ q = #xq("1000.", "g") times #cfrac("4.184") times #xq("80.0", "°C") = #q($3.35 times 10^5$, "J") = #q("335", "kJ") $
+ The methane has to give off that much heat, so go from kJ to moles to grams:
  $ #xq("335", "kJ") times (#q("1", "mol CH4"))/(#xq("890.8", "kJ")) times (#q("16.04", "g CH4"))/(#xq("1", "mol CH4")) = #ans[6.03 g #ce("CH4")] $

In real life you'd need more than that, because a lot of the heat from the flame goes into the air instead of the pot.

=== Standard Enthalpy of Combustion

- *Standard state* - the form a substance is in at 1 bar of pressure and a stated temperature (usually 25 °C). For a solution, it means 1 M. The little degree sign in $Delta H^degree$ means everything is in its standard state
- *Standard enthalpy of combustion* ($#dHc$) - the enthalpy change when *1 mole* of a substance burns completely in oxygen under standard conditions

A few of these are in @tab5-comb. They're always negative, because burning always gives off heat.

#figure(
  table(
    columns: (1fr, auto, auto),
    align: (left, left, center),
    [*Substance*], [*Combustion reaction*], [*$#dHc$ (kJ/mol)*],
    [carbon (graphite)], [#ce("C(s) + O2(g) -> CO2(g)")], [−393.5],
    [hydrogen], [#ce("H2(g) + 1/2O2(g) -> H2O(l)")], [−285.8],
    [carbon monoxide], [#ce("CO(g) + 1/2O2(g) -> CO2(g)")], [−283.0],
    [methane], [#ce("CH4(g) + 2O2(g) -> CO2(g) + 2H2O(l)")], [−890.8],
    [acetylene], [#ce("C2H2(g) + 5/2O2(g) -> 2CO2(g) + H2O(l)")], [−1301.1],
    [ethanol], [#ce("C2H5OH(l) + 3O2(g) -> 2CO2(g) + 3H2O(l)")], [−1366.8],
    [methanol], [#ce("CH3OH(l) + 3/2O2(g) -> CO2(g) + 2H2O(l)")], [−726.1],
    [isooctane (gasoline)], [#ce("C8H18(l) + 25/2O2(g) -> 8CO2(g) + 9H2O(l)")], [−5461],
  ),
  caption: [Standard enthalpies of combustion at 25 °C (from Chemistry 2e). Each one is for burning 1 mole of the substance, which is why some equations have fractions],
) <tab5-comb>

Per mole, isooctane gives off the most by far, but that's mostly because one molecule of it is huge. For fuels, it's more useful to compare per *gram*, since that's how much you have to carry around. That's what @fig5-fuels shows (I divided each $#dHc$ by the molar mass). Hydrogen wins by a lot. Gasoline and methane are good. Glucose (our bodies' fuel) is the lowest, and its 15.6 kJ/g matches the bomb calorimeter example from earlier. Scientists are also working on fuels made from algae, which grow fast and can be turned into oils that burn like diesel.

#fig("figures/fuels.svg", [Heat given off per gram of fuel, from the enthalpies of combustion in @tab5-comb (and glucose from its enthalpy of formation)], width: 82%) <fig5-fuels>

=== Hess's Law

- *Hess's law* - if a reaction can be written as the sum of two or more steps, its $Delta H$ is the sum of the $Delta H$'s of the steps

This works because enthalpy is a state function (just like the height on the mountain in @fig5-state). It doesn't matter if the reaction happens in one step or five steps. The start and the end are the same, so the total $Delta H$ is the same.

This is super useful when a reaction is hard or impossible to measure directly. To understand this better, let's use a concrete example: carbon burning to make carbon monoxide (CO). You can't really measure this one, because when you burn carbon, some of the CO keeps burning into #ce("CO2"). But we *can* measure these two:

#rxn("C(s) + O2(g) -> CO2(g)")
#align(center)[$Delta H = -393.5 "kJ"$]
#rxn("CO(g) + 1/2O2(g) -> CO2(g)")
#align(center)[$Delta H = -283.0 "kJ"$]

Look at @fig5-hessco. Going straight from carbon to #ce("CO2") drops 393.5 kJ. Going through CO first has to land at the same place, so the two steps have to add up to −393.5 kJ too. The second step is −283.0 kJ, which means the first step (the one we want) has to be the rest.

#fig("figures/hess-co.svg", [Hess's law for carbon monoxide. Burning carbon straight to CO₂ or going through CO first lands at the same enthalpy, so the two paths have the same total ΔH], width: 82%) <fig5-hessco>

These are the steps I use for Hess's law problems:

+ Write the target equation, and find where each substance shows up in the given equations
+ Flip any given equation that has a target substance on the wrong side (and flip the sign of its $Delta H$)
+ Multiply equations so each target substance has the right coefficient (and multiply $Delta H$ too)
+ Add the equations up. Anything that shows up on both sides cancels
+ Check that what's left is exactly the target equation, then add up the $Delta H$'s

*Ex.* Find $Delta H$ for #ce("C(s) + 1/2O2(g) -> CO(g)") using the two equations above.

*Solution*

+ C is on the left in the first equation, which is where we want it, so keep it: #ce("C(s) + O2(g) -> CO2(g)") with $Delta H = -393.5$ kJ
+ CO needs to be on the right, but it's on the left in the second one, so reverse it and flip the sign: #ce("CO2(g) -> CO(g) + 1/2O2(g)") with $Delta H = +283.0$ kJ
+ Add them. #ce("CO2") cancels, and on the left 1 #ce("O2") minus the 1/2 #ce("O2") on the right leaves 1/2 #ce("O2"):
  #align(center)[#ce("C(s) + ") #x("O2(g)") #ce("+") #x("CO2(g)") #sym.arrow.r.long #x("CO2(g)") #ce("+ CO(g) + 1/2O2(g)")]
  That leaves #ce("C(s) + 1/2O2(g) -> CO(g)"), which is the target
+ $Delta H = -393.5 + 283.0 =$ #ans[−110.5 kJ]

*Ex.* Find $Delta H$ for #ce("N2(g) + 2O2(g) -> 2NO2(g)") from these two equations:

#rxn("N2(g) + O2(g) -> 2NO(g)")
#align(center)[$Delta H = +180.5 "kJ"$]
#rxn("2NO(g) + O2(g) -> 2NO2(g)")
#align(center)[$Delta H = -114.1 "kJ"$]

*Solution*

+ Both are already the right way around, and the coefficients already match (2 NO in both)
+ Add them. The 2 NO cancels, and the oxygens add up to 2 #ce("O2"):
  #rxn("N2(g) + 2O2(g) -> 2NO2(g)")
+ $Delta H = +180.5 + (-114.1) =$ #ans[+66.4 kJ]

@fig5-hessno2 shows this one. The first step goes way up, the second comes partway down, and the overall reaction ends up 66.4 kJ higher than it started, so it's endothermic.

#fig("figures/hess-no2.svg", [Hess's law for nitrogen dioxide. The two steps (up 180.5 kJ, then down 114.1 kJ) add up to the overall +66.4 kJ], width: 80%) <fig5-hessno2>

*Ex.* Acetylene (#ce("C2H2")) is the gas in welding torches. Find $Delta H$ for making it from its elements,

#rxn("2C(s) + H2(g) -> C2H2(g)")

using the combustion reactions in @tab5-comb.

*Solution*

+ We need three equations: carbon burning, hydrogen burning and acetylene burning. The bookkeeping is in @tab5-hessc2h2
+ Carbon: we need 2C on the left, so multiply carbon's combustion by 2: $2(-393.5) = -787.0$ kJ
+ Hydrogen: 1 #ce("H2") on the left, so use it as is: $-285.8$ kJ
+ Acetylene: it has to be on the *right*, but it's on the left in its combustion equation, so reverse it: $+1301.1$ kJ
+ Add them. The 2 #ce("CO2"), the #ce("H2O") and the 5/2 #ce("O2") all cancel, which leaves exactly the target
+ $Delta H = -787.0 - 285.8 + 1301.1 =$ #ans[+228.3 kJ]

#figure(
  table(
    columns: (1fr, auto, auto),
    align: (left, left, right),
    [*Equation used*], [*What I did*], [*ΔH (kJ)*],
    [#ce("2C(s) + 2O2(g) -> 2CO2(g)")], [carbon's combustion × 2], [−787.0],
    [#ce("H2(g) + 1/2O2(g) -> H2O(l)")], [hydrogen's combustion, as is], [−285.8],
    [#ce("2CO2(g) + H2O(l) -> C2H2(g) + 5/2O2(g)")], [acetylene's combustion, reversed], [+1301.1],
    table.cell(fill: accent-soft)[*#ce("2C(s) + H2(g) -> C2H2(g)")*], table.cell(fill: accent-soft)[*sum*], table.cell(fill: accent-soft)[*+228.3*],
  ),
  caption: [Hess's law bookkeeping for making acetylene from its elements. #ce("2CO2"), #ce("H2O") and 5/2 #ce("O2") cancel when the three equations are added],
) <tab5-hessc2h2>

The accepted value is +227.4 kJ/mol. The 0.9 kJ difference is just rounding in the measured combustion values.

=== Standard Enthalpy of Formation

- *Standard enthalpy of formation* ($#dHf$) - the enthalpy change when *1 mole* of a compound forms from its elements, with everything in its standard state
- The $#dHf$ of an *element in its standard state* is *zero* (like #ce("O2(g)"), #ce("H2(g)"), #ce("N2(g)"), C(s) as graphite and Na(s)). It makes sense, since it takes nothing to make an element out of itself

A formation equation always makes exactly 1 mole of product, so it often needs fractions. Some values are in @tab5-form.

*Ex.* Write the formation equations for ethanol (#ce("C2H5OH(l)")) and nitrogen dioxide (#ce("NO2(g)")).

*Solution*

+ Ethanol is made of C, H and O, so start from C(s), #ce("H2(g)") and #ce("O2(g)"). 1 mol of #ce("C2H5OH") needs 2 C, 6 H (3 #ce("H2")) and 1 O (1/2 #ce("O2")):
  #align(center, ans(ce("2C(s) + 3H2(g) + 1/2O2(g) -> C2H5OH(l)")))
  $#dHf = -277.6$ kJ/mol
+ #ce("NO2") needs 1 N (1/2 #ce("N2")) and 2 O (1 #ce("O2")):
  #align(center, ans(ce("1/2N2(g) + O2(g) -> NO2(g)")))
  $#dHf = +33.2$ kJ/mol

Notice the #ce("NO2") value is exactly half of the +66.4 kJ we got from Hess's law for making 2 mol of #ce("NO2"). Same reaction, same answer.

#figure(
  table(
    columns: (1fr, auto, 1fr, auto),
    align: (left, right, left, right),
    [*Substance*], [*$#dHf$ (kJ/mol)*], [*Substance*], [*$#dHf$ (kJ/mol)*],
    [C(s), #ce("O2(g)"), #ce("H2(g)"), #ce("N2(g)")], [0], [#ce("NO(g)")], [+90.25],
    [#ce("CO(g)")], [−110.5], [#ce("NO2(g)")], [+33.2],
    [#ce("CO2(g)")], [−393.5], [#ce("NH3(g)")], [−45.9],
    [#ce("H2O(l)")], [−285.8], [#ce("C2H2(g)")], [+227.4],
    [#ce("H2O(g)")], [−241.8], [#ce("C2H5OH(l)")], [−277.6],
    [#ce("NaCl(s)")], [−411.2], [#ce("C6H12O6(s)") (glucose)], [−1273.3],
  ),
  caption: [Standard enthalpies of formation at 25 °C (from Chemistry 2e). Elements in their standard states are zero],
) <tab5-form>

The two water values in @tab5-form differ by 44.0 kJ. That's the heat given off when 1 mol of water vapor condenses into liquid, which is why rule 2 of thermochemical equations says the states matter.

=== Enthalpy of Reaction from Enthalpies of Formation

This is the shortcut that makes the formation table so useful. With it, you can find $Delta H$ for basically any reaction without setting up Hess's law by hand:

$ #dHrxn = sum n #dHf ("products") - sum n #dHf ("reactants") $

where n is each substance's coefficient. It's *products minus reactants*, and don't forget to multiply by the coefficients!

Why does this work? It's actually just Hess's law in disguise. Picture any reaction as two steps, like in @fig5-formpath. First, break all the reactants apart into their elements (that's the reverse of their formation, so it's $-#dHf$ for each one). Then build the products back up from those elements (that's $+#dHf$ for each one). The elements are at zero, so the formula just adds up those two steps.

#fig("figures/formation-path.svg", [Ethanol burning, drawn as a trip through the elements. Breaking the reactants into elements takes +277.6 kJ, and building the products from elements gives off 1644.4 kJ, so the net ΔH is −1366.8 kJ], width: 92%) <fig5-formpath>

*Ex.* Use @tab5-form to find $#dHrxn$ for the combustion of ethanol:

#rxn("C2H5OH(l) + 3O2(g) -> 2CO2(g) + 3H2O(l)")

*Solution*

+ Look up each $#dHf$ and multiply by its coefficient. The bookkeeping is in @tab5-etoh. #ce("O2") is an element, so it's zero
+ Products: $2(-393.5) + 3(-285.8) = -787.0 - 857.4 = -1644.4$ kJ
+ Reactants: $1(-277.6) + 3(0) = -277.6$ kJ
+ Products minus reactants:
  $ #dHrxn = -1644.4 - (-277.6) = #ans[−1366.8 kJ] $

That's exactly the value for ethanol in @tab5-comb, so the two tables agree.

#figure(
  table(
    columns: (1fr, auto, auto, auto),
    align: (left, center, right, right),
    [*Substance*], [*n*], [*$#dHf$ (kJ/mol)*], [*n × $#dHf$ (kJ)*],
    [#ce("CO2(g)") (product)], [2], [−393.5], [−787.0],
    [#ce("H2O(l)") (product)], [3], [−285.8], [−857.4],
    table.cell(fill: accent-soft)[*products total*], table.cell(fill: accent-soft)[], table.cell(fill: accent-soft)[], table.cell(fill: accent-soft)[*−1644.4*],
    [#ce("C2H5OH(l)") (reactant)], [1], [−277.6], [−277.6],
    [#ce("O2(g)") (reactant)], [3], [0], [0],
    table.cell(fill: warn-soft)[*reactants total*], table.cell(fill: warn-soft)[], table.cell(fill: warn-soft)[], table.cell(fill: warn-soft)[*−277.6*],
  ),
  caption: [Products minus reactants for ethanol burning: −1644.4 − (−277.6) = −1366.8 kJ],
) <tab5-etoh>

*Ex.* Find $#dHrxn$ for burning glucose, and compare it to the bomb calorimeter result from earlier (−2.82 × 10#super[3] kJ/mol).

#rxn("C6H12O6(s) + 6O2(g) -> 6CO2(g) + 6H2O(l)")

*Solution*

+ Products: $6(-393.5) + 6(-285.8) = -2361.0 - 1714.8 = -4075.8$ kJ
+ Reactants: $1(-1273.3) + 6(0) = -1273.3$ kJ
+ $ #dHrxn = -4075.8 - (-1273.3) = #ans[−2802.5 kJ] $

The bomb calorimeter gave −2.82 × 10#super[3] kJ/mol, which is within 1% of this. Two totally different methods, almost the same answer!

#heading(level: 2, numbering: none)[Chapter 5 Summary] <summary5>

The equations from this chapter:

- *Heat from a temperature change* - $q = m c Delta T$, with $Delta T = T_"final" - T_"initial"$
- *Calorimetry* - $q_"lost" + q_"gained" = 0$, so $q_"rxn" = -q_"solution"$ (coffee cup) or $q_"rxn" = -(q_"water" + C_"bomb" Delta T)$ (bomb)
- *First law* - $Delta U = q + w$
- *Pressure–volume work* - $w = -P Delta V$, and 1 L·atm = 101.3 J
- *Enthalpy* - $Delta H = q_p$ (heat at constant pressure)
- *Heat stoichiometry* - grams → moles → kJ, using $Delta H$ like a mole ratio
- *From formation enthalpies* - $#dHrxn = sum n #dHf ("products") - sum n #dHf ("reactants")$

Every heat problem comes back to two ideas: energy is conserved (whatever one thing loses, something else gains), and enthalpy is a state function (only the start and the end matter).

The things to *MEMORIZE!!!*

- *Specific heat of water* - 4.184 #shu
- *Calories* - 1 cal = 4.184 J, and 1 food Calorie = 1 kcal = 4.184 kJ
- *Signs* - everything is from the system's point of view. Energy in is +, energy out is −. Exothermic is $Delta H < 0$ and endothermic is $Delta H > 0$
- *Changing an equation* - reverse it, flip the sign of $Delta H$. Multiply it, multiply $Delta H$
- *Elements in their standard state* - $#dHf = 0$
- *Products minus reactants* - for $#dHrxn$ from the formation table, times the coefficients
