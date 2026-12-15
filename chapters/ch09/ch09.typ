#import "/template.typ": *

#show: chapter.with(9)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let Ratm = $0.08206 #x("L") dot #x("atm") \/ ("mol" dot #x("K"))$

= Gases

This chapter is all about gases, which are honestly the easiest state of matter to do math with. Solids and liquids all behave differently depending on what they're made of, but almost every gas follows the same few rules no matter what it is. Helium in a balloon, the air in your lungs and the #ce("CO2") in a soda can all obey the same equation, $P V = n R T$.

The chapter goes in this order. First we figure out what gas pressure is and how to measure it. Then we build the ideal gas law one piece at a time from four simpler laws. After that we use it for stoichiometry, mixtures of gases and gas collected over water. Then we look at how fast gases spread out, and we explain *why* all of these laws work with the kinetic-molecular theory. Last, we see where the ideal gas law stops working, because real gases aren't perfect.

== Gas Pressure

- *Pressure (P)* - the force pushing on a surface divided by the area of that surface, $P = F \/ A$
- *Pascal (Pa)* - the SI unit of pressure, $1 "Pa" = 1 "N" \/ "m"^2$. It's tiny, so we usually use kilopascals (kPa)
- *Atmospheric pressure* - the pressure from the weight of all the air above us. At sea level it's about 1 atm

The same force can make a really different pressure depending on how spread out it is. Think about walking on snow. Say a 600 N person stands on a snowshoe and then in a regular boot. The snowshoe spreads the weight over 0.30 m², so the pressure is only 2.0 kPa and they stay on top. The boot puts all of it on 0.020 m², which is 15 times more pressure, so they sink. This is also why a sharp knife cuts better than a dull one!

So where does *gas* pressure come from? A gas is made of molecules flying around really fast and bumping into everything. Every time a molecule hits a wall of its container, it bounces off and gives the wall a tiny push. One push is nothing, but there are trillions of them every second, so they add up to a steady force on every part of the wall. As shown in @fig9-collisions, the pressure of a gas is just all of these hits added up.

#fig("figures/collisions.svg", [Gas pressure comes from molecules hitting the walls. Each bounce pushes on the wall a tiny bit, and trillions of bounces every second add up to a steady pressure], width: 95%) <fig9-collisions>

There are a lot of pressure units, and you have to be able to switch between all of them. They're all in @tab9-units. The big one is that 1 atm = 760 torr = 760 mm Hg = 101.325 kPa. *MEMORIZE THIS!!!* Torr and mm Hg are basically the same thing.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, center, left),
    [*Unit*], [*Symbol*], [*Equal to*],
    [standard atmosphere], [atm], [1 atm = 760 torr = 101.325 kPa],
    [torr], [torr], [1 torr = 1/760 atm],
    [millimeters of mercury], [mm Hg], [1 mm Hg ≈ 1 torr],
    [pascal], [Pa], [1 Pa = 1 N/m² (the SI unit)],
    [kilopascal], [kPa], [1 kPa = 1000 Pa],
    [bar], [bar], [1 bar = 100 kPa (a tiny bit less than 1 atm)],
    [pounds per square inch], [psi], [1 atm = 14.7 psi],
    [inches of mercury], [in. Hg], [1 atm = 29.92 in. Hg (used in US weather reports)],
  ),
  caption: [Common pressure units. The first row is the one to memorize, and every other unit can be reached from it],
) <tab9-units>

*Ex.* The barometer in a lab reads 742 torr. What is the pressure in atmospheres and in kilopascals?

*Solution*

+ Torr to atm. We want atm on top, so 760 torr goes on the bottom:
  $ #xq("742", "torr") times (#q("1", "atm"))/(#xq("760", "torr")) = #ans[0.976 atm] $
+ Torr to kPa. Same idea, using 760 torr = 101.325 kPa:
  $ #xq("742", "torr") times (#q("101.325", "kPa"))/(#xq("760", "torr")) = #ans[98.9 kPa] $

==== Barometers

A *barometer* measures atmospheric pressure. The first one was built by Evangelista Torricelli in the 1600s, and it's super simple. You fill a long glass tube with mercury, flip it upside down into a dish of mercury, and let go.

As shown in @fig9-barometer, the mercury in the tube falls a little and then stops. It leaves a vacuum at the top, so nothing is pushing down on the mercury in the tube. The air *is* pushing down on the mercury in the dish, though, and that push holds the column up. At sea level the column stops at 760 mm tall. That's literally where the unit "mm Hg" comes from. When the air pressure goes up, it pushes the column higher, and when it goes down, the column drops.

#fig("figures/barometer.svg", [A mercury barometer. The air pushing down on the dish holds up a 760 mm column of mercury at sea level, with a vacuum above it], width: 70%) <fig9-barometer>

Why mercury and not water? Mercury is really dense (13.6 g/cm³), so a short column is heavy enough to balance the air. Water is 13.6 times less dense, so a water barometer would need a column 13.6 times taller: 760 mm × 13.6 = 10,300 mm, which is about 10.3 m (34 ft). That's taller than a three-story building!

We can check that 760 mm of mercury really is 1 atm. The pressure from a column of liquid is $P = h rho g$ (height × density × the acceleration of gravity).

*Ex.* What pressure does a 760 mm column of mercury make? Mercury's density is 13.6 g/cm³, which is 13,600 kg/m³, and $g$ = 9.81 m/s².

*Solution*

+ Put everything in SI units first. 760 mm is 0.760 m
+ Plug into $P = h rho g$:
  $ P = #q("0.760", "m") times (#q("13600", "kg"))/("m"^3) times (#q("9.81", "m"))/("s"^2) = 1.01 times 10^5 "kg"/("m" dot "s"^2) $
+ A kg/(m·s²) is the same thing as N/m², which is a pascal. So the pressure is
  $ #ans[$1.01 times 10^5$ Pa = 1.00 atm] $

==== Manometers

A barometer measures the air around us. To measure the pressure of a gas inside a container, we use a *manometer*, which is a U-shaped tube with mercury in the bottom. The gas pushes on one side of the mercury, and something else pushes on the other side. The mercury moves until both sides are even, and the difference in height (h) tells you the pressure difference. There are two kinds, and they're compared in @fig9-manometers.

- *Closed-end manometer* - the far arm is sealed with a vacuum on top. Nothing pushes back, so the height difference *is* the gas pressure, $P_"gas" = h$
- *Open-end manometer* - the far arm is open to the air, so the gas is pushing against the atmosphere. You compare the gas to $P_"atm"$

#fig("figures/manometers.svg", [Three manometers. In (a) the vacuum pushes back with nothing, so h is the whole gas pressure. In the open-end ones, the mercury gets pushed away from whichever side pushes harder], width: 95%) <fig9-manometers>

The trick for open-end manometers is that the mercury gets pushed *away* from the side that pushes harder. If the mercury is higher on the open (air) side like in (b), the gas pushed it there, so the gas pressure is bigger: $P_"gas" = P_"atm" + h$. If the mercury is higher on the gas side like in (c), the air won, so $P_"gas" = P_"atm" - h$.

