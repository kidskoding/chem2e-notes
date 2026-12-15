#import "/template.typ": *

#show: chapter.with(16)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let dS = $Delta S$
#let dSo = $Delta S^degree$
#let dHo = $Delta H^degree$
#let dGo = $Delta G^degree$
#let dHf = $Delta H^degree_"f"$
#let dGf = $Delta G^degree_"f"$
#let So = $S^degree$
#let Suniv = $Delta S_"univ"$
#let Ssys = $Delta S_"sys"$
#let Ssurr = $Delta S_"surr"$
#let jk = box[J/K]
#let kjk = box[kJ/K]
#let jmk = box[J/(mol·K)]

= Thermodynamics

Back in Chapter 5 we figured out how much heat a reaction gives off or takes in. But we never answered a bigger question: *will the reaction even happen on its own?* It's tempting to say "if it gives off heat, it goes", and a lot of the time that's right. Wood burns, iron rusts, and both are exothermic. But ice melts at room temperature, and melting is *endothermic*. A cold pack works because ammonium nitrate dissolves even though it takes heat in. So heat alone can't be the whole story.

The missing piece is *entropy*, which is basically how spread out the matter and energy are. This chapter goes in four steps. First we define what a spontaneous change is. Then we figure out what entropy actually is and how to predict whether it goes up or down. Then the second law says what really decides spontaneity (the entropy of the whole universe), and the third law gives us a zero point so we can look up entropies in a table. Last, we combine enthalpy and entropy into one number, the *Gibbs free energy*, which tells us if a reaction goes, at what temperature it switches, and even what its equilibrium constant K is. That last part ties everything back to Chapters 13 and 14.

== Spontaneity

- *Spontaneous process* - a change that happens on its own under the given conditions, without us continuously putting energy in
- *Nonspontaneous process* - a change that only happens if we keep supplying energy from the outside

A ball rolls downhill on its own. That's spontaneous. Rolling it back up only happens if you push it the whole way, so that direction is nonspontaneous. This is true in general: *if a process is spontaneous in one direction, it's nonspontaneous in the reverse direction* under the same conditions. Ice melting at 25 °C is spontaneous, so water freezing at 25 °C is not.

The conditions matter a lot! At −10 °C it flips, and freezing is the spontaneous one. We'll see exactly why in @sec16-second-law.

==== Spontaneous Doesn't Mean Fast

This trips up a lot of people. *Spontaneous* says nothing about *how fast* something happens. It only says that it *can* happen without help. How fast it happens is kinetics (Chapter 12), which is a totally different question.

Diamond is a good example. At room temperature and normal pressure, diamond turning into graphite is spontaneous. But the rate is so slow that a diamond ring will look the same in a billion years. So we say diamond is *thermodynamically unstable* but *kinetically stable*. Radioactive decay is another one. Every radioactive isotope decays spontaneously, but technetium-99m is mostly gone in a day, while uranium-238 takes billions of years.

So thermodynamics answers "can it go?" and kinetics answers "how fast?". Keep those two separate for this whole chapter.

=== Dispersal of Matter and Energy

So what makes something spontaneous? Let's start with a case where heat can't be the reason. Take two flasks connected by a tube with a valve, like in @fig16-expansion. The left flask has a gas in it, and the right one is completely empty (a vacuum). Open the valve, and the gas spreads out until about half of it is in each flask.

#fig("figures/expansion.svg", [An ideal gas expanding into a vacuum. Once the valve opens, the gas spreads out evenly between the two flasks. The reverse, where all the gas crowds back into one flask by itself, never happens], width: 92%) <fig16-expansion>

