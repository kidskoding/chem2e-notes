#import "/template.typ": *

#show: chapter.with(13)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let ice(head, i, c, e) = block(breakable: false, width: 100%, align(center, table(
  columns: head.len() + 1,
  align: center,
  [], ..head,
  [*I*], ..i,
  [*C*], ..c,
  [*E*], ..e,
)))

= Fundamental Equilibrium Concepts

So far we've mostly written reactions like they go one way and finish: reactants go in, products come out, done. That's how stoichiometry in Chapter 4 works. But a lot of reactions don't actually finish. They go partway, and then they just stop changing, with some reactants and some products still sitting there together. That's an *equilibrium*.

This chapter is the base for the next two. Chapter 14 (acids and bases) and Chapter 15 (solubility and complex ions) are basically this chapter over and over with different letters on the K. So the big things to get down here are *what K means*, *how Q tells you which way a reaction goes*, *how Le Châtelier's principle predicts shifts*, and *ICE tables*.

== Chemical Equilibria

A *reversible reaction* can go both ways. The products can react with each other to turn back into the reactants. We write it with a double arrow (#sym.harpoons.rtlb) instead of a single one.

The classic example is dinitrogen tetroxide (#ce("N2O4")), which is a colorless gas. It breaks apart into nitrogen dioxide (#ce("NO2")), which is a brown gas. And two #ce("NO2") can also join back up into #ce("N2O4"):

#rxn("N2O4(g) <=> 2 NO2(g)")

Say we put pure #ce("N2O4") in a sealed flask. At the start, only the forward reaction can happen, since there's no #ce("NO2") yet. So the forward reaction is fast and the reverse is zero. As #ce("N2O4") gets used up, the forward reaction slows down. As #ce("NO2") builds up, the reverse reaction speeds up. Eventually the two rates meet, and from then on #ce("NO2") is made exactly as fast as it's used up. The color stops changing and the concentrations stay flat. This is shown in @fig13-approach.

#fig("figures/approach.svg", [#ce("N2O4") breaking down into #ce("NO2") in a sealed flask. (a) The concentrations change at first and then level off. (b) The forward rate drops and the reverse rate rises until they're equal. From that point on (green), the system is at equilibrium], width: 98%) <fig13-approach>

- *Equilibrium* - the state where the forward and reverse reactions happen at the *same rate*, so the concentrations of everything stop changing

Equilibrium does *NOT* mean the concentrations are equal! In @fig13-approach (a), there's a lot more #ce("NO2") than #ce("N2O4") at equilibrium. It just means they're *constant*. Some equilibrium mixtures are almost all products, some are almost all reactants, and some have a good amount of both.

==== Dynamic Equilibrium

Even though nothing looks like it's happening at equilibrium, the reactions never stop. #ce("N2O4") molecules are still breaking apart and #ce("NO2") molecules are still joining up the whole time. They just cancel each other out. That's why it's called a *dynamic equilibrium*.

A good way to picture it is two jugglers throwing clubs back and forth. Each one throws and catches at the same rate, so each one is always holding about the same number of clubs. But the clubs are always moving.

==== Physical Equilibria

Equilibrium isn't only for chemical reactions. Phase changes are reversible too. If you put liquid bromine in a sealed tube, some of it evaporates:

#rxn("Br2(l) <=> Br2(g)")

At first the gas builds up. But the more vapor there is, the faster it condenses back into liquid. Eventually evaporation and condensation happen at the same rate, and the amount of vapor stops changing. The pressure of that vapor is the *vapor pressure* from Chapter 10. So vapor pressure is really just an equilibrium.

== Equilibrium Constants

Now we need a way to put a number on "how far" a reaction goes before it reaches equilibrium. That number is the equilibrium constant, K.

==== The Reaction Quotient

For a general reaction

#rxn("m A + n B <=> x C + y D")

the *reaction quotient*, $Q$, is the products over the reactants, with each concentration raised to the power of its coefficient:

$ Q_c = ([C]^x [D]^y) / ([A]^m [B]^n) $

This is also called the *law of mass action*. The square brackets mean molarity (M), and the little c means it's written with concentrations. Q can be calculated at *any* moment, whether the reaction is at equilibrium or not.

*Ex.* Write the reaction quotient for #ce("N2(g) + 3 H2(g) <=> 2 NH3(g)").

*Solution*

Products on top, reactants on the bottom, coefficients become exponents:

$ Q_c = #ce("[NH3]")^2 / (#ce("[N2]") #ce("[H2]")^3) $

==== The Equilibrium Constant

When the reaction is at equilibrium, Q has one specific value, and that value is the *equilibrium constant*, K:

$ Q_c = K_c "(only at equilibrium)" $

The cool thing is that K is the same no matter what you start with. You can start with all reactants, all products or some random mix, and once it hits equilibrium, Q always comes out to the same K (at a given temperature). The only thing that changes K is the *temperature*.

Technically K doesn't have units. It's really built from ratios to a standard concentration (1 M), so the units cancel out. You just plug in the molarities and write the number.

*Ex.* 0.10 mol of #ce("NO2") is put in a 1.0 L flask at 25 °C, where it reacts by #ce("2 NO2(g) <=> N2O4(g)"). (a) What's Q before anything reacts? (b) At equilibrium, #ce("[NO2]") = 0.016 M and #ce("[N2O4]") = 0.042 M. What's K?

*Solution*

+ Before anything reacts, there's no #ce("N2O4") at all, so the top is zero:
  $ Q_c = #ce("[N2O4]") / #ce("[NO2]")^2 = 0 / (0.10)^2 = #ans[0] $
+ At equilibrium, Q is K, so plug in the equilibrium concentrations:
  $ K_c = 0.042 / (0.016)^2 = #ans[$1.6 times 10^2$] $

==== The Magnitude of K

The size of K tells you what the equilibrium mixture looks like. Since products are on top, a big K means there's a lot of products at equilibrium, and a small K means it's mostly still reactants. @tab13-magnitude has the rough cutoffs.

#figure(
  table(
    columns: (auto, 1fr, 1.15fr),
    align: (center, left, left),
    [*K*], [*At equilibrium*], [*Example*],
    [$K > 10^3$], [mostly products (the reaction goes almost to completion)], [#ce("H2 + Cl2 <=> 2 HCl"), $K approx 10^33$],
    [$10^(-3) < K < 10^3$], [a good amount of both reactants and products], [#ce("H2 + I2 <=> 2 HI"), $K = 50.0$],
    [$K < 10^(-3)$], [mostly reactants (barely reacts)], [#ce("N2 + O2 <=> 2 NO"), $K = 4.1 times 10^(-4)$ at 2000 °C],
  ),
  caption: [What the size of K tells you. The cutoffs are rules of thumb, not exact lines],
) <tab13-magnitude>

K only tells you *where* the reaction ends up, not *how fast* it gets there. A reaction can have a huge K and still be really slow. That's kinetics (Chapter 12), which is a totally separate question.

==== Predicting the Direction of a Reaction

This is where Q gets Very Useful. If you know K and you know the concentrations right now, you can calculate Q and compare it to K to find out which way the reaction has to go to reach equilibrium. The reaction always moves to make Q equal to K, as shown in @fig13-q-k.

- *Q < K* - there's too much reactant and not enough product, so the reaction goes *forward* (shifts right, toward products)
- *Q > K* - there's too much product, so the reaction goes in *reverse* (shifts left, toward reactants)
- *Q = K* - it's already at equilibrium, so nothing changes

#fig("figures/q-k.svg", [Comparing Q to K. A reaction always moves toward Q = K. If Q is too small, it makes more products, and if Q is too big, it makes more reactants], width: 90%) <fig13-q-k>

*Ex.* For #ce("CO(g) + H2O(g) <=> CO2(g) + H2(g)"), $K_c = 0.64$. Which way does the reaction go in each of these mixtures?

#align(center, table(
  columns: 4,
  align: center,
  [], [*Mixture 1*], [*Mixture 2*], [*Mixture 3*],
  [#ce("[CO]")], [0.020 M], [0.011 M], [0.0094 M],
  [#ce("[H2O]")], [0.020 M], [0.0011 M], [0.0025 M],
  [#ce("[CO2]")], [0.0040 M], [0.037 M], [0.0015 M],
  [#ce("[H2]")], [0.0040 M], [0.046 M], [0.0076 M],
))

*Solution*

The reaction quotient is

$ Q_c = (#ce("[CO2]") #ce("[H2]")) / (#ce("[CO]") #ce("[H2O]")) $

+ Mixture 1:
  $ Q_c = ((0.0040)(0.0040)) / ((0.020)(0.020)) = 0.040 $
  0.040 < 0.64, so Q < K and the reaction goes #ans[forward]
+ Mixture 2:
  $ Q_c = ((0.037)(0.046)) / ((0.011)(0.0011)) = 1.4 times 10^2 $
  140 > 0.64, so Q > K and the reaction goes #ans[in reverse]
+ Mixture 3:
  $ Q_c = ((0.0015)(0.0076)) / ((0.0094)(0.0025)) = 0.49 $
  0.49 < 0.64, so Q < K and the reaction goes #ans[forward]

=== Homogeneous Equilibria

- *Homogeneous equilibrium* - everything (reactants and products) is in the same phase. Usually that's all gases, or all dissolved in the same solution

The equilibria in Chapter 14 are homogeneous ones in water, like a weak acid ionizing:

#rxn("HF(aq) + H2O(l) <=> H3O^+(aq) + F^-(aq)")

Water shows up here, but it's the *solvent*. There's so much of it that its concentration basically doesn't change, so it's left out of K. That's why $K_a$ in Chapter 14 never has #ce("[H2O]") in it.

==== $K_c$ and $K_P$

For reactions with gases, we can also write K using *partial pressures* instead of molarities. That version is called $K_P$ (P for pressure), and the pressures are in atm:

$ K_P = (P_C^x P_D^y) / (P_A^m P_B^n) $

$K_c$ and $K_P$ describe the same equilibrium, just with different numbers. They're connected by the ideal gas law. Since $P V = n R T$, the pressure of a gas is $P = (n \/ V) R T$, and $n \/ V$ is just molarity. So every pressure is a concentration times $R T$, and putting that into $K_P$ gives

$ K_P = K_c (R T)^(Delta n) $

- $Delta n$ - moles of *gas* products minus moles of *gas* reactants (from the coefficients)
- $R$ - 0.08206 L·atm/(mol·K)
- $T$ - temperature in *kelvin*

If $Delta n = 0$ (same number of gas moles on both sides), then $K_P = K_c$.

*Ex.* For #ce("CS2(g) + 4 H2(g) <=> CH4(g) + 2 H2S(g)"), $K_c = 0.28$ at 900 °C. What's $K_P$?

*Solution*

+ Count the gas moles. There are 1 + 2 = 3 on the product side and 1 + 4 = 5 on the reactant side:
  $ Delta n = 3 - 5 = -2 $
+ Convert the temperature to kelvin and find $R T$:
  $ R T = (0.08206 "L atm") / ("mol" #x("K")) times 1173 #x("K") = 96.26 ("L atm") / "mol" $
+ Plug into the formula:
  $ K_P = K_c (R T)^(Delta n) = (0.28)(96.26)^(-2) = #ans[$3.0 times 10^(-5)$] $

The negative $Delta n$ is the part that's easy to mess up. A negative exponent means you *divide* by $(R T)^2$, so $K_P$ is way smaller than $K_c$ here.

=== Heterogeneous Equilibria

- *Heterogeneous equilibrium* - the reactants and products are in *different* phases (like a solid and a gas, or a solid and ions in water)

The rule is that *pure solids and pure liquids are left out of K*. Only gases and dissolved (aq) things go in. A pure solid's "concentration" is just its density, which doesn't change no matter how much of it you have, so it gets treated as 1.

For example, lead(II) chloride dissolving in water:

#rxn("PbCl2(s) <=> Pb^2+(aq) + 2 Cl^-(aq)")

$ K_c = #ce("[Pb^2+]") #ce("[Cl^-]")^2 $

The solid #ce("PbCl2") isn't in there at all. (This exact kind of K is the solubility product, $K_(s p)$, from Chapter 15.) Here's another one where a solid is the product:

#rxn("CaO(s) + CO2(g) <=> CaCO3(s)")

$ K_c = 1 / #ce("[CO2]") #h(3em) K_P = 1 / P_(#ce("CO2")) $

Both solids drop out, so only the #ce("CO2") is left. And the bromine example from 13.1 works the same way. The liquid drops out, so $K_c = #ce("[Br2(g)]")$, which is why the vapor pressure of a liquid is constant at a given temperature.

*Ex.* Write $K_c$ and $K_P$ for #ce("C(s) + 2 S(g) <=> CS2(g)").

*Solution*

#block(breakable: false)[
The carbon is a solid, so it's left out:

$ K_c = #ce("[CS2]") / #ce("[S]")^2 #h(3em) K_P = P_(#ce("CS2")) / (P_(#ce("S")))^2 $
]

=== Coupled Equilibria

Sometimes you need the K for a reaction that isn't in any table, but you can build it out of reactions that are. Reactions that share species like this are called *coupled equilibria*. There are three rules for what happens to K when you mess with the equation, and they're all in @tab13-coupled.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, center, left),
    [*What you do to the equation*], [*New K*], [*Why*],
    [Flip it (reverse it)], [$1 \/ K$], [products and reactants swap, so the fraction flips],
    [Multiply the coefficients by $n$], [$K^n$], [every exponent gets multiplied by $n$],
    [Add two equations together], [$K_1 times K_2$], [the shared species cancel when you multiply the two fractions],
  ),
  caption: [How K changes when you change the equation. Adding equations means *multiplying* the K values, not adding them],
) <tab13-coupled>

For example, earlier in this section we found $K_c = 1.6 times 10^2$ for #ce("2 NO2(g) <=> N2O4(g)"). Flipping it gives

#rxn("N2O4(g) <=> 2 NO2(g)")

$ K'_c = 1 / (1.64 times 10^2) = 6.1 times 10^(-3) $

And cutting the original in half (multiplying by $1 \/ 2$) gives #ce("NO2(g) <=> 1/2 N2O4(g)") with $K'_c = (164)^(1\/2) = 13$.

*Ex.* Use these two reactions to find K for #ce("2 HF(aq) + C2O4^2-(aq) <=> 2 F^-(aq) + H2C2O4(aq)").

$ #ce("HF(aq) <=> H^+(aq) + F^-(aq)") #h(3em) K_1 = 6.8 times 10^(-4) $
$ #ce("H2C2O4(aq) <=> 2 H^+(aq) + C2O4^2-(aq)") #h(3em) K_2 = 3.8 times 10^(-6) $

*Solution*

+ The target has 2 HF on the left, so double the first reaction. That squares its K:
  $ #ce("2 HF(aq) <=> 2 H^+(aq) + 2 F^-(aq)") #h(3em) K = (6.8 times 10^(-4))^2 = 4.6 times 10^(-7) $
+ The target has #ce("H2C2O4") on the right, so flip the second reaction. That flips its K:
  $ #ce("2 H^+(aq) + C2O4^2-(aq) <=> H2C2O4(aq)") #h(3em) K = 1 / (3.8 times 10^(-6)) = 2.6 times 10^5 $
+ Add the two. The 2 #ce("H^+") cancel, which leaves exactly the target reaction, so multiply the two K's:
  $ K = (4.6 times 10^(-7))(2.6 times 10^5) = #ans[0.12] $

(Done without rounding in between, it's $(6.8 times 10^(-4))^2 \/ (3.8 times 10^(-6)) = 0.12$, same thing.)

== Shifting Equilibria: Le Châtelier's Principle

Once a reaction is at equilibrium it stays there, unless something comes along and messes with it. That "something" is called a *stress*.

- *Le Châtelier's principle* - when a system at equilibrium is put under a stress, it shifts in the direction that relieves the stress, until it gets to a new equilibrium

The way it actually works: a stress makes the forward and reverse rates unequal for a bit. Whichever one is faster wins until the rates match again. Another way to see it is with Q. A stress changes Q (or K) so that $Q != K$, and then the reaction moves to fix that, just like in @fig13-q-k.

The stresses are changing a concentration, changing the pressure or volume of a gas, and changing the temperature. @tab13-stress at the end of this section sums all of them up.

=== Effect of a Change in Concentration

The rule for concentration is pretty intuitive. The reaction shifts *away* from whatever you add, and *toward* whatever you take away.

Take the reaction between hydrogen and iodine at 400 °C:

#rxn("H2(g) + I2(g) <=> 2 HI(g)")

$ K_c = #ce("[HI]")^2 / (#ce("[H2]") #ce("[I2]")) = 50.0 $

- *Add #ce("H2") or #ce("I2")* (or remove HI) - shifts *right*, making more HI
- *Remove #ce("H2") or #ce("I2")* (or add HI) - shifts *left*, making more #ce("H2") and #ce("I2")

You can check this with Q. Say a mixture is at equilibrium with #ce("[H2]") = #ce("[I2]") = 0.100 M and #ce("[HI]") = 0.707 M. Then we add more #ce("H2") so that #ce("[H2]") jumps to 0.200 M. Right after we add it,

$ Q_c = (0.707)^2 / ((0.200)(0.100)) = 25.0 $

25.0 < 50.0, so Q < K and the reaction shifts right. @fig13-h2-added shows what happens next. Some of the extra #ce("H2") reacts with #ce("I2") to make more HI, until it settles at a new equilibrium (#ce("[H2]") = 0.170 M, #ce("[I2]") = 0.070 M, #ce("[HI]") = 0.768 M). The #ce("H2") doesn't go all the way back down to 0.100 M. The reaction only uses up *part* of what you added.

#fig("figures/h2-added.svg", [Adding #ce("H2") to an equilibrium mixture of #ce("H2"), #ce("I2") and HI at 400 °C. #ce("[H2]") jumps up, then the reaction shifts right: #ce("H2") and #ce("I2") go down and HI goes up until Q = K again], width: 82%) <fig13-h2-added>

The new equilibrium has different concentrations, but if you plug them into the K expression you still get 50.0. *Changing a concentration does NOT change K.* It only changes where the system ends up.

Also, adding or removing a pure solid or liquid does nothing, since they aren't in K. Adding more #ce("CaCO3(s)") to the #ce("CaO")/#ce("CO2") reaction doesn't shift it at all.

==== Changing the Pressure or Volume of a Gas

For gases, the partial pressure goes right along with the concentration ($P = [X] R T$), so changing a partial pressure acts the same as changing a concentration. The trickier one is changing the *volume* of the container, because that changes *all* the pressures at once.

If you squeeze a gas mixture into a smaller volume, every partial pressure goes up. The system relieves that by shifting toward the side with *fewer moles of gas*, since fewer gas molecules means less pressure. This is shown in @fig13-compress for #ce("2 NO2(g) <=> N2O4(g)"). Squeezing the box makes some #ce("NO2") pair up into #ce("N2O4"), because one #ce("N2O4") takes up less "pressure" than the two #ce("NO2") it came from.

#fig("figures/compress.svg", [Squeezing an equilibrium mixture of #ce("NO2") and #ce("N2O4") into a smaller volume. Right after the squeeze Q > K, so the reaction shifts toward #ce("N2O4"), the side with fewer gas molecules], width: 92%) <fig13-compress>

- *Decrease the volume* (increase the pressure) - shifts toward the side with *fewer* moles of gas
- *Increase the volume* (decrease the pressure) - shifts toward the side with *more* moles of gas
- *Same number of gas moles on both sides* - changing the volume does nothing

The last one is why squeezing the #ce("H2 + I2 <=> 2 HI") mixture doesn't shift it. There are 2 moles of gas on each side, so all the pressures go up by the same factor and Q stays equal to K.

You can check the first rule with Q too. For #ce("2 NO2(g) <=> 2 NO(g) + O2(g)"), there are 2 moles of gas on the left and 3 on the right. If you cut the volume to 1/3, every concentration triples, so

$ Q' = (3#ce("[NO]"))^2 (3#ce("[O2]")) / (3#ce("[NO2]"))^2 = 3 Q $

The new Q is 3 times bigger than K, so it shifts *left*, toward the 2 moles of gas, which is what the rule says too.

One trap: adding a gas that isn't part of the reaction (like argon) at constant volume raises the *total* pressure, but it doesn't change any of the reacting gases' partial pressures. So there's no shift.

=== Equilibrium and Soft Drinks

Soda is a nice everyday example of this. Carbonated water was first made by Joseph Priestley in 1767. Today a soda is a bunch of equilibria that are all linked together:

#rxn("CO2(g) <=> CO2(aq)")
#rxn("CO2(aq) + H2O(l) <=> H2CO3(aq)")
#rxn("H2CO3(aq) + H2O(l) <=> H3O^+(aq) + HCO3^-(aq)")

When it's bottled, the company pumps in #ce("CO2") at high pressure, which pushes the first equilibrium right so a lot of #ce("CO2") dissolves. The bottle is filled almost to the top, so only a tiny bit of #ce("CO2") can escape into the gas space before the drink settles at equilibrium.

When you open it, the #ce("CO2") pressure above the drink drops way down (that's the hiss). Now there's too little #ce("CO2(g)"), so all three equilibria shift left and the dissolved #ce("CO2") comes out as bubbles. That shift is slow, which is why the soda stays fizzy for a while. Once it finally reaches equilibrium with the air, there's barely any #ce("CO2") left in it, and the drink tastes flat.

=== Effect of a Change in Temperature

Temperature is the one stress that's different from all the others, because changing the temperature *changes K itself*. Concentration and pressure changes just move the system to a new spot with the same K. A temperature change gives a whole new K. (That's because K is the ratio of the forward and reverse rate constants, and rate constants depend on temperature, from the Arrhenius equation in Chapter 12.)

The trick to predicting the shift is to treat *heat like a reactant or product*:

- *Endothermic* ($Delta H > 0$) - heat is a *reactant*. Raising T is like adding a reactant, so it shifts *right* and K goes *up*
- *Exothermic* ($Delta H < 0$) - heat is a *product*. Raising T is like adding a product, so it shifts *left* and K goes *down*

Cooling does the opposite in both cases.

#block(breakable: false)[
For example, breaking up #ce("N2O4") is endothermic:

#rxn("N2O4(g) + heat <=> 2 NO2(g)")

$ Delta H = +57.20 "kJ" $
]

Heat it up and it shifts right, toward more brown #ce("NO2"). Cool it down (like putting the flask in ice) and it shifts left, so the gas gets lighter as it turns back into colorless #ce("N2O4").

=== Effect of a Catalyst

A catalyst speeds up a reaction by giving it a different path with a lower activation energy. The important part is that it lowers the energy hill by the *same amount in both directions*, as shown in @fig13-catalyst. So the forward and reverse reactions both speed up by the same factor.

#fig("figures/catalyst.svg", [The energy diagram for a reaction with and without a catalyst. The catalyst lowers the activation energy for both the forward and the reverse reaction, and ΔH stays the same], width: 80%) <fig13-catalyst>

That means a catalyst does *NOT* shift the equilibrium and does *NOT* change K. It just gets the reaction to equilibrium faster.

==== The Haber-Bosch Process

The best example of all of this together is how ammonia is made for fertilizer, the *Haber-Bosch process*:

#rxn("N2(g) + 3 H2(g) <=> 2 NH3(g)")

$ Delta H = -92.2 "kJ" $

The problem is that this reaction fights itself. It's exothermic, so low temperatures give the biggest K and the most ammonia. But at low temperatures the reaction is so slow that it's basically useless. So the conditions are a compromise that uses everything from this section:

- *High pressure* (about 150-250 atm) - there are 4 moles of gas on the left and 2 on the right, so squeezing it shifts it right toward #ce("NH3")
- *Removing #ce("NH3")* as it forms - taking a product away keeps pulling it to the right
- *Moderate temperature* (about 400-500 °C) - hot enough to be fast, even though K is smaller here ($K_P$ is only about $1.5 times 10^(-5)$ at 500 °C)
- *A catalyst* (mostly iron) - doesn't change K, but makes it fast enough at that temperature

The US makes about two billion pounds of ammonia a year this way, mostly for fertilizer but also for plastics, dyes and explosives.

@tab13-stress puts all the stresses from this section in one place. The last column is the one people get wrong the most: only temperature changes K.

#figure(
  table(
    columns: (auto, 1fr, auto),
    align: (left, left, center),
    [*Stress*], [*Which way it shifts*], [*K changes?*],
    [add a reactant or remove a product], [right (toward products)], [no],
    [remove a reactant or add a product], [left (toward reactants)], [no],
    [add or remove a pure solid or liquid], [no shift], [no],
    [decrease the volume (raise the pressure)], [toward fewer moles of gas], [no],
    [increase the volume (lower the pressure)], [toward more moles of gas], [no],
    [add an inert gas at constant volume], [no shift], [no],
    [raise the temperature], [the endothermic direction], [yes],
    [lower the temperature], [the exothermic direction], [yes],
    [add a catalyst], [no shift (equilibrium is just reached faster)], [no],
  ),
  caption: [How an equilibrium responds to each kind of stress. Temperature is the only one that changes the value of K],
) <tab13-stress>

== Equilibrium Calculations

Now for the math. Almost every equilibrium problem is one of three kinds: find K from concentrations, find one missing concentration from K, or find all the equilibrium concentrations from the starting ones. The tool for the last two is the *ICE table*.

==== Relative Changes in Concentration

- *ICE table* - a table with a row for the #strong[I]nitial concentrations, the #strong[C]hange in each one, and the #strong[E]quilibrium concentrations

The key to the C row is that the changes aren't random. They have to follow the *coefficients* of the balanced equation. If one thing changes by x, everything else changes by x times its coefficient, with a minus sign for whatever gets used up and a plus sign for whatever gets made.

*Ex.* For #ce("C2H2(g) + 2 Br2(g) <=> C2H2Br4(g)"), the change in #ce("[C2H2]") is −x. What are the changes for #ce("Br2") and #ce("C2H2Br4")?

*Solution*

#ce("C2H2") is being used up, so the reaction is going forward. #ce("Br2") has a coefficient of 2, so it's used up twice as fast, and #ce("C2H2Br4") is made at the same rate as #ce("C2H2") is used:

$ Delta #ce("[Br2]") = #ans[$-2x$] #h(3em) Delta #ce("[C2H2Br4]") = #ans[$+x$] $

=== Calculation of an Equilibrium Constant

If you know all the equilibrium concentrations, just plug them into K. If you only know the starting concentrations and *one* equilibrium concentration, use an ICE table to find the rest first.

*Ex.* Iodine reacts with iodide to make triiodide: #ce("I2(aq) + I^-(aq) <=> I3^-(aq)"). A solution starts with #ce("[I2]") = #ce("[I^-]") = $1.000 times 10^(-3)$ M and no #ce("I3^-"). At equilibrium, #ce("[I2]") = $6.61 times 10^(-4)$ M. What's $K_c$?

*Solution*

+ Set up the ICE table. The reaction has to go forward (there's no product yet), so the reactants get −x and the product gets +x:
  #ice(([#ce("I2")], [#ce("I^-")], [#ce("I3^-")]), ([$1.000 times 10^(-3)$], [$1.000 times 10^(-3)$], [0]), ([−x], [−x], [+x]), ([$1.000 times 10^(-3) - x$], [$1.000 times 10^(-3) - x$], [x]))
+ We know the equilibrium #ce("[I2]"), so solve for x from the #ce("I2") column:
  $ 1.000 times 10^(-3) - x = 6.61 times 10^(-4) #h(2em) x = 3.39 times 10^(-4) "M" $
  So at equilibrium #ce("[I^-]") = $6.61 times 10^(-4)$ M and #ce("[I3^-]") = $3.39 times 10^(-4)$ M
+ Plug the equilibrium row into K:
  $ K_c = #ce("[I3^-]") / (#ce("[I2]") #ce("[I^-]")) = (3.39 times 10^(-4)) / ((6.61 times 10^(-4))(6.61 times 10^(-4))) = #ans[776] $

=== Calculation of a Missing Equilibrium Concentration

If you know K and every equilibrium concentration except one, there's no ICE table needed. Just solve the K expression for the one you're missing.

*Ex.* At 2000 °C, $K_c = 4.1 times 10^(-4)$ for #ce("N2(g) + O2(g) <=> 2 NO(g)"). An equilibrium mixture has #ce("[N2]") = 0.036 M and #ce("[O2]") = 0.0089 M. What's #ce("[NO]")?

*Solution*

+ Write K and solve it for #ce("[NO]"):
  $ K_c = #ce("[NO]")^2 / (#ce("[N2]") #ce("[O2]")) #h(2em) #ce("[NO]") = sqrt(K_c #ce("[N2]") #ce("[O2]")) $
+ Plug in:
  $ #ce("[NO]") = sqrt((4.1 times 10^(-4))(0.036)(0.0089)) = #ans[$3.6 times 10^(-4)$ M] $

You can always check this kind of answer by plugging everything back into K. $(3.6 times 10^(-4))^2 \/ ((0.036)(0.0089)) = 4.0 times 10^(-4)$, which matches $4.1 times 10^(-4)$ within rounding.

=== Calculation of Equilibrium Concentrations from Initial Concentrations

This is the big one. You know K and where you start, and you want everything at equilibrium. The steps are:

+ If the starting mixture has both reactants and products, calculate Q and compare it to K to find out which way it goes. That tells you which side gets −x and which gets +x
+ Make an ICE table, with the C row following the coefficients
+ Plug the E row into the K expression and solve for x
+ Use x to get every equilibrium concentration, then check by plugging them back into K

The hard part is step 3. Depending on the problem, there are three ways the algebra goes.

==== Perfect Squares

Sometimes both sides of the K expression are perfect squares, and you can just take the square root of both sides. No quadratic needed.

*Ex.* For #ce("CH3CO2H + C2H5OH <=> CH3CO2C2H5 + H2O") (acetic acid + ethanol make ethyl acetate + water, all dissolved in a solvent), $K_c = 4.0$. A mixture starts with 0.15 M of each reactant and 0.40 M of each product. What are the equilibrium concentrations?

*Solution*

+ There's product already, so check Q first:
  $ Q_c = ((0.40)(0.40)) / ((0.15)(0.15)) = 7.1 $
  7.1 > 4.0, so Q > K and the reaction goes in *reverse*. That means the products get −x and the reactants get +x
+ Set up the ICE table going in reverse:
  #ice(([#ce("CH3CO2H")], [#ce("C2H5OH")], [#ce("CH3CO2C2H5")], [#ce("H2O")]), ([0.15], [0.15], [0.40], [0.40]), ([+x], [+x], [−x], [−x]), ([0.15 + x], [0.15 + x], [0.40 − x], [0.40 − x]))
+ Plug into K. The top and bottom are both squares:
  $ 4.0 = (0.40 - x)^2 / (0.15 + x)^2 $
  Take the square root of both sides:
  $ 2.0 = (0.40 - x) / (0.15 + x) #h(2em) 0.30 + 2x = 0.40 - x #h(2em) x = 0.033 "M" $
+ Use x to get the concentrations:
  $ #ce("[CH3CO2H]") = #ce("[C2H5OH]") = 0.15 + 0.033 = #ans[0.18 M] $
  $ #ce("[CH3CO2C2H5]") = #ce("[H2O]") = 0.40 - 0.033 = #ans[0.37 M] $

Check: $(0.367)^2 \/ (0.183)^2 = 4.0$. And it makes sense that the products went down, since there was too much of them to start with.

==== Using the Quadratic Formula

Most of the time it won't be a perfect square. Then you have to rearrange it into $a x^2 + b x + c = 0$ and use the quadratic formula:

$ x = (-b plus.minus sqrt(b^2 - 4 a c)) / (2 a) $

You'll get two answers, but only one of them makes sense. Throw out any x that gives a negative concentration.

*Ex.* For #ce("PCl5(g) <=> PCl3(g) + Cl2(g)"), $K_c = 0.0211$ at a certain temperature. If a flask starts with 1.00 M #ce("PCl5") and nothing else, what are the equilibrium concentrations?

*Solution*

+ Only reactant at the start, so it has to go forward:
  #ice(([#ce("PCl5")], [#ce("PCl3")], [#ce("Cl2")]), ([1.00], [0], [0]), ([−x], [+x], [+x]), ([1.00 − x], [x], [x]))
+ Plug into K and rearrange into the quadratic form:
  $ 0.0211 = x^2 / (1.00 - x) #h(2em) x^2 + 0.0211 x - 0.0211 = 0 $
+ Here $a = 1$, $b = 0.0211$ and $c = -0.0211$:
  $ x = (-0.0211 plus.minus sqrt((0.0211)^2 - 4(1)(-0.0211))) / (2(1)) = 0.135 "or" -0.156 $
  The negative one would give negative #ce("PCl3"), which is impossible, so $x = 0.135$ M
+ Use x to get the concentrations:
  $ #ce("[PCl5]") = 1.00 - 0.135 = #ans[0.865 M] #h(2em) #ce("[PCl3]") = #ce("[Cl2]") = #ans[0.135 M] $

Check: $(0.135)^2 \/ 0.865 = 0.0211$. It matches K.

==== The Small-x Approximation

When K is *really* small, the reaction barely goes forward, so x ends up tiny compared to the starting concentration. Then you can drop the x in something like $0.15 - x$ and skip the quadratic. This is the *small-x approximation*, and Chapter 14 uses it constantly.

*Ex.* What are the equilibrium concentrations in 0.15 M HCN? #ce("HCN(aq) <=> H^+(aq) + CN^-(aq)"), and $K_c = 4.9 times 10^(-10)$.

*Solution*

+ Set up the ICE table:
  #ice(([#ce("HCN")], [#ce("H^+")], [#ce("CN^-")]), ([0.15], [0], [0]), ([−x], [+x], [+x]), ([0.15 − x], [x], [x]))
+ K is tiny, so assume x is way smaller than 0.15 and drop it from the bottom:
  $ 4.9 times 10^(-10) = x^2 / (0.15 - x) approx x^2 / 0.15 #h(2em) x = sqrt((4.9 times 10^(-10))(0.15)) = 8.6 times 10^(-6) "M" $
+ So the equilibrium concentrations are
  $ #ce("[H^+]") = #ce("[CN^-]") = #ans[$8.6 times 10^(-6)$ M] #h(2em) #ce("[HCN]") = 0.15 - 0.0000086 approx #ans[0.15 M] $
+ Check the approximation. x is $(8.6 times 10^(-6)) \/ 0.15 times 100% = 0.0057%$ of the starting concentration

The rule of thumb is that the approximation is OK as long as x is *less than 5%* of the number you dropped it from. Here it's 0.0057%, so it's totally fine. If it comes out more than 5%, go back and do the quadratic. Always check!

#block(breakable: false)[
#heading(level: 2, numbering: none)[Chapter 13 Summary] <summary13>

The big ideas from this chapter:

- *Equilibrium* - forward rate = reverse rate, so the concentrations stay *constant* (not equal). The reactions never stop
- *Reaction quotient* - Q is products over reactants, each raised to the power of its coefficient. At equilibrium Q = K
- *Size of K* - big K means mostly products, small K means mostly reactants. K says nothing about speed
- *Q vs. K* - Q < K goes forward, Q > K goes in reverse, Q = K is at equilibrium
- *What goes in K* - gases and (aq) only. Pure solids, pure liquids and the solvent are left out
- *$K_P$ and $K_c$* - $K_P = K_c (R T)^(Delta n)$, with $Delta n$ = gas moles of products − gas moles of reactants and T in kelvin
- *Changing the equation* - flip it: $1 \/ K$. Multiply by n: $K^n$. Add two: $K_1 times K_2$
- *Le Châtelier* - the reaction shifts away from what you add and toward what you remove. Squeezing a gas shifts toward fewer gas moles. Heat counts as a reactant (endothermic) or a product (exothermic)
- *What changes K* - only temperature. A catalyst doesn't shift anything, it just gets there faster
- *ICE tables* - the C row follows the coefficients. Solve by perfect square, the quadratic formula, or the small-x approximation (check that x is under 5%)
]

Every equilibrium calculation starts the same way: write the balanced equation and the K expression. If it starts with a mix, check Q to see which way it goes. Then it's an ICE table and some algebra.