*Ex.* A closed-end manometer on a flask of gas shows a height difference of 312 mm Hg. What is the gas pressure in torr, atm and kPa?

*Solution*

+ For a closed-end manometer, $P_"gas" = h$, and 1 mm Hg = 1 torr, so
  #align(center, ans[312 torr])
+ Torr to atm:
  $ #xq("312", "torr") times (#q("1", "atm"))/(#xq("760", "torr")) = #ans[0.411 atm] $
+ Atm to kPa:
  $ #xq("0.411", "atm") times (#q("101.325", "kPa"))/(#xq("1", "atm")) = #ans[41.6 kPa] $

*Ex.* The air pressure in the lab is 755 torr. A gas flask is hooked up to an open-end manometer. What is the gas pressure if (a) the mercury on the open side is 23 mm higher than on the flask side, and (b) the mercury on the flask side is 41 mm higher than on the open side?

*Solution*

+ In (a), the mercury got pushed up the open side, so the gas pushes harder than the air:
  $ P_"gas" = P_"atm" + h = 755 + 23 = #ans[778 torr] $
+ In (b), the mercury got pushed up toward the flask, so the air pushes harder:
  $ P_"gas" = P_"atm" - h = 755 - 41 = #ans[714 torr] $

=== Measuring Blood Pressure

When a nurse says your blood pressure is "120 over 80," those numbers are in mm Hg. The cuff on your arm is a pressure gauge called a *sphygmomanometer* (try saying that three times fast). The cuff gets pumped up until it squeezes the artery shut, then the air is slowly let out while someone listens with a stethoscope.

- *Systolic pressure* - the top number (120). It's the pressure when the heart squeezes and pushes blood out, which is when blood first starts squirting through the cuff again
- *Diastolic pressure* - the bottom number (80). It's the pressure when the heart relaxes between beats, which is when the sound goes away

These are *gauge* pressures, meaning they're how much higher than the air around you the pressure is. So 120 mm Hg on the gauge means the blood is actually at about 760 + 120 = 880 mm Hg.

=== Meteorology, Climatology, and Atmospheric Science

Air pressure is a huge deal for the weather. Weather maps show areas of high and low pressure, and the air always flows from high pressure toward low pressure, which is what wind is. Low-pressure areas usually mean clouds, rain and storms, while high-pressure areas usually mean clear skies. The lowest sea-level pressures ever recorded happen in the middle of hurricanes.

Pressure also drops as you go up, since there's less air above you pushing down. That's why your ears pop on a plane, and why water boils at a lower temperature on a mountain. Meteorologists usually report pressure in millibars (mbar) or inches of mercury, and normal sea-level pressure is about 1013 mbar or 29.92 in. Hg.

== Relating Pressure, Volume, Amount, and Temperature: The Ideal Gas Law

A gas sample is described by four things: its pressure (P), its volume (V), its temperature (T) and how many moles of it there are (n). If you change one of them, at least one other one has to change too. The easiest way to figure out how they're connected is to hold two of them constant and see how the other two relate. That gives four simple gas laws, which we'll do one at a time and then put together.

*Temperature in every gas law has to be in kelvin!* $K = °C + 273.15$. If you use °C, the math breaks, and we'll see exactly why in a second.

=== Pressure and Temperature: Amontons's Law

If you heat a gas in a container that can't get bigger (fixed volume and fixed amount), its pressure goes up. This is *Amontons's law* (it's also called *Gay-Lussac's law*): pressure is directly proportional to kelvin temperature.

$ P prop T #h(2em) "or" #h(2em) P_1/T_1 = P_2/T_2 #h(2em) ("constant" n "and" V) $

Look at @fig9-amontons. On the left, the pressure is graphed against temperature in °C. It's a straight line, but if you extend it backwards (the dashed part), it hits zero pressure at −273.15 °C, not at 0 °C. On the right, the exact same data is graphed in kelvin, and now the line goes straight through the origin. That's what "directly proportional" means, and it's why we have to use kelvin. If you double the kelvin temperature, you double the pressure. If you doubled the °C temperature (like 10 °C to 20 °C), the pressure would barely change.

#fig("figures/amontons.svg", [Pressure vs. temperature for a gas at constant volume. In °C the line crosses zero pressure at −273.15 °C, and in kelvin it goes through the origin, so P is proportional to T only in kelvin], width: 95%) <fig9-amontons>

-273.15 °C is called *absolute zero* (0 K). It's the coldest temperature that's possible, where the molecules would basically stop moving.

*Ex.* A spray can holds gas at 2.00 atm at 20 °C. If the can gets thrown into a fire and heats up to 400 °C, what is the pressure inside? (This is why cans say "do not incinerate"!)

*Solution*

+ Convert both temperatures to kelvin. $T_1$ = 20 + 273.15 = 293.15 K and $T_2$ = 400 + 273.15 = 673.15 K
+ The can is rigid and sealed, so V and n are constant. Solve Amontons's law for $P_2$:
  $ P_2 = P_1 times T_2/T_1 = #q("2.00", "atm") times (#xq("673.15", "K"))/(#xq("293.15", "K")) = #ans[4.59 atm] $
+ The kelvin temperature went up by a factor of about 2.3, so the pressure did too. The can could burst

=== Volume and Temperature: Charles's Law

If you heat a gas that's free to expand (fixed pressure and fixed amount), its volume goes up instead. This is *Charles's law*: volume is directly proportional to kelvin temperature.

$ V prop T #h(2em) "or" #h(2em) V_1/T_1 = V_2/T_2 #h(2em) ("constant" n "and" P) $

This is why a balloon shrinks in the cold. In @fig9-charles, three different amounts of gas are heated at 1 atm. Every line is straight, and when you extend them backwards, every single one of them hits zero volume at the same spot, −273.15 °C. It doesn't matter how much gas there is or what gas it is. That's actually how absolute zero was first figured out. (Real gases turn into liquids long before they get that cold, which is why that part of the graph is only dashed.)

#fig("figures/charles.svg", [Volume vs. temperature at constant pressure for three amounts of gas. Every line extends back to zero volume at −273.15 °C, which is absolute zero], width: 82%) <fig9-charles>

*Ex.* A balloon has a volume of 2.50 L at 22 °C. It gets put in a freezer at −18 °C. What is its new volume? Assume the pressure stays the same.

*Solution*

+ Kelvin first. $T_1$ = 22 + 273.15 = 295.15 K and $T_2$ = −18 + 273.15 = 255.15 K
+ Solve Charles's law for $V_2$:
  $ V_2 = V_1 times T_2/T_1 = #q("2.50", "L") times (#xq("255.15", "K"))/(#xq("295.15", "K")) = #ans[2.16 L] $
+ Colder means smaller, so the answer makes sense

=== Volume and Pressure: Boyle's Law

If you squeeze a gas (fixed temperature and fixed amount), its pressure goes up. This is *Boyle's law*: pressure and volume are *inversely* proportional. When one goes up, the other one goes down by the same factor.

$ P prop 1/V #h(2em) "or" #h(2em) P_1 V_1 = P_2 V_2 #h(2em) ("constant" n "and" T) $