The weird part is that the gas pushes against nothing (it's a vacuum), so no work is done. It's an ideal gas at constant temperature, so no heat goes in or out either. The energy of the gas doesn't change at all! The only thing that changed is that the gas is *more spread out*. And the reverse, where all the molecules gather back into the left flask on their own, just never happens.

Heat does the same thing. When a hot object touches a cold one, heat flows from hot to cold until they're the same temperature (like in Chapter 5). The total energy stays the same, but now it's *spread more evenly* between the two objects. Heat never flows from the cold one to make the hot one hotter on its own.

So the big idea is:

#quote(block: true)[Spontaneous processes tend to spread matter and energy out more evenly.]

*Ex.* For each process, does it spread matter or energy out more, or does it concentrate it?

+ Dry ice (solid #ce("CO2")) sublimes into a gas at room temperature
+ Water vapor in the air condenses on the outside of a cold glass
+ A drop of food coloring slowly spreads through a glass of water
+ A metal spoon is put in a cup of hot coffee and warms up

*Solution*

+ The #ce("CO2") goes from a tightly packed solid to a gas that fills the room. Matter #ans[spreads out]
+ Water molecules go from roaming around the whole room to a thin film on the glass. Matter #ans[gets concentrated]
+ The dye molecules start in one spot and end up all through the water. Matter #ans[spreads out]
+ Heat moves from the coffee into the spoon until they match. Energy #ans[spreads out]

Notice the condensation one goes the "wrong" way and it still happens. That's a hint that spreading out matter in the *system* isn't the full story either. The second law in @sec16-second-law fixes that.

== Entropy

The idea of "how spread out things are" gets a name and a number: *entropy (S)*. More spread out means higher entropy.

Entropy came out of studying steam engines in the 1800s. Rudolf Clausius defined the *change* in entropy using heat:

$ Delta S = q_"rev" / T $

where $q_"rev"$ is the heat that moves when the process is done *reversibly* (in tiny steps, so slowly that it could be pushed back the other way at any point), and T is in *kelvin*. The units of entropy are #jk (or #jmk for one mole).

Entropy is a *state function*, just like enthalpy (Chapter 5). The change only depends on where you start and where you end, not on the path. So even if a real process happens fast and messy, its #dS is the same as for a slow reversible path between the same two states.

*Ex.* The enthalpy of fusion of ice is 6.01 kJ/mol. What is #dS when 1 mol of ice melts at 0 °C?

*Solution*

+ Melting at the normal melting point is reversible. A tiny bit more heat melts a bit, and a tiny bit less freezes it back. So $q_"rev"$ is just $Delta H_"fus"$, and in joules that's 6010 J
+ Convert to kelvin: T = 0 + 273.15 = 273.15 K
+ $ Delta S = q_"rev" / T = (#q("6010", "J")) / (#q("273.15", "K")) = #ans[+22.0 #jk] $

It's positive, which makes sense: liquid water is more spread out and disordered than ice. We'll use this exact number again in @sec16-second-law.

=== Entropy and Microstates

The Clausius definition works, but it doesn't really say *what* entropy is. Ludwig Boltzmann gave the molecular picture. A *microstate* (W) is one specific way to arrange all the particles and their energy that gives the same overall state. Then

$ S = k ln W $

where k is the *Boltzmann constant*, $1.38 times 10^(-23)$ #jk. So more microstates means more entropy. When a process goes from fewer microstates to more, #dS is positive:

$ Delta S = S_"final" - S_"initial" = k ln W_"final" - k ln W_"initial" = k ln W_"final" / W_"initial" $

To understand this better, let's use the simplest example possible: four particles that can each be in the left box or the right box. Each particle has 2 choices, so there are $2^4 = 16$ microstates in total. In @fig16-microstates, I grouped them by how many particles end up on each side.

#fig("figures/microstates.svg", [Every way to put four particles (one color each) into two boxes. There are 16 microstates, but they group into only five distributions. The even split (2 and 2) has the most microstates, so it's the most likely, and it has the highest entropy], width: 96%) <fig16-microstates>

Only 1 of the 16 microstates has all four particles in the left box. But 6 of them have an even 2 and 2 split. If the particles move around randomly, every microstate is equally likely, so:

- All four on the left: chance = 1/16
- All four on either side (left or right): chance = 2/16 = 1/8
- Even split: chance = 6/16 = 3/8, the most likely distribution

*The most likely distribution is the one with the most microstates, which is the one with the highest entropy.* That's the whole reason the gas in @fig16-expansion spreads out. Nothing pushes it. The spread-out arrangement is just way more likely.

*Ex.* What is #dS when the four particles go from all being in the left box (1 microstate) to the even split (6 microstates)?

*Solution*

$ Delta S = k ln W_"final" / W_"initial" = (1.38 times 10^(-23) "J/K") ln 6 / 1 = #ans[$+2.47 times 10^(-23)$ #jk] $

That's a tiny number because it's only four particles. A real sample has around $10^(23)$, and that's where the normal-sized entropies come from.

==== Why Real Samples Always Spread Out

With four particles, finding all of them on one side happens 1 time in 8. That's not rare at all. But watch what happens with more particles. For N particles, the chance that all of them are in the left box is $(1/2)^N$:

- 4 particles: $(1/2)^4 = 1/16$
- 10 particles: $(1/2)^(10) approx 1 "in" 1000$
- 100 particles: $(1/2)^(100) approx 8 times 10^(-31)$

And 100 particles is still nothing compared to a mole. For a real gas, the chance that it all crowds back into one flask is so small that you'd never see it, not in the whole age of the universe. That's why the reverse arrow in @fig16-expansion "never" happens. It's not strictly impossible, it's just ridiculously unlikely.

The same counting works for energy. If a hot object and a cold object share energy, there are way more microstates where the energy is split evenly between them than where it's all piled in one. So heat flowing from hot to cold is also just the system moving to the distribution with the most microstates.

=== Predicting the Sign of #dS

Most of the time we don't need an exact number. We just need to know whether entropy goes up or down. These are the rules, and they all come from the same idea: more freedom to move around or more ways to arrange things means more microstates, so higher S.

- *Phase changes* - solid < liquid < gas. Particles in a solid only vibrate in place. In a liquid they can slide past each other, and in a gas they fly all over the container. So melting, vaporization and sublimation have $Delta S > 0$. Freezing, condensation and deposition have $Delta S < 0$
- *Temperature* - entropy goes up as temperature goes up. Hotter particles move faster and have a wider range of energies, which means more microstates
- *Molecular size and complexity* - heavier atoms, and molecules with more atoms, have more entropy (more ways to vibrate and rotate). For example, #ce("C2H6") (229.2 #jmk) is higher than #ce("CH4") (186.3 #jmk)
- *Mixing and dissolving* - a mixture has more entropy than the pure substances, so dissolving a solid or mixing two gases usually has $Delta S > 0$
- *Moles of gas* - this is the big one for reactions. Gases have *way* more entropy than solids or liquids, so if a reaction makes more moles of gas than it uses, $Delta S > 0$. If it uses up gas, $Delta S < 0$

You can see the first two rules together in @fig16-s-vs-t. Entropy starts at zero at 0 K, climbs slowly as the solid warms up, jumps when it melts, climbs again in the liquid, and then makes a *huge* jump when it boils. The boiling jump is the biggest because going from a liquid to a gas spreads the particles out the most.

#fig("figures/s-vs-t.svg", [Entropy of a substance as it's heated from 0 K. S rises with temperature in each phase and jumps at each phase change. The jump at the boiling point ($Delta S_"vap"$) is much bigger than at the melting point ($Delta S_"fus"$)], width: 78%) <fig16-s-vs-t>

#block(breakable: false)[
*Ex.* Predict the sign of #dS for each process.

+ Water is heated from 25 °C to 50 °C
+ #ce("Ag^+(aq) + Cl^-(aq) -> AgCl(s)")
+ #ce("2SO2(g) + O2(g) -> 2SO3(g)")
+ #ce("NH4NO3(s) -> NH4^+(aq) + NO3^-(aq)")
+ #ce("CaCO3(s) -> CaO(s) + CO2(g)")
]

*Solution*

+ The temperature goes up, so the particles move faster. #ans[$Delta S > 0$]
+ Two kinds of ions spread through the water come together into one solid. #ans[$Delta S < 0$]
+ 3 moles of gas on the left become 2 moles of gas on the right. Fewer gas moles, so #ans[$Delta S < 0$]
+ A solid dissolves into ions that can move all through the water. #ans[$Delta S > 0$]
+ No gas on the left, 1 mole of gas on the right. #ans[$Delta S > 0$]

When a reaction has gases in it, always count the moles of gas on each side first. That usually decides the sign before anything else does.

== The Second and Third Laws of Thermodynamics

=== The Second Law of Thermodynamics <sec16-second-law>

Remember the condensation example from 16.1? Water vapor turning into liquid on a cold glass is spontaneous, but the water's entropy goes *down*. So the entropy of the system alone can't be what decides spontaneity. The fix is to count the entropy of *everything*: the system and the surroundings together, which is the *universe*.

$ Delta S_"univ" = Delta S_"sys" + Delta S_"surr" $

The *second law of thermodynamics* says:

#quote(block: true)[*Every spontaneous change increases the entropy of the universe.*]

So for any process:

- $Delta S_"univ" > 0$ - spontaneous
- $Delta S_"univ" < 0$ - nonspontaneous (the reverse is spontaneous)
- $Delta S_"univ" = 0$ - the system is at equilibrium, and neither direction is favored

==== Entropy Change of the Surroundings

The surroundings (the air, the room, the water bath) are huge, so whatever heat the system gives them barely changes their temperature. That means the heat they take in is basically reversible, and we can use the Clausius definition directly. The heat the surroundings get is exactly the heat the system loses, so $q_"surr" = -q_"sys"$:

$ Delta S_"surr" = q_"surr" / T = -q_"sys" / T $

At constant pressure, $q_"sys" = Delta H_"sys"$ (Chapter 5), so this is the same as

$ Delta S_"surr" = -(Delta H_"sys") / T $

This is how heat sneaks into the entropy story. An *exothermic* reaction ($Delta H < 0$) dumps heat into the surroundings, which spreads energy out there, so $Delta S_"surr" > 0$. An *endothermic* one takes heat from the surroundings, so $Delta S_"surr" < 0$. Also notice the T on the bottom. The same amount of heat matters *more* to cold surroundings than to hot ones. Adding 6 kJ to something that's already hot doesn't change how spread out its energy is as much.

Now the condensation example makes sense. The water loses entropy, but condensing is exothermic, and the heat it releases raises the entropy of the surroundings by more than the water lost. The total goes up, so it happens.

*Ex.* Will ice melt on its own at −10.00 °C? What about at +10.00 °C? For melting 1 mol of ice, $Delta S_"sys"$ = +22.0 #jk and the ice takes 6010 J of heat from the surroundings. (Assume these numbers barely change between −10 °C and +10 °C.)

*Solution*

+ The surroundings *lose* 6010 J, so $q_"surr" = -6010$ J
+ At −10.00 °C, T = 263.15 K:
  $ Delta S_"surr" = (#q("−6010", "J")) / (#q("263.15", "K")) = -22.84 "J/K" $
  $ Delta S_"univ" = 22.00 + (-22.84) = -0.84 "J/K" $
+ At +10.00 °C, T = 283.15 K:
  $ Delta S_"surr" = (#q("−6010", "J")) / (#q("283.15", "K")) = -21.23 "J/K" $
  $ Delta S_"univ" = 22.00 + (-21.23) = +0.77 "J/K" $

#align(center)[#ans[At −10 °C, $Delta S_"univ" < 0$, so ice does not melt. At +10 °C, $Delta S_"univ" > 0$, so it melts]]

And it's the exact opposite for freezing. At −10 °C freezing has $Delta S_"univ"$ = +0.84 #jk, so water freezes on its own.

@fig16-ice shows why the answer flips right at 0 °C. The ice always gains the same 22.0 #jk by melting (the blue line). But the entropy the surroundings *lose*, 6010 J ÷ T, depends on temperature (the orange curve). Below 0 °C the surroundings are colder, so losing that heat costs them more entropy than the ice gains. Above 0 °C it costs them less, and melting wins. Right at 273.15 K the two are equal, $Delta S_"univ" = 0$, and ice and water are at equilibrium. That's why 0 °C is the melting point.

#fig("figures/ice.svg", [Melting 1 mol of ice. The ice gains 22.0 #jk no matter what (blue), but the entropy the surroundings lose (orange) gets smaller as the temperature goes up. The lines cross at 0 °C, which is the melting point. The black bars show $Delta S_"univ"$ at −10 °C and +10 °C], width: 82%) <fig16-ice>

=== The Third Law of Thermodynamics

For enthalpy we could only ever measure changes, so we made up a reference point (elements have $#dHf = 0$). Entropy actually has a real zero, and it comes straight from $S = k ln W$.

Picture a *perfect crystal* of a pure substance at *absolute zero* (0 K). Every particle sits in its exact spot in the lattice, and nothing is moving at all. There's only one way to arrange that, so W = 1, and $S = k ln 1 = 0$. That's the *third law of thermodynamics*:

#quote(block: true)[*The entropy of a pure, perfect crystalline substance at 0 K is zero.*]

That's the point where the curve in @fig16-s-vs-t starts. Since we know where zero is, we can measure the *absolute* entropy of any substance by carefully adding heat from 0 K and adding up all the little $q_"rev" \/ T$ pieces. The *standard entropy* (#So) is that value for 1 mole at 1 bar (1 atm in older tables) and usually 298.15 K, in #jmk.

#figure(
  table(
    columns: (1.5fr, 1fr, 1fr, 1fr),
    align: (left, right, right, right),
    [*Substance*], [*$#dHf$ (kJ/mol)*], [*$#So$ (#jmk)*], [*$#dGf$ (kJ/mol)*],
    [#ce("C(s)"), graphite], [0], [5.740], [0],
    [#ce("C(s)"), diamond], [1.9], [2.38], [2.9],
    [#ce("CO(g)")], [−110.52], [197.7], [−137.2],
    [#ce("CO2(g)")], [−393.51], [213.8], [−394.36],
    [#ce("CH4(g)")], [−74.6], [186.3], [−50.5],
    [#ce("C2H4(g)")], [52.4], [219.3], [68.4],
    [#ce("C2H6(g)")], [−84.0], [229.2], [−32.0],
    [#ce("CH3OH(l)")], [−238.7], [126.8], [−166.6],
    [#ce("H2(g)")], [0], [130.7], [0],
    [#ce("H2O(l)")], [−285.83], [70.0], [−237.1],
    [#ce("H2O(g)")], [−241.82], [188.8], [−228.59],
    [#ce("O2(g)")], [0], [205.2], [0],
    [#ce("N2(g)")], [0], [191.6], [0],
    [#ce("NH3(g)")], [−45.9], [192.8], [−16.4],
    [#ce("Fe(s)")], [0], [27.3], [0],
    [#ce("Fe2O3(s)")], [−824.2], [87.4], [−742.2],
    [#ce("CaCO3(s)")], [−1206.9], [92.9], [−1128.8],
    [#ce("CaO(s)")], [−635.1], [38.1], [−604.0],
    [#ce("HgO(s)"), yellow], [−90.46], [71.13], [−58.43],
    [#ce("Hg(l)")], [0], [75.9], [0],
    [#ce("Ag^+(aq)")], [105.6], [72.68], [77.1],
    [#ce("Cl^-(aq)")], [−167.2], [56.5], [−131.2],
    [#ce("AgCl(s)")], [−127.0], [96.3], [−109.8],
  ),
  caption: [Standard thermodynamic values at 298.15 K for every substance used in this chapter. Elements in their standard state have $#dHf = 0$ and $#dGf = 0$, but their #So is *not* zero],
) <tab16-data>

Look at the #So column in @tab16-data and you can see the rules from 16.2 in action. Water vapor (188.8) is way above liquid water (70.0). Ethane (229.2) is above methane (186.3) because it's bigger. Diamond (2.38) is below graphite (5.740) because diamond's atoms are locked into a stiffer 3D network.

One big thing to watch out for: *elements do not have $#So = 0$!* #ce("O2") has 205.2 #jmk. Only a perfect crystal at 0 K has zero entropy, and nothing at 298 K is at 0 K. This is different from $#dHf$, where elements are zero just because we defined them that way. Don't drop the elements when you add up entropies.

==== Standard Entropy Changes of Reactions

Since #So values are absolute, finding #dSo for a reaction works just like Hess's law with formation enthalpies: *products minus reactants*, each multiplied by its coefficient n.

$ Delta S^degree = sum n S^degree ("products") - sum n S^degree ("reactants") $

*Ex.* Find #dSo for water vapor condensing at 25 °C: #ce("H2O(g) -> H2O(l)").

*Solution*

$ #dSo = #So (#ce("H2O(l)")) - #So (#ce("H2O(g)")) = 70.0 - 188.8 = #ans[−118.8 #jk] $

Negative, which matches the rule: a gas turning into a liquid loses a lot of entropy.

*Ex.* Find #dSo for burning methanol: #ce("2CH3OH(l) + 3O2(g) -> 2CO2(g) + 4H2O(l)")

*Solution*

+ Products: $2(213.8) + 4(70.0) = 427.6 + 280.0 = 707.6$ #jk
+ Reactants: $2(126.8) + 3(205.2) = 253.6 + 615.6 = 869.2$ #jk. #ce("O2") is an element, but it still counts!
+ Products minus reactants:
  $ #dSo = 707.6 - 869.2 = #ans[−161.6 #jk] $

Does the sign make sense? 3 moles of gas on the left and only 2 on the right (the water is a liquid), so yes, it should be negative. Always do that quick check.

*Ex.* Find #dSo for #ce("C2H4(g) + H2(g) -> C2H6(g)").

*Solution*

$ #dSo = 229.2 - (219.3 + 130.7) = 229.2 - 350.0 = #ans[−120.8 #jk] $

Two moles of gas become one, so negative again.

== Free Energy

Using the second law directly is a pain, because you have to figure out the surroundings every time. Josiah Willard Gibbs came up with a way to get the same answer using *only the system*. Start with

$ Delta S_"univ" = Delta S_"sys" + Delta S_"surr" = Delta S_"sys" - (Delta H_"sys") / T $

Multiply everything by −T:

$ -T Delta S_"univ" = Delta H_"sys" - T Delta S_"sys" $

The right side only has system stuff in it. Gibbs called it the change in *free energy*, $Delta G$:

$ Delta G = Delta H - T Delta S $

Since $Delta G = -T Delta S_"univ"$ and T is always positive, $Delta G$ always has the *opposite* sign of $Delta S_"univ"$. So the second law becomes @tab16-spont.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (center, center, left),
    [*$Delta S_"univ"$*], [*$Delta G$*], [*What happens*],
    [$> 0$], [$< 0$], [spontaneous as written],
    [$< 0$], [$> 0$], [nonspontaneous (the reverse is spontaneous)],
    [$= 0$], [$= 0$], [at equilibrium],
  ),
  caption: [The second law two ways. $Delta G$ is just $-T Delta S_"univ"$, so it always has the opposite sign],
) <tab16-spont>

*MEMORIZE THIS:* *negative $Delta G$ means spontaneous.* This is way easier than $Delta S_"univ"$ because $Delta H$ and $Delta S$ both come right out of tables.

=== What's "Free" about $Delta G$?

The name sounds weird, but $Delta G$ has a real meaning. For a spontaneous reaction, $-Delta G$ is the *maximum useful work* you can get out of it (work besides just pushing back the atmosphere). It's the part of the energy that's "free" to be used for something, like running a car or a battery. The rest of $Delta H$ is tied up in the $T Delta S$ part and can't be turned into work.

For a nonspontaneous reaction, $Delta G$ is the *minimum* work you have to put in to force it to happen. In real life you never get the max, because real processes aren't reversible, and some of the energy always ends up wasted as heat.

=== Calculating Free Energy Change

When everything is in its standard state, we write $#dGo = #dHo - T #dSo$. There are two ways to calculate it.

==== Using #dHo and #dSo

Get $#dHo$ from the $#dHf$ column and $#dSo$ from the #So column of @tab16-data, then plug into $#dGo = #dHo - T #dSo$. Be careful with units! $#dHo$ is in *kJ* but $#dSo$ is in *#jk*. Convert #dSo to #kjk first, or your answer will be off by 1000.

*Ex.* Find #dGo for water evaporating at 298 K: #ce("H2O(l) -> H2O(g)"). Is it spontaneous at 25 °C under standard conditions?

*Solution*

+ $#dHo = -241.82 - (-285.83) = +44.01$ kJ
+ $#dSo = 188.8 - 70.0 = +118.8$ #jk
+ Find $T #dSo$ in kJ, and cross out the units that cancel:
  $ #xq("298.15", "K") times (#xq("118.8", "J")) / #x("K") times (#q("1", "kJ")) / (#xq("1000", "J")) = #q("35.42", "kJ") $
+ $ #dGo = 44.01 - 35.42 = #ans[+8.59 kJ] $

#dGo is positive, so it's *nonspontaneous* under standard conditions. That sounds wrong, since puddles dry up at room temperature! But "standard conditions" means the water vapor is at 1 atm, and at 25 °C real air has way less water vapor than that (around 0.03 atm max). At low vapor pressure, evaporation *is* spontaneous. We'll see how to handle that in @sec16-free-eq.

==== Using Standard Free Energies of Formation

The *standard free energy of formation*, $#dGf$, is $Delta G$ for making 1 mole of a compound from its elements in their standard states. Just like $#dHf$, every element in its standard state has $#dGf = 0$. And it works the same way: products minus reactants.

$ #dGo = sum n #dGf ("products") - sum n #dGf ("reactants") $

This is faster, but it only works at 298 K, since that's the temperature the table is for. The $#dHo - T #dSo$ way works at any temperature.

*Ex.* Find #dGo for the decomposition of mercury(II) oxide at 298 K, both ways: #ce("HgO(s) -> Hg(l) + 1/2O2(g)")

*Solution*

+ Using $#dGf$. Hg and #ce("O2") are elements, so they're 0:
  $ #dGo = [0 + 0] - (-58.43) = +58.43 "kJ" $
+ Using $#dHo$ and $#dSo$. First, $#dHo = 0 - (-90.46) = +90.46$ kJ
+ $#dSo = [75.9 + 1/2(205.2)] - 71.13 = 178.5 - 71.13 = +107.4$ #jk
+ $#dGo = 90.46 - (298.15)(0.1074) = 90.46 - 32.02 = +58.44$ kJ

#align(center)[#ans[$#dGo approx +58.4$ kJ, so it's nonspontaneous at 298 K]]

Both ways agree (the tiny difference is just rounding in the table). HgO only breaks down if you heat it a lot, which is exactly how Joseph Priestley made oxygen gas in 1774.

*Ex.* Remember diamond from 16.1? Use @tab16-data to show that diamond turning into graphite is spontaneous at 298 K: #ce("C(s,diamond) -> C(s,graphite)").

*Solution*

$ #dGo = 0 - 2.9 = #ans[−2.9 kJ] $

Negative, so it *is* spontaneous. It just takes forever, which is the "spontaneous doesn't mean fast" idea again.

=== Free Energy Changes for Coupled Reactions

$Delta G$ is a state function, so just like with Hess's law, if you add two reactions together, you add their $Delta G$'s. That means a nonspontaneous reaction can be *forced* to go by pairing it with a very spontaneous one that shares a substance. These are called *coupled reactions*.

*Ex.* Getting zinc metal out of zinc sulfide ore is nonspontaneous:

#rxn("ZnS(s) -> Zn(s) + S(s)")

with $#dGo = +201.3$ kJ. Burning sulfur is very spontaneous:

#rxn("S(s) + O2(g) -> SO2(g)")

with $#dGo = -300.1$ kJ. What's $#dGo$ if we run them together?

*Solution*

+ Add the two equations. The S(s) is made by the first one and used by the second, so it cancels:
  #rxn("ZnS(s) + O2(g) -> Zn(s) + SO2(g)")
+ Add the #dGo values:
  $ #dGo = 201.3 + (-300.1) = #ans[−98.8 kJ] $

Now the overall process is spontaneous. Roasting the ore in oxygen basically uses the "free" energy from burning the sulfur to pay for pulling the zinc out.

Your body does this nonstop. Lots of reactions that build molecules in your cells are nonspontaneous on their own, so they're coupled to the breakdown of ATP, which has $#dGo approx -30.5$ kJ/mol. As long as the reaction you want costs less than that, the combination goes.

=== Temperature Dependence of Spontaneity

Look at $Delta G = Delta H - T Delta S$ again. The $Delta H$ part doesn't change much with temperature, but the $T Delta S$ part grows as T goes up. So at low temperature, $Delta H$ mostly decides the sign of $Delta G$, and at high temperature, $Delta S$ takes over. Depending on the signs of $Delta H$ and $Delta S$, there are four possible cases. They're summarized in @tab16-cases.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (center, center, left),
    [*$Delta H$*], [*$Delta S$*], [*Spontaneous when?*],
    [$-$ (exothermic)], [$+$], [*always*. Both terms make $Delta G$ negative],
    [$+$ (endothermic)], [$-$], [*never*. Both terms make $Delta G$ positive (the reverse always goes)],
    [$-$ (exothermic)], [$-$], [*at low T*, below $T = Delta H \/ Delta S$],
    [$+$ (endothermic)], [$+$], [*at high T*, above $T = Delta H \/ Delta S$],
  ),
  caption: [The four combinations of $Delta H$ and $Delta S$. When the two signs fight each other, the temperature decides],
) <tab16-cases>

@fig16-four-cases shows the same four cases as graphs of $Delta G$ against temperature. Each one is a straight line, since $Delta G = Delta H - T Delta S$ is just $y = b + m x$ with the intercept $Delta H$ and the slope $-Delta S$. A positive $Delta S$ makes the line go *down* as T goes up. The two lines where the signs fight cross zero at the temperature where they switch.

#fig("figures/four-cases.svg", [$Delta G$ vs. temperature for the four sign combinations. Each line starts at $Delta H$ (at T = 0) and has slope −$Delta S$. Anything below the zero line (green region) is spontaneous. The blue and orange lines switch at $T = Delta H \/ Delta S$], width: 82%) <fig16-four-cases>

==== Finding the Crossover Temperature

Right at the switching point, $Delta G = 0$ (the system is at equilibrium). Set $0 = Delta H - T Delta S$ and solve for T:

$ T = (Delta H) / (Delta S) $

This only makes sense when $Delta H$ and $Delta S$ have the same sign (the last two rows of @tab16-cases). Again, watch the units: kJ on top, so put $Delta S$ in #kjk too.

*Ex.* Using @tab16-data, decide when each reaction is spontaneous.

+ #ce("2C(s) + O2(g) -> 2CO(g)")
+ #ce("4Fe(s) + 3O2(g) -> 2Fe2O3(s)")

*Solution*

+ For burning carbon to CO, $#dHo = 2(-110.52) - 0 = -221.04$ kJ and
  $ #dSo = 2(197.7) - [2(5.740) + 205.2] = +178.7 "J/K" $
  It's exothermic *and* the entropy goes up (1 mol of gas becomes 2), so both terms make $Delta G$ negative
+ For rusting, $#dHo = 2(-824.2) = -1648.4$ kJ and
  $ #dSo = 2(87.4) - [4(27.3) + 3(205.2)] = -550.0 "J/K" $
  Both are negative, so it only goes at *low* temperatures. The crossover is
  $ T = (#xq("−1648.4", "kJ")) / (#xq("−0.5500", "kJ") \/ "K") = 2997 "K" $

#align(center)[#ans[(1) spontaneous at all temperatures #h(1em) (2) spontaneous below about 3000 K]]

So rusting is spontaneous basically everywhere on Earth. It just takes a while, which is kinetics again.

==== Phase Changes and Boiling Points

A phase change at its normal melting or boiling point is a perfect example of $Delta G = 0$, since the two phases are at equilibrium. So $T = Delta H \/ Delta S$ actually predicts the boiling point.

*Ex.* Use the numbers from the water evaporation example ($#dHo$ = 44.01 kJ and $#dSo$ = 118.8 #jk) to estimate the normal boiling point of water.

*Solution*

+ Convert #dSo to #kjk: 118.8 #jk = 0.1188 #kjk
+ $ T = (#xq("44.01", "kJ")) / (#xq("0.1188", "kJ") \/ "K") = 370.5 "K" $
+ Convert to Celsius: 370.5 − 273.15 = #ans[97.3 °C]

The real boiling point is 100.0 °C. We're a little off because $#dHo$ and $#dSo$ were measured at 25 °C, and they change slightly by the time you get to 100 °C. Still, it's pretty close for a two-line calculation.

*Ex.* Limestone (#ce("CaCO3")) is heated in a kiln to make lime (CaO): #ce("CaCO3(s) -> CaO(s) + CO2(g)"). Above what temperature is this spontaneous?

*Solution*

+ $#dHo = [-635.1 + (-393.51)] - (-1206.9) = +178.3$ kJ (endothermic)
+ $#dSo = [38.1 + 213.8] - 92.9 = +159.0$ #jk = 0.1590 #kjk (it makes a gas)
+ Both are positive, so it goes at high T. The crossover is
  $ T = (#q("178.3", "kJ")) / (#q("0.1590", "kJ/K")) = 1121 "K" $

#align(center)[#ans[spontaneous above about 1121 K, or about 848 °C]]

That's why lime kilns run at around 900 °C. At room temperature $#dGo$ = 178.3 − (298.15)(0.1590) = +130.9 kJ, so limestone just sits there.

=== Free Energy and Equilibrium <sec16-free-eq>

So far everything has been at *standard conditions* (1 atm for every gas, 1 M for everything dissolved). But a real reaction mixture almost never has everything at exactly 1 atm or 1 M, and the composition keeps changing as the reaction runs. For any conditions, the free energy change is

$ Delta G = Delta G^degree + R T ln Q $

where Q is the reaction quotient from Chapter 13 (partial pressures in atm for gases, molarities for solutes, and pure solids and liquids left out), R = 8.314 #jmk, and T is in kelvin. Since R is in *joules*, convert $#dGo$ to joules too (or $R T ln Q$ to kJ).

==== Calculating $Delta G$ under Nonstandard Conditions

*Ex.* For #ce("2NH3(g) -> 3H2(g) + N2(g)") at 298 K, a mixture has partial pressures of 12.9 atm #ce("NH3"), 0.250 atm #ce("H2") and 0.870 atm #ce("N2"). Find $Delta G$. Which way does the reaction go?

*Solution*

+ From @tab16-data, $#dGo = [0 + 0] - 2(-16.4) = +32.8$ kJ
+ Write Q (products over reactants, each raised to its coefficient):
  $ Q = (P_(#ce("H2"))^3 P_(#ce("N2"))) / (P_(#ce("NH3"))^2) = ((0.250)^3 (0.870)) / (12.9)^2 = 8.17 times 10^(-5) $
+ Find $R T ln Q$ in kJ:
  $ (#xq("8.314", "J")) / ("mol" dot #x("K")) times #xq("298.15", "K") times ln(8.17 times 10^(-5)) times (#q("1", "kJ")) / (#xq("1000", "J")) = -23.3 "kJ/mol" $
+ $ Delta G = 32.8 + (-23.3) = #ans[+9.5 kJ/mol] $

$Delta G$ is still positive, so the decomposition doesn't go forward. The reverse reaction, making #ce("NH3"), is the spontaneous one under these conditions. Notice that the small Q (lots of #ce("NH3"), not much product) made $Delta G$ less positive than #dGo, but not enough to flip it.

==== The Link to K

What happens as the reaction runs? Q moves toward K, and $Delta G$ moves toward zero. When $Delta G$ hits zero there's no driving force left either way, and that's *equilibrium*. At that point Q = K, so

$ 0 = Delta G^degree + R T ln K #h(2em) arrow.r.double #h(2em) Delta G^degree = -R T ln K $

This equation connects thermodynamics (#dGo, which you can get from tables) with equilibrium (K, which you got from ICE tables in Chapters 13 and 14). Solving for K:

$ K = e^(-Delta G^degree \/ R T) $

For gases, this K is $K_P$ (pressures in atm). For things dissolved in water, it's $K_c$, so it covers $K_a$, $K_b$, $K_w$ and $K_(s p)$ too.

@fig16-g-progress shows what's going on. The free energy of the mixture changes as the reaction goes from all reactants to all products, and the reaction always runs *downhill* toward the lowest point. That lowest point is the equilibrium mixture. If $#dGo < 0$, the products end up lower than the reactants, so the bottom is closer to the products side and K > 1. If $#dGo > 0$, the bottom is closer to the reactants and K < 1.

#fig("figures/g-progress.svg", [Free energy of a reaction mixture from pure reactants (orange square) to pure products (violet square). The mixture always moves downhill to the minimum, which is the equilibrium point where Q = K. (a) Products are lower, so equilibrium favors products. (b) Reactants are lower, so equilibrium favors reactants. (c) They're equal, so K = 1], width: 96%) <fig16-g-progress>

Because K is an *exponential* of #dGo, even a modest #dGo makes K really big or really small. @tab16-k shows a few values at 298 K. Every 10 kJ changes K by about a factor of 57!

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (center, center, left),
    [*$#dGo$ (kJ/mol)*], [*K at 298 K*], [*What's in the equilibrium mixture*],
    [−40], [$1.0 times 10^7$], [almost all products],
    [−10], [57], [mostly products],
    [0], [1], [products and reactants about even],
    [+10], [0.018], [mostly reactants],
    [+40], [$9.8 times 10^(-8)$], [almost all reactants],
  ),
  caption: [How #dGo sets K at 298 K, using $K = e^(-Delta G^degree \/ R T)$. Negative #dGo means K > 1 and positive #dGo means K < 1],
) <tab16-k>

*Ex.* Use @tab16-data to find the $K_(s p)$ of silver chloride at 298 K: #ce("AgCl(s) <=> Ag^+(aq) + Cl^-(aq)")

*Solution*

+ $ #dGo = [77.1 + (-131.2)] - (-109.8) = +55.7 "kJ/mol" = 55700 "J/mol" $
+ Find RT, crossing out the kelvins:
  $ R T = (#q("8.314", "J")) / ("mol" dot #x("K")) times #xq("298.15", "K") = 2479 "J/mol" $
+ Find the exponent. The units all cancel, which they have to, since you can't raise e to a unit:
  $ -(#dGo) / (R T) = -(#xq("55700", "J/mol")) / (#xq("2479", "J/mol")) = -22.47 $
+ $ K_(s p) = e^(-22.47) = #ans[$1.74 times 10^(-10)$] $

The measured value is $1.8 times 10^(-10)$, so that's really close. #dGo is positive, so K is tiny, which makes sense: AgCl is the white precipitate from Chapter 4 that barely dissolves at all.

*Ex.* Go backwards. At 25 °C, $K_w = 1.0 times 10^(-14)$ (Chapter 14). What is #dGo for the autoionization of water, #ce("2H2O(l) <=> H3O^+(aq) + OH^-(aq)")?

*Solution*

$ #dGo = -R T ln K = -(8.314)(298.15) ln(1.0 times 10^(-14)) = +7.99 times 10^4 "J" = #ans[+79.9 kJ] $

Very positive, so K is very small. That's why pure water is only barely ionized.

#heading(level: 2, numbering: none)[Chapter 16 Summary] <summary16>

The equations from this chapter:

- *Clausius* - $Delta S = q_"rev" \/ T$ (T in kelvin)
- *Boltzmann* - $S = k ln W$, so $Delta S = k ln (W_"final" \/ W_"initial")$, with $k = 1.38 times 10^(-23)$ #jk
- *Second law* - $Delta S_"univ" = Delta S_"sys" + Delta S_"surr" > 0$ for a spontaneous change
- *Surroundings* - $Delta S_"surr" = -q_"sys" \/ T = -Delta H_"sys" \/ T$ at constant pressure
- *Standard entropy change* - $#dSo = sum n #So ("products") - sum n #So ("reactants")$
- *Gibbs free energy* - $Delta G = Delta H - T Delta S$, or $#dGo = sum n #dGf ("products") - sum n #dGf ("reactants")$ at 298 K
- *Crossover temperature* - $T = Delta H \/ Delta S$ (where $Delta G = 0$)
- *Nonstandard conditions* - $Delta G = #dGo + R T ln Q$
- *Equilibrium* - $#dGo = -R T ln K$, so $K = e^(-#dGo \/ R T)$, with R = 8.314 #jmk

The big idea is that a spontaneous change spreads matter and energy out, which means the entropy of the universe goes up. $Delta G$ is just a way to check that using only numbers about the system.

The things to *MEMORIZE!!!*

- *Negative $Delta G$ means spontaneous* - positive means the reverse goes, and zero means equilibrium
- *Spontaneous doesn't mean fast* - that's kinetics
- *Entropy goes up with* - solid → liquid → gas, higher temperature, bigger molecules, mixing, and more moles of gas
- *Elements are not zero for #So* - only $#dHf$ and $#dGf$ are zero for elements
- *Units* - $Delta H$ is in kJ but $Delta S$ is in #jk. Convert before you subtract
- *The four cases* - − and + is always spontaneous, + and − is never, and when the signs match, temperature decides (low T if both are −, high T if both are +)
- *K and #dGo* - $#dGo < 0$ means K > 1, and $#dGo > 0$ means K < 1