The easiest way to see why is the syringe in @fig9-boyle-syringe. Pushing the piston down to half the volume doesn't change the molecules or how fast they're going. They just have half as much room, so each part of the wall gets hit twice as often, and the pressure doubles.

#fig("figures/boyle-syringe.svg", [Squeezing a gas to half its volume. The molecules move just as fast as before, but they're packed twice as tightly, so they hit the walls twice as often and the pressure doubles], width: 78%) <fig9-boyle-syringe>

Since P and V are inversely proportional, a graph of P vs. V is a curve, not a line. As shown in @fig9-boyle-plots, it's a hyperbola, where doubling V cuts P in half. If you graph P against $1 \/ V$ instead, you get a straight line through the origin, which is how you can prove from data that it really is inverse.

#fig("figures/boyle-plots.svg", [Boyle's law data for a gas at constant temperature. P vs. V is a curve, and P vs. 1/V is a straight line], width: 95%) <fig9-boyle-plots>

*Ex.* A syringe holds 15.0 mL of air at 1.00 atm. You plug the tip and push the plunger in until the volume is 4.00 mL. What is the pressure now? Assume the temperature doesn't change.

*Solution*

+ Solve Boyle's law for $P_2$:
  $ P_2 = P_1 times V_1/V_2 = #q("1.00", "atm") times (#xq("15.0", "mL"))/(#xq("4.00", "mL")) = #ans[3.75 atm] $
+ Check: the volume went *down*, so the pressure should go *up*. It did

=== Breathing and Boyle's Law

Every breath you take is Boyle's law! Your lungs sit inside your chest, and under them is a sheet of muscle called the *diaphragm*. In @fig9-breathing, breathing in starts when the diaphragm pulls down (and your ribs move out). That makes the space your lungs are in bigger, so the lungs expand. Bigger volume means lower pressure, so the pressure in your lungs drops a little below the air outside, and air rushes in. Breathing out is the opposite. The diaphragm relaxes and moves up, the lungs get smaller, the pressure goes up above the air outside, and the air gets pushed out.

#fig("figures/breathing.svg", [Breathing is Boyle's law. Making the lungs bigger lowers the pressure inside so air flows in, and making them smaller raises the pressure so air flows out], width: 82%) <fig9-breathing>

The pressure difference is tiny, only a couple of torr, but it's enough, because air always flows from high pressure to low pressure.

=== Moles of Gas and Volume: Avogadro's Law

If you add more gas at the same temperature and pressure, the volume goes up. This is *Avogadro's law*: volume is directly proportional to the number of moles.

$ V prop n #h(2em) "or" #h(2em) V_1/n_1 = V_2/n_2 #h(2em) ("constant" P "and" T) $

So doubling the moles of gas doubles the volume. The cool part is that it doesn't matter what the gas is. *Equal volumes of any gases at the same temperature and pressure have the same number of molecules.* A liter of helium and a liter of carbon dioxide at the same T and P have the same number of molecules in them, even though the #ce("CO2") molecules are 11 times heavier.

*Ex.* A balloon holding 0.0500 mol of helium has a volume of 1.20 L. If 0.0250 mol more helium is added at the same temperature and pressure, what is the new volume?

*Solution*

+ The new amount is $n_2$ = 0.0500 + 0.0250 = 0.0750 mol
+ Solve Avogadro's law for $V_2$:
  $ V_2 = V_1 times n_2/n_1 = #q("1.20", "L") times (#xq("0.0750", "mol"))/(#xq("0.0500", "mol")) = #ans[1.80 L] $

=== The Ideal Gas Law

Now we put all four laws together. V goes up with n and with T, and it goes down with P. So V has to be proportional to $n T \/ P$, and the number that turns that into an equation is the *gas constant, R*. Rearranging gives the *ideal gas law*:

$ P V = n R T $

*This is the most important equation in the chapter!!!* Every one of the four laws is just this equation with two of the variables held constant, and they're all listed side by side in @tab9-laws.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, center, center, left),
    [*Law*], [*Equation*], [*Held constant*], [*In words*],
    [Amontons's], [$P_1 \/ T_1 = P_2 \/ T_2$], [n, V], [heat it up, pressure goes up],
    [Charles's], [$V_1 \/ T_1 = V_2 \/ T_2$], [n, P], [heat it up, it gets bigger],
    [Boyle's], [$P_1 V_1 = P_2 V_2$], [n, T], [squeeze it, pressure goes up],
    [Avogadro's], [$V_1 \/ n_1 = V_2 \/ n_2$], [P, T], [add gas, it gets bigger],
    [combined], [$(P_1 V_1)/(T_1) = (P_2 V_2)/(T_2)$], [n], [anything changes except the amount],
    [ideal], [$P V = n R T$], [nothing], [one sample, one set of conditions],
  ),
  caption: [The gas laws. Every one of them comes from $P V = n R T$, and T is always in kelvin],
) <tab9-laws>

The value of R depends on which units you're using, and you have to pick the one that matches your units for P and V. The common ones are in @tab9-R. The one we'll use the most is 0.08206 L·atm/(mol·K).

#figure(
  table(
    columns: (auto, 1fr),
    align: (center, left),
    [*Value of R*], [*Use it when*],
    [0.08206 L·atm/(mol·K)], [P is in atm and V is in L (the usual one)],
    [8.314 L·kPa/(mol·K)], [P is in kPa and V is in L],
    [8.314 J/(mol·K)], [you're working with energy, like molecular speeds in this chapter],
    [62.36 L·torr/(mol·K)], [P is in torr (or mm Hg) and V is in L],
    [0.08314 L·bar/(mol·K)], [P is in bar and V is in L],
  ),
  caption: [The gas constant R in different units. Pick the one whose units match the problem so everything cancels],
) <tab9-R>

*Ex.* A 12.0 L steel tank holds nitrogen gas at 3.50 atm and 25 °C. How many moles of #ce("N2") are in the tank, and how many grams is that?

*Solution*

+ T = 25 + 273.15 = 298.15 K. P is in atm and V is in L, so use R = 0.08206 L·atm/(mol·K)
+ Solve $P V = n R T$ for n:
  $ n = (P V)/(R T) = (#xq("3.50", "atm") times #xq("12.0", "L"))/(#Ratm times #xq("298.15", "K")) = #ans[1.72 mol #ce("N2")] $
  Every unit cancels except mol, which is how you know you used the right R
+ Moles to grams with the molar mass of #ce("N2") (28.02 g/mol):
  $ #xq("1.72", "mol N2") times (#q("28.02", "g N2"))/(#xq("1", "mol N2")) = #ans[48.1 g #ce("N2")] $

When a gas changes from one set of conditions to another and the amount stays the same, n and R cancel out of everything, and you get the *combined gas law*:

$ (P_1 V_1)/T_1 = (P_2 V_2)/T_2 $

You don't need to memorize the four smaller laws separately if you know this one. Just cross out whatever stays constant. If T doesn't change, the T's cancel and you have Boyle's law, and so on.

*Ex.* A weather balloon is filled with 125 L of helium at 22 °C and 754 torr. It rises to where the pressure is 266 torr and the temperature is −35 °C. What is its volume up there?

*Solution*

+ Kelvin: $T_1$ = 22 + 273.15 = 295.15 K and $T_2$ = −35 + 273.15 = 238.15 K
+ Solve the combined gas law for $V_2$:
  $ V_2 = V_1 times P_1/P_2 times T_2/T_1 = #q("125", "L") times (#xq("754", "torr"))/(#xq("266", "torr")) times (#xq("238.15", "K"))/(#xq("295.15", "K")) = #ans[286 L] $
+ The pressure dropped a lot (which makes it bigger) and the temperature dropped a little (which makes it smaller). The pressure wins, so the balloon more than doubles. Weather balloons eventually pop because of this!

Notice that the two pressures only had to be in the *same* unit as each other, since they cancel. Torr was fine. The temperatures still have to be in kelvin, though.

=== The Interdependence between Ocean Depth and Pressure in Scuba Diving

Water is way heavier than air, so the pressure goes up really fast as you go underwater. Every 10 m (about 33 ft) of seawater adds about 1 atm on top of the 1 atm of air above the ocean. So a diver at 10 m is under 2 atm in total, and a diver at 30 m is under about 4 atm.

A scuba regulator gives the diver air at the same pressure as the water around them, so their lungs don't get crushed. But this is where Boyle's law gets dangerous. If a diver at 30 m fills their lungs and then swims up to the surface while holding their breath, the pressure drops from 4 atm to 1 atm. That would make the air in their lungs try to expand to 4 times its volume, which can seriously hurt the lungs. That's why the number one rule of scuba is to never hold your breath while you go up.

*Ex.* A diver at 30 m (4.0 atm total) lets out a 0.50 L bubble of air. What is its volume when it reaches the surface (1.0 atm)? Assume the temperature stays the same.

*Solution*

$ V_2 = V_1 times P_1/P_2 = #q("0.50", "L") times (#xq("4.0", "atm"))/(#xq("1.0", "atm")) = #ans[2.0 L] $

=== Standard Conditions of Temperature and Pressure

Since the volume of a gas depends so much on T and P, chemists picked a standard set of conditions to compare gases at.

- *Standard temperature and pressure (STP)* - 273.15 K (0 °C) and 1 atm
- *Standard molar volume* - the volume of 1 mol of any ideal gas at STP, which is 22.4 L

We can get the 22.4 L straight from the ideal gas law:

$ V = (n R T)/P = (#xq("1", "mol") times 0.08206 "L" dot #x("atm") \/ (#x("mol") dot #x("K")) times #xq("273.15", "K"))/(#xq("1", "atm")) = #ans[22.4 L] $

To get a feel for how big that is, 22.4 L is a cube about 28 cm on a side, which is a little bigger than a basketball. And because of Avogadro's law, *every* gas fills that same 22.4 L per mole at STP, even though a mole of #ce("CO2") weighs 11 times more than a mole of He.

Heads up: IUPAC (the group that sets chemistry rules) changed standard pressure to 1 bar instead of 1 atm, and at 1 bar the molar volume is 22.7 L. Chemistry 2e and most US classes still use 1 atm and 22.4 L, but check which one your class uses.

== Stoichiometry of Gaseous Substances, Mixtures, and Reactions

Now that we have $P V = n R T$, we can use it to find things like the density of a gas, the molar mass of an unknown gas, the pressure of each gas in a mixture, and how much gas a reaction makes. The main idea is that the ideal gas law is just another way to get *moles*, and once you have moles, it's the same stoichiometry as Chapter 4.

=== Gas Density and Molar Mass

Density is mass over volume. For a gas, the mass is $m = n cal(M)$ (moles times the molar mass, $cal(M)$), and the volume comes from the ideal gas law, $V = n R T \/ P$. Divide them and the n cancels:

$ d = m/V = (n cal(M))/(n R T \/ P) #h(1em) => #h(1em) d = (P cal(M))/(R T) $

This tells us a few things. Heavier gases are denser (density goes up with $cal(M)$). Squeezing a gas makes it denser (higher P). And heating a gas makes it *less* dense (higher T), which is exactly why hot air balloons float.

*Ex.* What is the density of carbon dioxide at STP?

*Solution*

+ The molar mass of #ce("CO2") is 12.01 + 2(16.00) = 44.01 g/mol
+ Plug into $d = P cal(M) \/ R T$:
  $ d = (#xq("1", "atm") times #q("44.01", "g") \/ #x("mol"))/(0.08206 "L" dot #x("atm") \/ (#x("mol") dot #x("K")) times #xq("273.15", "K")) = #ans[1.96 g/L] $

Air (which is mostly #ce("N2") and #ce("O2")) acts like it has an average molar mass of about 28.96 g/mol, so its density at STP is 1.29 g/L. Any gas lighter than that floats in air, and anything heavier sinks. You can see where common gases land in @fig9-density. Helium balloons float, and #ce("CO2") from a fire extinguisher sinks and covers the fire.

#fig("figures/density.svg", [Densities of some gases at STP. Anything below the dashed line for air (1.29 g/L) floats in air, and anything above it sinks], width: 78%) <fig9-density>

We can also flip the equation around to find the molar mass of an unknown gas. Measure its mass, volume, pressure and temperature, get the moles from $P V = n R T$, and then $cal(M) = m \/ n$:

$ cal(M) = (m R T)/(P V) $

*Ex.* A 250. mL flask filled with an unknown gas at 25.0 °C and 602 torr holds 0.574 g of the gas. What is its molar mass? The gas is greenish yellow. What could it be?

*Solution*

+ Get the units ready. T = 298.15 K, V = 0.250 L, and P in atm:
  $ #xq("602", "torr") times (#q("1", "atm"))/(#xq("760", "torr")) = #q("0.792", "atm") $
+ Moles of gas from the ideal gas law:
  $ n = (P V)/(R T) = (#xq("0.792", "atm") times #xq("0.250", "L"))/(#Ratm times #xq("298.15", "K")) = 8.09 times 10^(-3) #ce("mol") $
+ Molar mass is grams over moles:
  $ cal(M) = (#q("0.574", "g"))/(8.09 times 10^(-3) #ce("mol")) = #ans[70.9 g/mol] $
+ 70.90 g/mol is exactly the molar mass of #ce("Cl2"), and chlorine is a greenish-yellow gas, so the gas is chlorine:
  #align(center, ans[#ce("Cl2")])

You can also do this with the molar mass first and then use it with an empirical formula to find a molecular formula, exactly like in Chapter 3.

=== The Pressure of a Mixture of Gases: Dalton's Law

When you mix gases that don't react with each other, each gas acts like the other ones aren't even there. Gas molecules are so far apart that they basically ignore each other. So each gas makes its own pressure, called its *partial pressure*, and the total pressure is just all of them added up. This is *Dalton's law of partial pressures*:

$ P_"total" = P_A + P_B + P_C + dots.h $

In @fig9-dalton, the nitrogen by itself makes 0.489 atm, the oxygen by itself makes 0.245 atm, and when you put both in the same container, the pressure is the sum, 0.734 atm. Each gas is still hitting the walls exactly as much as it did when it was alone.

#fig("figures/dalton.svg", [Dalton's law. Each gas in a mixture makes the same pressure it would make alone, and the total pressure is the sum of these partial pressures], width: 95%) <fig9-dalton>

*Ex.* A 10.0 L container at 25 °C holds 0.200 mol of #ce("N2") and 0.100 mol of #ce("O2"). What is the partial pressure of each gas, and what is the total pressure?

*Solution*

+ Each gas gets its own $P = n R T \/ V$. For #ce("N2"):
  $ P_("N"_2) = (#xq("0.200", "mol") times 0.08206 #x("L") dot "atm" \/ (#x("mol") dot #x("K")) times #xq("298.15", "K"))/(#xq("10.0", "L")) = #ans[0.489 atm] $
+ For #ce("O2"), it's the same thing with 0.100 mol, which is half as much, so
  #align(center, ans[$P_("O"_2) = 0.245$ atm])
+ Add them up:
  $ P_"total" = 0.489 + 0.245 = #ans[0.734 atm] $

Since the pressure of each gas is proportional to its moles, there's a faster way to split up a total pressure. The *mole fraction* ($X$) of a gas is its moles divided by the total moles:

$ X_A = n_A / n_"total" #h(3em) P_A = X_A times P_"total" $

In the last example, #ce("N2") is 0.200/0.300 = 0.667 of the moles, and 0.667 × 0.734 atm = 0.489 atm, which matches. Mole fractions always add up to 1.

*Ex.* Dry air is 20.95% #ce("O2") by moles. What is the partial pressure of oxygen in air at 760 torr?

*Solution*

+ The mole fraction is the percent as a decimal, $X_("O"_2) = 0.2095$
+ Multiply by the total pressure:
  $ P_("O"_2) = X_("O"_2) times P_"total" = 0.2095 times #q("760", "torr") = #ans[159 torr] $

That 159 torr is what your lungs actually care about. Up on a high mountain the total pressure is lower, so the partial pressure of #ce("O2") is lower too, even though air is still 21% oxygen. That's why it's hard to breathe up there.

=== Collection of Gases over Water

A really common way to collect a gas from a reaction in lab is to bubble it into an upside-down bottle full of water, like in @fig9-overwater. The gas pushes the water out of the bottle and collects at the top. The problem is that some water always evaporates into the gas, so what you collected is actually a *mixture* of your gas and water vapor.

#fig("figures/over-water.svg", [Collecting hydrogen gas over water. The gas in the bottle is a mixture of hydrogen and water vapor, so the water vapor pressure has to be subtracted from the total], width: 88%) <fig9-overwater>

If you move the bottle until the water level inside matches the water level outside, the total pressure inside equals the air pressure in the room. Then Dalton's law gives the pressure of just your gas:

$ P_"gas" = P_"total" - P_("H"_2"O") $

The water vapor pressure only depends on the temperature, and you look it up in a table like @tab9-vp. It goes up really fast as the water gets hotter, from 17.5 torr at 20 °C to 92.5 torr at 50 °C. At 100 °C it hits 760 torr, which is why water boils at 100 °C at 1 atm.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto, auto),
    align: center,
    [*T (°C)*], [*P#sub[H#sub[2]O] (torr)*], [*T (°C)*], [*P#sub[H#sub[2]O] (torr)*], [*T (°C)*], [*P#sub[H#sub[2]O] (torr)*],
    [15], [12.8], [21], [18.7], [27], [26.7],
    [16], [13.6], [22], [19.8], [28], [28.3],
    [17], [14.5], [23], [21.1], [29], [30.0],
    [18], [15.5], [24], [22.4], [30], [31.8],
    [19], [16.5], [25], [23.8], [50], [92.5],
    [20], [17.5], [26], [25.2], [100], [760.0],
  ),
  caption: [Vapor pressure of water at different temperatures. The 15 to 30 °C range covers almost every lab collection],
) <tab9-vp>

*Ex.* Zinc reacts with hydrochloric acid, #ce("Zn(s) + 2HCl(aq) -> ZnCl2(aq) + H2(g)"). The hydrogen is collected over water at 25 °C. The bottle holds 245 mL of gas, and the total pressure is 752 torr. How many grams of zinc reacted?

*Solution*

+ Take out the water vapor. From @tab9-vp, water at 25 °C is 23.8 torr:
  $ P_("H"_2) = 752 - 23.8 = 728.2 "torr" $
+ To atm:
  $ #xq("728.2", "torr") times (#q("1", "atm"))/(#xq("760", "torr")) = #q("0.9582", "atm") $
+ Moles of #ce("H2"), with V = 0.245 L and T = 298.15 K:
  $ n = (#xq("0.9582", "atm") times #xq("0.245", "L"))/(#Ratm times #xq("298.15", "K")) = 9.595 times 10^(-3) #ce("mol H2") $
+ The mole ratio is 1 Zn : 1 #ce("H2"), and the molar mass of Zn is 65.38 g/mol:
  $ 9.595 times 10^(-3) #x("mol H2") times (#xq("1", "mol Zn"))/(#xq("1", "mol H2")) times (#q("65.38", "g Zn"))/(#xq("1", "mol Zn")) = #ans[0.627 g Zn] $

If you forgot to subtract the water vapor, you'd be off by about 3%. That doesn't sound like much, but it's the difference between a right and wrong answer on a test!

=== Chemical Stoichiometry and Gases

Stoichiometry with gases works exactly like Chapter 4. The only new thing is that you can get moles from P, V and T instead of only from grams. The road map in @fig9-gasmap shows every way to get from one substance to another. No matter where you start, you always go through moles, and the mole ratio from the balanced equation is the bridge in the middle.

#fig("figures/gas-map.svg", [Gas stoichiometry road map. Grams turn into moles with the molar mass, liters of gas turn into moles with the ideal gas law, and the mole ratio connects substance A to substance B], width: 92%) <fig9-gasmap>

*Ex.* Car airbags inflate when sodium azide breaks down really fast:

#rxn("2NaN3(s) -> 2Na(s) + 3N2(g)")

How many grams of #ce("NaN3") are needed to fill a 65.0 L airbag with #ce("N2") at 1.10 atm and 25 °C?

*Solution*

+ Moles of #ce("N2") from the ideal gas law:
  $ n = (#xq("1.10", "atm") times #xq("65.0", "L"))/(#Ratm times #xq("298.15", "K")) = #q("2.922", "mol N2") $
+ Mole ratio, then the molar mass of #ce("NaN3") (22.99 + 3(14.01) = 65.02 g/mol):
  $ #xq("2.922", "mol N2") times (#xq("2", "mol NaN3"))/(#xq("3", "mol N2")) times (#q("65.02", "g NaN3"))/(#xq("1", "mol NaN3")) = #ans[127 g #ce("NaN3")] $

That's only about a quarter pound of solid making enough gas to fill the whole bag in less than a tenth of a second.

=== Avogadro's Law Revisited

When every substance you care about is a gas at the same temperature and pressure, there's a huge shortcut. By Avogadro's law, the volume of a gas is proportional to its moles. So for gases at the same T and P, *the volume ratio is the same as the mole ratio*. You can use the coefficients in the balanced equation directly on liters, without ever finding moles.

This is what Gay-Lussac noticed in the 1800s, and it's called the *law of combining volumes*. In @fig9-combining, 1 L of #ce("H2") reacts with 1 L of #ce("Cl2") to make 2 L of #ce("HCl"). The coefficients are 1, 1 and 2, and the volumes are 1, 1 and 2. Every box at the same T and P holds the same number of molecules, so counting volumes is the same as counting molecules.

#fig("figures/combining.svg", [The law of combining volumes for hydrogen and chlorine. At the same temperature and pressure, equal volumes hold equal numbers of molecules, so volumes react in the same ratio as the coefficients], width: 92%) <fig9-combining>

*Ex.* Propane burns in oxygen:

#rxn("C3H8(g) + 5O2(g) -> 3CO2(g) + 4H2O(g)")

What volume of #ce("O2") is needed to burn 4.00 L of propane, if both are measured at the same temperature and pressure? What volume of #ce("CO2") is made?

*Solution*

+ Same T and P, so liters work like moles, and the coefficients give the ratio directly:
  $ #xq("4.00", "L C3H8") times (#q("5", "L O2"))/(#xq("1", "L C3H8")) = #ans[20.0 L #ce("O2")] $
+ Same thing for #ce("CO2"):
  $ #xq("4.00", "L C3H8") times (#q("3", "L CO2"))/(#xq("1", "L C3H8")) = #ans[12.0 L #ce("CO2")] $

Careful, this shortcut *only* works for gases. You can't use it on a solid or a liquid, and it only works if everything is at the same T and P.

=== Greenhouse Gases and Climate Change

The air is mostly #ce("N2") and #ce("O2"), but some gases that are there in tiny amounts matter a lot. *Greenhouse gases* like #ce("CO2"), #ce("CH4") (methane), #ce("N2O") and water vapor let sunlight through but absorb the infrared heat that the Earth gives off. That traps heat near the surface, like a blanket. Without any greenhouse gases the Earth would be way too cold to live on, but adding more of them makes it warmer.

The amount of #ce("CO2") in the air has gone from about 280 ppm (parts per million) before the Industrial Revolution to over 420 ppm today, mostly from burning fossil fuels. Parts per million is really a mole fraction, so we can use Dalton's law on it. At 420 ppm, $X_("CO"_2) = 420 \/ 10^6 = 4.20 times 10^(-4)$, and at 1 atm the partial pressure of #ce("CO2") is only $4.20 times 10^(-4)$ atm. It's a tiny partial pressure, but it's enough to warm the whole planet.

== Effusion and Diffusion of Gases

Gas molecules are always flying around, so gases spread out on their own. If someone opens a bottle of perfume across the room, you'll smell it in a little bit without anyone fanning it toward you. There are two ways this shows up, and they're compared in @fig9-diffeff.

- *Diffusion* - two gases spreading into each other and mixing because of the random motion of their molecules (the perfume filling the room)
- *Effusion* - a gas escaping through a really tiny hole into a vacuum or another container (a balloon slowly going flat)

#fig("figures/diff-eff.svg", [(a) Diffusion: two gases mix on their own over time. (b) Effusion: a gas escapes one molecule at a time through a tiny hole], width: 95%) <fig9-diffeff>

The big question is how fast. Lighter molecules move faster (we'll see exactly why in the next section), so lighter gases effuse and diffuse faster. *Graham's law of effusion* says the rate of effusion is inversely proportional to the square root of the molar mass:

$ "rate of effusion" prop 1/sqrt(cal(M)) #h(3em) ("rate A")/("rate B") = sqrt(cal(M)_B / cal(M)_A) $

Notice the molar masses are flipped. The rate of A goes on top, but the molar mass of *B* goes on top. That's because the lighter gas is the faster one.

*Ex.* How much faster does hydrogen effuse than oxygen?

*Solution*

+ Put #ce("H2") on top, so #ce("O2")'s molar mass goes on top inside the square root:
  $ ("rate H"_2)/("rate O"_2) = sqrt((32.00 #x("g/mol"))/(2.016 #x("g/mol"))) = sqrt(15.87) = #ans[3.98] $
+ So hydrogen effuses about 4 times as fast. This is why helium and hydrogen balloons go flat so much faster than ones filled with air

Since time is the opposite of rate (if something is twice as fast, it takes half the time), the times go the other way:

$ ("time A")/("time B") = sqrt(cal(M)_A / cal(M)_B) $

*Ex.* It takes an unknown gas 4.00 times as long to effuse through a pinhole as the same amount of helium. What is the molar mass of the unknown gas? What could it be?

*Solution*

+ The unknown takes longer, so it's heavier. Use the time version:
  $ ("time"_x)/("time"_"He") = sqrt(cal(M)_x / cal(M)_"He") #h(1em) => #h(1em) 4.00 = sqrt(cal(M)_x / (4.003 "g/mol")) $
+ Square both sides and solve:
  $ cal(M)_x = (4.00)^2 times 4.003 "g/mol" = #ans[64.0 g/mol] $
+ Sulfur dioxide, #ce("SO2"), has a molar mass of 32.07 + 2(16.00) = 64.07 g/mol, so the gas is probably sulfur dioxide:
  #align(center, ans[#ce("SO2")])

A classic demo shows diffusion really well. In @fig9-nh3hcl, cotton soaked in ammonia goes in one end of a glass tube and cotton soaked in hydrochloric acid goes in the other end. The two gases diffuse toward each other, and where they meet they react to make a white ring of solid ammonium chloride, #ce("NH3(g) + HCl(g) -> NH4Cl(s)"). The ring shows up closer to the HCl end, because the lighter #ce("NH3") got farther in the same amount of time.

#fig("figures/nh3-hcl.svg", [Ammonia and hydrogen chloride diffusing toward each other in a 1.00 m tube. They meet and form a white ring of ammonium chloride closer to the HCl end, since ammonia is lighter and moves faster], width: 90%) <fig9-nh3hcl>

*Ex.* Where should the ring form in a 1.00 m tube?

*Solution*

+ Ratio of the speeds, using #ce("NH3") = 17.03 g/mol and HCl = 36.46 g/mol:
  $ ("rate NH"_3)/("rate HCl") = sqrt(36.46 / 17.03) = 1.463 $
+ In the same time, #ce("NH3") goes 1.463 times as far as HCl. Out of every 1 + 1.463 = 2.463 parts of tube, #ce("NH3") covers 1.463 of them:
  $ (1.463)/(2.463) times #q("100", "cm") = #ans[59.4 cm from the #ce("NH3") end] $

In a real tube the ring shows up close to this spot. It's not perfect, because the gases are diffusing through air and bumping into air molecules, not effusing through a hole. But Graham's law gets the right idea.

=== Use of Diffusion for Nuclear Energy Applications: Uranium Enrichment

Graham's law has a really important real-world use. Natural uranium is only about 0.72% uranium-235, the isotope that actually works as nuclear fuel. The other 99.3% is uranium-238. Most reactors need fuel that's 3 to 5% U-235, so the U-235 has to be concentrated, which is called *enrichment*.

Isotopes are chemically identical, so you can't separate them with a reaction. But they have slightly different masses. If uranium is turned into the gas uranium hexafluoride, #ce("UF6"), then #ce("^235UF6") (349.0 g/mol) effuses a tiny bit faster than #ce("^238UF6") (352.0 g/mol):

$ ("rate" ""^235 "UF"_6)/("rate" ""^238 "UF"_6) = sqrt(352.0 / 349.0) = 1.0043 $

That's only 0.43% faster, which is almost nothing. So the gas has to be pushed through porous barriers over and over again. Each stage raises the U-235 a tiny bit, and it takes over a thousand stages in a row to get to reactor fuel. (Today most enrichment uses centrifuges instead, which take a lot less energy.)

== The Kinetic-Molecular Theory

So far, all the gas laws have just been things people measured. The *kinetic-molecular theory* (KMT) explains *why* they work by thinking about what the molecules are doing. It's a model of an "ideal" gas built on five ideas.

+ Gases are made of molecules that are always moving, in straight lines, until they hit something
+ The molecules are really tiny compared to the distances between them. A gas is mostly empty space
+ The pressure of a gas comes from the molecules hitting the walls of the container
+ The molecules don't attract or repel each other or the walls. Their collisions are *elastic*, meaning no energy gets lost when they bounce
+ The average kinetic energy of the molecules is proportional to the kelvin temperature

That last one is the big one. Temperature is *literally* a measure of how fast the molecules are moving on average. That's why the kelvin scale starts at absolute zero, where the motion would stop.

=== The Kinetic-Molecular Theory Explains the Behavior of Gases, Part I

Let's go through each gas law and explain it with the molecules. The four cases are drawn in @fig9-kmtlaws, and @tab9-kmt sums them up.

- *Amontons's law (P and T)* - heat the gas and the molecules move faster. Faster molecules hit the walls harder *and* more often, so the pressure goes up
- *Charles's law (V and T)* - heat the gas and the molecules hit harder, but now the piston can move. It gets pushed up until the pressure is back to where it was, so the volume goes up
- *Boyle's law (P and V)* - squeeze the gas into a smaller space. The molecules move just as fast, but they reach the walls more often, so the pressure goes up
- *Avogadro's law (V and n)* - add more molecules and there are more hits on the walls. The only way to keep the same pressure is to give them more room, so the volume goes up
- *Dalton's law* - the molecules ignore each other (postulate 4), so each gas hits the walls just like it would alone, and the pressures add up

#fig("figures/kmt-laws.svg", [Explaining the gas laws with molecules. Heating makes the molecules move faster (longer arrows), which raises the pressure if the volume is fixed or the volume if the pressure is fixed. Squeezing packs the same molecules into less space, so they hit the walls more often], width: 95%) <fig9-kmtlaws>

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, left, left),
    [*Law*], [*What changes*], [*What the molecules do*],
    [Amontons's], [T up, so P up], [move faster, hit harder and more often],
    [Charles's], [T up, so V up], [hit harder, push the piston out until P is back to normal],
    [Boyle's], [V down, so P up], [same speed, but hit the walls more often],
    [Avogadro's], [n up, so V up], [more molecules hitting, so they need more room for the same P],
    [Dalton's], [add gases, P adds up], [ignore each other, so each one hits the walls like it's alone],
  ),
  caption: [How the kinetic-molecular theory explains each gas law],
) <tab9-kmt>

=== Molecular Speeds and Kinetic Energy

The molecules in a gas are *not* all moving at the same speed. They keep crashing into each other and trading energy, so at any moment some are slow, most are medium, and a few are really fast. The spread of speeds is called the *Maxwell–Boltzmann distribution*, and it's drawn for nitrogen at four temperatures in @fig9-mbtemp.

#fig("figures/mb-temp.svg", [Speed distributions for nitrogen at four temperatures. Hotter gases have faster molecules on average and a wider spread of speeds. The dotted lines on the 300 K curve mark the most probable, average and rms speeds], width: 85%) <fig9-mbtemp>

Look at how the curve changes as it gets hotter. The peak moves to the right (faster), and the whole curve gets flatter and more spread out. The area under each curve is the same, because it's the same number of molecules, just spread over more speeds.

There are three ways to describe a "typical" speed, and on the 300 K curve they're marked with dotted lines. The *most probable speed* is the top of the peak, the *average speed* is a little faster, and the *root-mean-square speed* ($u_"rms"$) is a little faster still. The one used in calculations is $u_"rms"$.

The average kinetic energy of one mole of gas molecules only depends on the temperature:

$ "KE"_"avg" = 3/2 R T $

This means *every* gas at the same temperature has the same average kinetic energy, no matter what it is. At 25 °C that's $3/2 times 8.314 times 298.15 = 3.72 "kJ/mol"$ for helium, nitrogen, #ce("CO2") and everything else. Since $"KE" = 1/2 m u^2$, heavier molecules must be going slower to have the same energy. Solving for the speed gives

$ u_"rms" = sqrt((3 R T)/cal(M)) $

Here R has to be 8.314 J/(mol·K), and $cal(M)$ has to be in *kg/mol*, not g/mol. A joule is $"kg" dot "m"^2\/"s"^2$, so the units only cancel down to m/s if the mass is in kg.

*Ex.* What is the root-mean-square speed of a nitrogen molecule at 25 °C?

*Solution*

+ T = 298.15 K, and the molar mass of #ce("N2") is 28.02 g/mol = 0.02802 kg/mol
+ Write the joule as $"kg" dot "m"^2\/"s"^2$ so the units cancel:
  $ u_"rms" = sqrt((3 times 8.314 #x("kg") dot "m"^2 \/ ("s"^2 dot #x("mol") dot #x("K")) times #xq("298.15", "K"))/(#xq("0.02802", "kg") \/ #x("mol"))) = sqrt(2.654 times 10^5 "m"^2/"s"^2) = #ans[515 m/s] $
+ That's about 1150 miles per hour! It's faster than the speed of sound, which makes sense, since sound travels by molecules bumping into each other

=== The Kinetic-Molecular Theory Explains the Behavior of Gases, Part II

The $u_"rms"$ equation finally explains Graham's law from the last section. At the same temperature, every gas has the same average kinetic energy. So for two gases A and B,

$ 1/2 m_A u_A^2 = 1/2 m_B u_B^2 #h(1em) => #h(1em) u_A/u_B = sqrt(cal(M)_B / cal(M)_A) $

which is exactly Graham's law. A gas effuses faster when its molecules are moving faster, and its molecules move faster when they're lighter. You can see this in @fig9-mbmass, where five gases are all at 25 °C. The heavy #ce("CO2") molecules are bunched up at low speeds, and the light #ce("H2") molecules are spread way out to really high speeds. They all have the same average kinetic energy, though.

#fig("figures/mb-mass.svg", [Speed distributions for five gases at the same temperature. Lighter molecules move faster and have a wider spread of speeds, even though every gas has the same average kinetic energy], width: 85%) <fig9-mbmass>

This also explains why Earth's atmosphere has barely any hydrogen or helium. Those molecules are so light that a lot of them are fast enough to escape Earth's gravity, so over billions of years they leaked away into space. The heavier #ce("N2") and #ce("O2") are too slow to get away.

== Non-Ideal Gas Behavior

The ideal gas law is really good, but it isn't perfect. KMT assumed that gas molecules take up no space (postulate 2) and don't attract each other at all (postulate 4). Neither of those is completely true. A gas that follows $P V = n R T$ exactly is called an *ideal gas*, and real gases only act ideal under some conditions.

A good way to see how far off a gas is uses the *compressibility factor*, Z:

$ Z = (P V)/(n R T) $

For an ideal gas, Z = 1 always. In @fig9-z, Z is graphed for four real gases at 350 K. At low pressures, all of them are right at Z = 1, so the ideal gas law works great there. At higher pressures, they start to go off in their own ways.

#fig("figures/z.svg", [The compressibility factor Z for four gases at 350 K, calculated from the van der Waals equation. Every gas is close to ideal (Z = 1) at low pressure, drops below 1 when attractions matter, and rises above 1 at very high pressure when the molecules' own size matters], width: 85%) <fig9-z>

There are two reasons a real gas isn't ideal, and they're drawn in @fig9-realwhy.

- *The molecules take up space.* At high pressure, the molecules are squished so close together that their own volume is a real part of the container, like in (a). The empty space they can actually move around in is smaller than V, so the real gas is harder to squeeze than an ideal gas would be. This pushes Z *above* 1
- *The molecules attract each other.* When the molecules are close, they pull on each other a little. In (b), a molecule about to hit the wall gets tugged backward by its neighbors, so it hits softer. That makes the pressure lower than an ideal gas would have. This pushes Z *below* 1

#fig("figures/real-why.svg", [Why real gases aren't ideal. (a) At high pressure, the molecules themselves take up a real part of the container. (b) Attractions pull a molecule back from the wall, so it hits with less force], width: 92%) <fig9-realwhy>

In @fig9-z, #ce("CO2") dips way below 1 first, because its molecules attract each other the most, so the attractions win at medium pressures. At really high pressures, the size of the molecules always wins, and every gas ends up above 1. Helium barely attracts anything, so it goes straight above 1.

Here's how to remember when a gas acts ideal: *real gases act most ideal at low pressure and high temperature.* At low pressure the molecules are far apart, so their size and their attractions don't matter. At high temperature they're moving so fast that the attractions can't hold on to them. A real gas acts the least ideal at high pressure and low temperature, which is the same as saying when it's close to turning into a liquid.

To fix the ideal gas law for real gases, Johannes van der Waals added two corrections, one for each problem. The result is the *van der Waals equation*:

$ (P + (a n^2)/V^2)(V - n b) = n R T $

- *a* - corrects for the attractions. Stronger attractions mean a bigger a. The measured pressure is lower than ideal, so $a n^2 \/ V^2$ gets *added* back to it
- *b* - corrects for the size of the molecules. Bigger molecules mean a bigger b. $n b$ is the volume the molecules themselves take up, so it gets *subtracted* from V to get the empty space they move in

Every gas has its own a and b, which are measured in experiments. Some of them are in @tab9-vdw.

#figure(
  table(
    columns: (auto, auto, auto),
    align: center,
    [*Gas*], [*a (L#super[2]·atm/mol#super[2])*], [*b (L/mol)*],
    [#ce("N2")], [1.39], [0.0391],
    [#ce("O2")], [1.36], [0.0318],
    [#ce("CO2")], [3.59], [0.0427],
    [#ce("H2O")], [5.46], [0.0305],
    [He], [0.0342], [0.0237],
    [#ce("CCl4")], [20.4], [0.1383],
  ),
  caption: [Van der Waals constants for some common gases (from Chemistry 2e). Helium has almost no attractions (tiny a), and polar water and big #ce("CCl4") have the biggest],
) <tab9-vdw>

*Ex.* 1.00 mol of #ce("CO2") is in a 1.00 L container at 300 K. Find the pressure with the ideal gas law and with the van der Waals equation. Then do it again in a 10.0 L container.

*Solution*

+ Ideal gas law in 1.00 L:
  $ P = (n R T)/V = (#xq("1.00", "mol") times 0.08206 #x("L") dot "atm" \/ (#x("mol") dot #x("K")) times #xq("300", "K"))/(#xq("1.00", "L")) = #ans[24.6 atm] $
+ Van der Waals in 1.00 L. Solve the equation for P, then use a = 3.59 and b = 0.0427 from @tab9-vdw:
  $ P = (n R T)/(V - n b) - (a n^2)/V^2 = 24.62/(1.00 - 0.0427) - (3.59)(1.00)^2/(1.00)^2 = 25.72 - 3.59 = #ans[22.1 atm] $
+ In 10.0 L, the ideal gas law gives 24.62/10.0 = 2.46 atm, and van der Waals gives
  $ P = 24.62/(10.0 - 0.0427) - 3.59/(10.0)^2 = 2.472 - 0.036 = #ans[2.44 atm] $

In the small container the gas is squished at high pressure, and the ideal gas law is off by about 10%. In the big container the pressure is low, and the two answers are within 1% of each other.

#heading(level: 2, numbering: none)[Chapter 9 Summary] <summary9>

The equations from this chapter:

- *Pressure* - $P = F \/ A$, and 1 atm = 760 torr = 760 mm Hg = 101.325 kPa
- *Open-end manometer* - $P_"gas" = P_"atm" plus.minus h$, depending on which side the mercury got pushed toward
- *Ideal gas law* - $P V = n R T$, with R = 0.08206 L·atm/(mol·K)
- *Combined gas law* - $P_1 V_1 \/ T_1 = P_2 V_2 \/ T_2$. Cross out whatever stays constant to get Boyle's, Charles's or Amontons's law
- *Density and molar mass* - $d = P cal(M) \/ R T$ and $cal(M) = m R T \/ P V$
- *Dalton's law* - $P_"total" = P_A + P_B + dots.h$ and $P_A = X_A P_"total"$
- *Gas over water* - $P_"gas" = P_"total" - P_("H"_2"O")$
- *Graham's law* - $"rate"_A \/ "rate"_B = sqrt(cal(M)_B \/ cal(M)_A)$
- *Kinetic energy and speed* - $"KE"_"avg" = 3/2 R T$ and $u_"rms" = sqrt(3 R T \/ cal(M))$, with R = 8.314 J/(mol·K) and $cal(M)$ in kg/mol
- *Van der Waals* - $(P + a n^2 \/ V^2)(V - n b) = n R T$

The things to *MEMORIZE!!!*

- *Kelvin, always* - $K = °C + 273.15$ in every gas law. Pressures and volumes only have to match each other's units
- *STP* - 273.15 K and 1 atm, where 1 mol of any gas takes up 22.4 L
- *Same T and P* - volume ratios are mole ratios, and equal volumes hold equal numbers of molecules
- *Temperature is speed* - same T means same average kinetic energy, so lighter gases move faster
- *When gases act ideal* - low pressure and high temperature
