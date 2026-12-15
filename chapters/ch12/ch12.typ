#import "/template.typ": *

#show: chapter.with(12)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let c(s) = [\[#ce(s)\]]

= Kinetics

Up until now we've only asked two questions about a reaction: what does it make, and how much of it? This chapter asks a new one, which is *how fast?* Some reactions are basically instant, like an explosion or two solutions of ions making a precipitate. Others take forever. Iron rusts over years, and the diamond in a ring is technically turning into graphite, just so slowly that nobody will ever see it happen. *Chemical kinetics* is the study of how fast reactions go and why.

The chapter goes in this order. First we define a reaction rate and learn how to measure one. Then we look at the things that make a reaction faster or slower. After that we write rate laws, which connect the rate to concentrations, and integrated rate laws, which tell us how much is left after some amount of time. Then we explain *why* reactions have the speeds they do with collision theory and activation energy. Last, we look at the actual steps a reaction takes (its mechanism) and at catalysts, which speed reactions up without getting used up.

== Chemical Reaction Rates

- *Reaction rate* - how fast the concentration of a reactant goes down or a product goes up, per unit of time. It's usually in mol L#super[−1] s#super[−1] (M/s), but any time unit works
- *Δ (delta)* - "change in," always final minus initial. So Δ[A] = [A]#sub[final] − [A]#sub[initial]
- *[A]* - square brackets mean "the molar concentration of A" in mol/L

A rate is just a change divided by a time, like miles per hour for a car. For a reactant A that gets used up, the rate is

$ "rate" = -(Delta [A])/(Delta t) $

The minus sign is there because [A] is *going down*, so Δ[A] is negative, and we want rates to be positive numbers. For a product the concentration goes up, so there's no minus sign.

Let's do a real one. Hydrogen peroxide breaks down into water and oxygen:

#rxn("2 H2O2(aq) -> 2 H2O(l) + O2(g)")

@tab12-h2o2 has data for a 1.000 M solution of #ce("H2O2") at 40 °C. Every 6 hours the concentration gets cut in half. The last column is the average rate over each 6-hour stretch, and you can see the rate keeps dropping as the #ce("H2O2") runs out. That's super common. Most reactions slow down as their reactants get used up, since there's less stuff around to react.

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: center,
    [*Time (h)*], [*#c("H2O2") (mol/L)*], [*Δ#c("H2O2") (mol/L)*], [*Δt (h)*], [*Average rate (mol L#super[−1] h#super[−1])*],
    [0.00], [1.000], [], [], [],
    [6.00], [0.500], [−0.500], [6.00], [0.0833],
    [12.00], [0.250], [−0.250], [6.00], [0.0417],
    [18.00], [0.125], [−0.125], [6.00], [0.0208],
    [24.00], [0.0625], [−0.0625], [6.00], [0.0104],
  ),
  caption: [Decomposition of #ce("H2O2") at 40 °C. The rate in each row is $-Delta #c("H2O2") \/ Delta t$ over the 6 hours before it, and it gets cut in half every time the concentration does],
) <tab12-h2o2>

*Ex.* Using @tab12-h2o2, what is the average rate of decomposition of #ce("H2O2") between 6.00 h and 12.00 h?

*Solution*

+ Find the change in concentration. Δ#c("H2O2") = 0.250 − 0.500 = −0.250 mol/L, and Δt = 12.00 − 6.00 = 6.00 h
+ Plug into the rate, and don't forget the minus sign for a reactant:
  $ "rate" = -(Delta #c("H2O2"))/(Delta t) = -(-0.250 "mol/L")/(6.00 "h") = #ans[0.0417 mol L#super[−1] h#super[−1]] $

An average rate only tells you about a whole stretch of time, though. The rate is changing every second, so we usually want the rate at one exact moment. That's the *instantaneous rate*. If you graph concentration against time, the average rate is the slope of a straight line between two points on the curve, and the instantaneous rate is the slope of the *tangent line* that just touches the curve at one point. All three kinds are drawn in @fig12-h2o2.

- *Average rate* - the slope between two points, over a stretch of time (the orange dashed line)
- *Instantaneous rate* - the slope of the tangent at one moment (the green line at 12 h)
- *Initial rate* - the instantaneous rate right at t = 0, when the reaction starts (the red line)

#fig("figures/h2o2.svg", [Concentration of #ce("H2O2") vs. time. The average rate from 0 to 6 h is the slope of the dashed line. The instantaneous rates are slopes of tangent lines, and at t = 0 that's called the initial rate]) <fig12-h2o2>

Notice in @fig12-h2o2 that the initial rate (0.116 mol L#super[−1] h#super[−1]) is bigger than the average rate over the first 6 hours (0.0833). That makes sense, since the reaction is at its fastest at the very start and keeps slowing down after that.

=== Reaction Rates in Analysis: Test Strips for Urinalysis

Reaction rates get used in medicine all the time. A urine test strip has little pads on it, and each pad has chemicals that react with one thing, like glucose. The more glucose there is, the faster the reaction goes, so the faster the pad changes color. That's why the instructions say to read the strip after an exact amount of time (like 30 seconds). If you compare the color to the chart at the right time, you're really measuring a reaction rate, and from it you get the concentration. Wait too long and every pad looks dark, so the reading is wrong.

=== Relative Rates of Reaction

For #ce("H2O2"), the rate we measured was for #ce("H2O2") being used up. But we could also measure how fast #ce("O2") gets made, and we'd get a different number! Look at the coefficients. Every time 2 #ce("H2O2") break down, only 1 #ce("O2") forms, so #ce("O2") shows up at half the speed that #ce("H2O2") disappears.

So that everyone gets the *same* rate for a reaction no matter which chemical they watch, we divide each rate by that chemical's coefficient. For a general reaction

#rxn("a A + b B -> c C + d D")

the rate of the reaction is

$ "rate" = -1/a (Delta [A])/(Delta t) = -1/b (Delta [B])/(Delta t) = 1/c (Delta [C])/(Delta t) = 1/d (Delta [D])/(Delta t) $

Reactants get the minus sign, and products don't. This is the same idea as the mole ratio from stoichiometry, just with rates.

You can see it in @fig12-nh3, where ammonia breaks down into nitrogen and hydrogen:

#rxn("2 NH3(g) -> N2(g) + 3 H2(g)")

At 500 s, the #ce("NH3") is going down at 1.94 × 10#super[−6] M/s. #ce("N2") is going up half as fast and #ce("H2") is going up 1.5 times as fast, because of the 2 : 1 : 3 coefficients. Divide each one by its coefficient and they all give the same rate of reaction, 9.70 × 10#super[−7] M/s.

#fig("figures/nh3.svg", [Concentrations during the decomposition of #ce("NH3"). The tangent slopes at 500 s are in the same 2 : 1 : 3 ratio as the coefficients]) <fig12-nh3>

#block(breakable: false)[
*Ex.* Write the relative rate expressions for the reaction

#rxn("4 NH3(g) + 5 O2(g) -> 4 NO(g) + 6 H2O(g)")

*Solution*

+ Divide each rate by its coefficient, with a minus sign for the two reactants:
  $ "rate" = -1/4 (Delta #c("NH3"))/(Delta t) = -1/5 (Delta #c("O2"))/(Delta t) = 1/4 (Delta #c("NO"))/(Delta t) = 1/6 (Delta #c("H2O"))/(Delta t) $
]

*Ex.* At one moment, #ce("H2O2") is breaking down at 3.20 × 10#super[−2] mol L#super[−1] h#super[−1]. How fast are #ce("H2O") and #ce("O2") being made at that moment?

*Solution*

+ The equation is #ce("2 H2O2 -> 2 H2O + O2"). Use the coefficients as a mole ratio and cross out the units:
  $ (3.20 times 10^(-2) #x("mol H2O2"))/("L" dot "h") times (#q("2", "mol H2O"))/(#xq("2", "mol H2O2")) = #ans[$3.20 times 10^(-2)$ mol #ce("H2O") L#super[−1] h#super[−1]] $
+ Same thing for oxygen, where it's 1 #ce("O2") for every 2 #ce("H2O2"):
  $ (3.20 times 10^(-2) #x("mol H2O2"))/("L" dot "h") times (#q("1", "mol O2"))/(#xq("2", "mol H2O2")) = #ans[$1.60 times 10^(-2)$ mol #ce("O2") L#super[−1] h#super[−1]] $

== Factors Affecting Reaction Rates <sec12-factors>

There are five main things that change how fast a reaction goes. Every one of them comes back to the same idea we'll prove in @sec12-collision: *molecules have to run into each other to react*. Anything that makes them collide more often, or hit harder, speeds the reaction up.

=== The Chemical Nature of the Reacting Substances

Some substances just react faster than others. Sodium and iron both react with the oxygen in air, but sodium turns into a white crust within seconds of being cut, while iron takes days or years to rust. It comes down to which bonds have to break and which ones form, and how easily the atoms give up or share electrons.

In general, reactions between ions in water are really fast, because no bonds have to break. The ions just have to find each other. When strong covalent bonds have to break, reactions are usually slower.

=== The Physical States of the Reactants

Reactants have to touch to react. If everything is in the same phase, like two gases or two solutions mixed together, the molecules are all mixed up and can collide anywhere. That's called a *homogeneous* reaction. If the reactants are in different phases, like a solid in a liquid, they can only react where they touch, which is the surface of the solid. That's a *heterogeneous* reaction.

So for a solid, *more surface area means a faster reaction*. Cutting a solid into smaller pieces doesn't change how much of it there is, but it exposes a lot more surface. As shown in @fig12-surface, cutting a 2 cm cube into 8 pieces doubles its surface area, and cutting it into 64 pieces doubles it again.

#fig("figures/surface.svg", [The same amount of solid cut into smaller and smaller pieces. Every cut exposes more surface for the other reactant to hit, so the reaction goes faster], width: 95%) <fig12-surface>

This is why iron powder fizzes right away in hydrochloric acid while an iron nail barely bubbles. It's also why fine dust can explode. Flour, sawdust and coal dust can all blow up in a factory, because each tiny grain is surrounded by air on every side.

=== Temperature of the Reactants

Almost every reaction goes faster when it's hotter. At a higher temperature the molecules move faster, so they collide more often, and more importantly, they hit harder. A rough rule of thumb is that *a 10 °C increase about doubles the rate* of a lot of reactions. (It's only a rule of thumb, and we'll see the real equation in @sec12-collision.)

This is the whole point of a refrigerator. Food spoils because of chemical reactions, mostly from bacteria, and cooling them down slows those reactions way down. The opposite is why we cook food, since heat speeds up the reactions that make it edible.

=== Concentrations of the Reactants

More concentrated reactants usually react faster. If there are more molecules packed into the same space, they run into each other more often. Something that burns slowly in air (which is only about 21% #ce("O2")) will burn really fast in pure oxygen. That's why oxygen tanks in hospitals have "no smoking" signs.

The same thing happens to marble and limestone statues outside. They're made of #ce("CaCO3"), and they wear away much faster in cities where the air has a higher concentration of pollutants like sulfur dioxide, which turn rain acidic.

=== The Presence of a Catalyst

- *Catalyst* - a substance that speeds up a reaction without getting used up itself

Hydrogen peroxide breaks down really slowly in the bottle. But when you pour it on a cut, it fizzes right away. That's because blood and cells have an enzyme called *catalase* that's a catalyst for the decomposition, and the bubbles are the #ce("O2"). A catalyst works by giving the reaction a different path that's easier to go through. We'll see exactly how in @sec12-catalysis.

== Rate Laws

In the last section we said that more concentrated reactants usually react faster. A *rate law* says exactly *how much* faster, as an equation. For a reaction

#rxn("a A + b B -> products")

the rate law looks like

$ "rate" = k [A]^m [B]^n $

where

- *k* - the *rate constant*. It's a number that's different for every reaction and changes with temperature, but it doesn't depend on concentration
- *m and n* - the *reaction orders*. m is the order with respect to A, and n is the order with respect to B. They're usually 0, 1 or 2
- *Overall order* - all the orders added up, m + n

*The orders have NOTHING to do with the coefficients in the balanced equation!!!* You can't look at "2 NO" and say the order in NO is 2. The orders have to be found from experiments. Sometimes they happen to match the coefficients, but you can't count on it.

The order tells you what happens to the rate when you change that concentration. It's easiest to see in @fig12-orders. If you double [A]:

- *Zero order* - the rate doesn't change at all ($2^0 = 1$). The reactant's concentration just doesn't matter
- *First order* - the rate doubles ($2^1 = 2$)
- *Second order* - the rate goes up 4 times ($2^2 = 4$)

#fig("figures/orders.svg", [How the rate depends on [A] for zero-, first- and second-order reactions. Going from 1 M to 2 M multiplies the rate by 1, 2 and 4], width: 75%) <fig12-orders>

*Ex.* The reaction #ce("NO2(g) + CO(g) -> NO(g) + CO2(g)") is found to be second order in #ce("NO2") and zero order in CO. Write the rate law.

*Solution*

+ The order goes in as the exponent. Anything to the zero power is 1, so CO just drops out:
  $ "rate" = k #c("NO2")^2 #c("CO")^0 = #ans[$k #c("NO2")^2$] $

Notice CO is a reactant but isn't in the rate law at all. The rate doesn't care how much CO there is! We'll see why in @sec12-mechanisms.

*Ex.* For #ce("H2(g) + 2 NO(g) -> N2O(g) + H2O(g)"), the rate law is $"rate" = k #c("NO")^2 #c("H2")$. What are the orders?

*Solution*

+ Read the exponents. NO has a 2 and #ce("H2") has an invisible 1, so
  #align(center, ans[second order in NO, first order in #ce("H2"), third order overall])

==== The Method of Initial Rates

So how do you actually find the orders? The most common way is the *method of initial rates*. You run the reaction a few times. Each time you change the starting concentration of only *one* reactant and measure the initial rate. Then you see what that change did to the rate.

The trick is to compare two trials where only one concentration changed:

$ ("rate"_2)/("rate"_1) = (([A]_2)/([A]_1))^m $

If doubling [A] doubles the rate, m = 1. If doubling it quadruples the rate, m = 2. If the rate doesn't change, m = 0.

*Ex.* Ozone in the upper atmosphere reacts with nitric oxide, #ce("NO(g) + O3(g) -> NO2(g) + O2(g)"). Use the data in @tab12-o3 to find the rate law and the rate constant.

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: center,
    [*Trial*], [*#c("NO") (mol/L)*], [*#c("O3") (mol/L)*], [*Initial rate (mol L#super[−1] s#super[−1])*],
    [1], [1.00 × 10#super[−6]], [3.00 × 10#super[−6]], [6.60 × 10#super[−5]],
    [2], [1.00 × 10#super[−6]], [6.00 × 10#super[−6]], [1.32 × 10#super[−4]],
    [3], [1.00 × 10#super[−6]], [9.00 × 10#super[−6]], [1.98 × 10#super[−4]],
    [4], [2.00 × 10#super[−6]], [9.00 × 10#super[−6]], [3.96 × 10#super[−4]],
    [5], [3.00 × 10#super[−6]], [9.00 × 10#super[−6]], [5.94 × 10#super[−4]],
  ),
  caption: [Initial rates for #ce("NO + O3 -> NO2 + O2") at 25 °C],
) <tab12-o3>

*Solution*

+ Find the order in #ce("O3"). In trials 1 and 2, [NO] stays the same and #c("O3") doubles. The rate goes from 6.60 × 10#super[−5] to 1.32 × 10#super[−4], which is also double. So the order in #ce("O3") is 1
+ Find the order in NO. In trials 3 and 4, #c("O3") stays the same and [NO] doubles. The rate goes from 1.98 × 10#super[−4] to 3.96 × 10#super[−4], which is double again. So the order in NO is 1
+ So the rate law is
  #align(center, ans[$"rate" = k #c("NO") #c("O3")$])
+ Solve for k using any trial. Trial 1 is easiest:
  $ k = "rate"/(#c("NO") #c("O3")) = (6.60 times 10^(-5) #x("mol") \/ (#x("L") dot "s"))/((1.00 times 10^(-6) #x("mol") \/ #x("L"))(3.00 times 10^(-6) "mol" \/ "L")) = #ans[$2.20 times 10^7$ L mol#super[−1] s#super[−1]] $

Sometimes the change isn't a nice doubling, and you have to do the ratio math.

*Ex.* Use the data in @tab12-nocl to find the rate law and rate constant for #ce("2 NO(g) + Cl2(g) -> 2 NOCl(g)").

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: center,
    [*Trial*], [*#c("NO") (mol/L)*], [*#c("Cl2") (mol/L)*], [*Initial rate (mol L#super[−1] s#super[−1])*],
    [1], [0.10], [0.10], [0.00300],
    [2], [0.10], [0.15], [0.00450],
    [3], [0.15], [0.10], [0.00675],
  ),
  caption: [Initial rates for #ce("2 NO + Cl2 -> 2 NOCl")],
) <tab12-nocl>

*Solution*

+ Order in #ce("Cl2"), from trials 1 and 2. #c("Cl2") goes up 1.5 times (0.15/0.10), and the rate goes up 0.00450/0.00300 = 1.5 times. $1.5^n = 1.5$, so n = 1
+ Order in NO, from trials 1 and 3. [NO] goes up 1.5 times, and the rate goes up 0.00675/0.00300 = 2.25 times. $1.5^m = 2.25$, and $1.5^2 = 2.25$, so m = 2
+ So the rate law is
  #align(center, ans[$"rate" = k #c("NO")^2 #c("Cl2")$])
+ It's third order overall (2 + 1). Solve for k with trial 1:
  $ k = "rate"/(#c("NO")^2 #c("Cl2")) = (0.00300 "mol" \/ ("L" dot "s"))/((0.10 "mol" \/ "L")^2 (0.10 "mol" \/ "L")) = #ans[3.0 L#super[2] mol#super[−2] s#super[−1]] $

If $1.5^m$ didn't come out to a nice number, you could take the log of both sides: $m = log(2.25) \/ log(1.5)$, which also gives 2.

=== Reaction Order and Rate Constant Units

Look at the units on k in the last two examples. They're different! The rate always has units of mol L#super[−1] s#super[−1], so k has to have whatever units make the rate law come out to that. The higher the overall order, the more concentration units k has to cancel. They're all in @tab12-units.

#figure(
  table(
    columns: (auto, auto, auto),
    align: center,
    [*Overall order*], [*Rate law example*], [*Units of k*],
    [0], [rate = k], [mol L#super[−1] s#super[−1] (M/s)],
    [1], [rate = k[A]], [s#super[−1]],
    [2], [rate = k[A]#super[2] or k[A][B]], [L mol#super[−1] s#super[−1] (M#super[−1] s#super[−1])],
    [3], [rate = k[A]#super[2]\[B\]], [L#super[2] mol#super[−2] s#super[−1] (M#super[−2] s#super[−1])],
  ),
  caption: [Units of the rate constant for each overall order. For overall order x, the units are L#super[x−1] mol#super[1−x] s#super[−1]],
) <tab12-units>

This is actually a useful shortcut. If a problem just gives you k, you can tell the overall order from its units. A k in s#super[−1] means a first-order reaction.

== Integrated Rate Laws

A rate law tells you how the *rate* depends on concentration. But usually what we really want to know is something like "how much is left after 2 hours?" or "how long until 90% of it is gone?" For that we need an *integrated rate law*, which connects concentration to *time*. (It comes from doing calculus on the rate law, but we only need the results.)

Every reaction order has its own integrated rate law. In all of them, $[A]_0$ is the starting concentration and $[A]_t$ is the concentration after time t.

=== First-Order Reactions

For a first-order reaction, rate = k[A], and the integrated rate law is

$ ln [A]_t = -k t + ln [A]_0 #h(2em) "or" #h(2em) ln([A]_t/[A]_0) = -k t $

The second form is usually easier to use, since $[A]_t \/ [A]_0$ is just the fraction that's left.

*Ex.* Cyclobutane breaks down into ethylene, #ce("C4H8(g) -> 2 C2H4(g)"). It's first order with k = 9.2 × 10#super[−3] s#super[−1] at 500 °C. How long does it take for 80.0% of a sample to break down?

*Solution*

+ If 80.0% breaks down, then 20.0% is left, so $[A]_t \/ [A]_0 = 0.200$. We don't even need the actual concentrations!
+ Plug into the integrated rate law and solve for t:
  $ ln(0.200) = -(9.2 times 10^(-3) "s"^(-1)) t #h(2em) => #h(2em) t = (-1.609)/(-9.2 times 10^(-3) "s"^(-1)) = #ans[$1.7 times 10^2$ s] $

The first form, $ln [A]_t = -k t + ln [A]_0$, is really useful for graphs. Look at it next to the equation of a line:

$ underbrace(ln [A]_t, y) = underbrace(-k, m) underbrace(t, x) + underbrace(ln [A]_0, b) $

So *if a reaction is first order, a graph of ln[A] vs. time is a straight line*, and its slope is −k. That's how you can prove from data that a reaction is first order. Graph ln[A] against time, and if it's straight, it's first order.

*Ex.* Show that the #ce("H2O2") decomposition from @tab12-h2o2 is first order, and find k.

*Solution*

+ Take ln of each concentration. They come out to 0.000, −0.693, −1.386, −2.079 and −2.773
+ Graph them against time. As shown in @fig12-first-order, the points make a perfectly straight line, so the reaction is #ans[first order]
+ The slope is −k. Using the points at 6 h and 18 h:
  $ "slope" = (-2.079 - (-0.693))/(18 "h" - 6 "h") = (-1.386)/(12 "h") = -0.116 "h"^(-1) #h(2em) => #h(2em) #ans[$k = 0.116$ h#super[−1]] $

#fig("figures/first-order.svg", [ln[#ce("H2O2")] vs. time is a straight line, so the decomposition is first order. The slope is −k], width: 75%) <fig12-first-order>

=== Second-Order Reactions

For a second-order reaction where rate = k[A]#super[2], the integrated rate law is

$ 1/[A]_t = k t + 1/[A]_0 $

This one is already in y = mx + b form. *If a reaction is second order, a graph of 1/[A] vs. time is a straight line*, with a slope of +k (positive this time, since 1/[A] goes *up* as [A] goes down).

*Ex.* Butadiene ($#ce("C4H6")$) dimerizes, #ce("2 C4H6(g) -> C8H12(g)"). At one temperature it's second order with k = 5.76 × 10#super[−2] L mol#super[−1] min#super[−1]. If the starting concentration is 0.200 M, what's the concentration after 10.0 min?

*Solution*

+ Plug into the second-order integrated rate law:
  $ 1/[A]_t = (5.76 times 10^(-2) "L" "mol"^(-1) #x("min")^(-1))(#xq("10.0", "min")) + 1/(0.200 "mol/L") = 0.576 + 5.00 = 5.58 "L/mol" $
+ Flip it to get the concentration:
  $ [A]_t = 1/(5.58 "L/mol") = #ans[0.179 mol/L] $

To figure out the order from data, you graph it both ways and see which one is straight.

*Ex.* The data for butadiene at a different temperature are in @tab12-butadiene. Is the reaction first or second order? What is k?

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: center,
    [*Time (s)*], [*#c("C4H6") (mol/L)*], [*ln #c("C4H6")*], [*1/#c("C4H6") (L/mol)*],
    [0], [1.00 × 10#super[−2]], [−4.605], [100],
    [1600], [5.04 × 10#super[−3]], [−5.290], [198],
    [3200], [3.37 × 10#super[−3]], [−5.693], [297],
    [4800], [2.53 × 10#super[−3]], [−5.980], [395],
    [6200], [2.08 × 10#super[−3]], [−6.175], [481],
  ),
  caption: [Dimerization of butadiene, with the two columns needed to test for first and second order],
) <tab12-butadiene>

*Solution*

+ Graph ln[#ce("C4H6")] vs. t and 1/[#ce("C4H6")] vs. t. As shown in @fig12-butadiene, the ln graph curves, so it's not first order. The 1/[A] graph is straight, so it's #ans[second order]
+ The slope of the straight one is k. Using the first and last points:
  $ k = "slope" = (481 - 100 "L/mol")/(6200 - 0 "s") = #ans[$6.14 times 10^(-2)$ L mol#super[−1] s#super[−1]] $

#fig("figures/butadiene.svg", [Testing the butadiene data. (a) ln[A] vs. t curves, so it isn't first order. (b) 1/[A] vs. t is straight, so it's second order, and the slope is k], width: 95%) <fig12-butadiene>

=== Zero-Order Reactions

For a zero-order reaction, rate = k. The rate doesn't depend on concentration at all, so the reactant gets used up at a constant speed until it's gone. The integrated rate law is

$ [A]_t = -k t + [A]_0 $

So *if a reaction is zero order, a graph of [A] vs. time is a straight line*, with a slope of −k.

Zero-order reactions mostly happen when something other than concentration is the bottleneck. A good example is ammonia breaking down on a hot tungsten wire. The reaction only happens on the metal's surface, and at normal pressures the surface is completely covered with #ce("NH3") molecules. Adding more #ce("NH3") doesn't help, since there's no open spot for it to land. As shown in @fig12-zero, the #ce("NH3") on tungsten goes down in a straight line. The exact same reaction on hot quartz is first order instead, so it curves.

#fig("figures/zero.svg", [Decomposition of #ce("NH3") on two hot surfaces. On tungsten it's zero order, so [#ce("NH3")] drops in a straight line until it's gone. On quartz it's first order and slows down as the #ce("NH3") runs out], width: 75%) <fig12-zero>

*Ex.* The decomposition of #ce("NH3") on tungsten is zero order with k = 1.3 × 10#super[−6] mol L#super[−1] s#super[−1]. How many minutes does it take for [#ce("NH3")] to drop from 0.0028 M to 0.0001 M?

*Solution*

+ Rearrange the zero-order integrated rate law for t:
  $ t = ([A]_0 - [A]_t)/k = (0.0028 #x("mol/L") - 0.0001 #x("mol/L"))/(1.3 times 10^(-6) #x("mol/L") \/ "s") = 2.1 times 10^3 "s" $
+ Convert to minutes:
  $ 2.1 times 10^3 #x("s") times (#q("1", "min"))/(#xq("60", "s")) = #ans[35 min] $

=== The Half-Life of a Reaction

- *Half-life ($t_(1\/2)$)* - the time it takes for half of a reactant to get used up, so $[A] = 1/2 [A]_0$

Half-life is a really easy way to describe how fast something goes. You've probably heard it for radioactive stuff (Chapter 21), but it works for any reaction. How it behaves depends on the order, and the difference is drawn in @fig12-halflife.

#fig("figures/halflife.svg", [Half-lives for (a) a first-order reaction, where every half-life is the same, and (b) a second-order reaction, where each half-life is twice as long as the one before it], width: 95%) <fig12-halflife>

==== First-Order Reactions

Plug $[A]_t = 1/2 [A]_0$ into the first-order integrated rate law:

$ ln((1/2 [A]_0)/[A]_0) = -k t_(1\/2) #h(1em) => #h(1em) ln(1/2) = -k t_(1\/2) #h(1em) => #h(1em) t_(1\/2) = (ln 2)/k = 0.693/k $

The starting concentration canceled out! *A first-order half-life doesn't depend on concentration.* It's the same every single time, which is the pattern in @fig12-halflife(a). The #ce("H2O2") from @tab12-h2o2 goes 1.000 → 0.500 → 0.250 → 0.125 M, losing half every 6 hours no matter where it starts.

*Ex.* The half-life for the decomposition of #ce("H2O2") at 40 °C is 2.16 × 10#super[4] s. What is k?

*Solution*

+ Solve the first-order half-life for k:
  $ k = 0.693/t_(1\/2) = 0.693/(2.16 times 10^4 "s") = #ans[$3.21 times 10^(-5)$ s#super[−1]] $
+ Check: 2.16 × 10#super[4] s is 6.00 h, and 0.116 h#super[−1] ÷ 3600 s/h = 3.21 × 10#super[−5] s#super[−1]. It matches the graph from earlier

*Ex.* Iodine-131 is used to treat thyroid problems. It decays by first-order kinetics with k = 0.138 d#super[−1]. What is its half-life?

*Solution*

+ $ t_(1\/2) = 0.693/k = 0.693/(0.138 "d"^(-1)) = #ans[5.02 d] $

==== Second-Order Reactions

Doing the same thing with the second-order integrated rate law gives

$ t_(1\/2) = 1/(k [A]_0) $

This time $[A]_0$ is in the bottom. When the concentration gets cut in half, the next half-life is *twice as long*, like in @fig12-halflife(b). That's because second-order reactions slow down a lot as they lose reactant, since the rate depends on $[A]^2$.

*Ex.* Find the half-life of the butadiene dimerization from earlier, with k = 5.76 × 10#super[−2] L mol#super[−1] min#super[−1] and $[A]_0$ = 0.200 M.

*Solution*

+ $ t_(1\/2) = 1/(k [A]_0) = 1/((5.76 times 10^(-2) #x("L") #x("mol")^(-1) "min"^(-1))(0.200 #x("mol") \/ #x("L"))) = #ans[86.8 min] $

==== Zero-Order Reactions

For zero order, the half-life is

$ t_(1\/2) = [A]_0/(2 k) $

Here the half-life gets *shorter* as the concentration drops, which makes sense. The reactant is used up at a constant speed, so it takes less time to use up half of a smaller amount.

*Ex.* What is the half-life of #ce("NH3") on tungsten (k = 1.3 × 10#super[−6] mol L#super[−1] s#super[−1]) if it starts at 0.0028 M?

*Solution*

+ $ t_(1\/2) = [A]_0/(2 k) = (0.0028 #x("mol/L"))/(2 (1.3 times 10^(-6) #x("mol/L") \/ "s")) = 1.1 times 10^3 #x("s") times (#q("1", "min"))/(#xq("60", "s")) = #ans[18 min] $

Everything from this section is put together in @tab12-summary. *This table is one of the most important things in the chapter!!!*

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    align: (left, center, center, center),
    [], [*Zero order*], [*First order*], [*Second order*],
    [Rate law], [rate = k], [rate = k[A]], [rate = k[A]#super[2]],
    [Units of k], [M s#super[−1]], [s#super[−1]], [M#super[−1] s#super[−1]],
    [Integrated rate law], [$[A]_t = -k t + [A]_0$], [$ln [A]_t = -k t + ln [A]_0$], [$1\/[A]_t = k t + 1\/[A]_0$],
    [Straight-line graph], [[A] vs. t], [ln[A] vs. t], [1/[A] vs. t],
    [Slope], [−k], [−k], [+k],
    [Half-life], [$[A]_0 \/ 2 k$], [$0.693 \/ k$], [$1 \/ (k [A]_0)$],
  ),
  caption: [Summary of zero-, first- and second-order reactions],
  placement: none,
) <tab12-summary>

== Collision Theory <sec12-collision>

Now we explain *why* all of these rate patterns happen. The explanation is called *collision theory*, and it has three main ideas:

#block(breakable: false)[
+ Atoms, molecules or ions have to *collide* to react. So anything that makes collisions happen more often (higher concentration, more surface area) speeds up the reaction
+ They have to collide in the *right orientation*, meaning the right parts of the molecules have to hit each other
+ They have to collide with *enough energy* to break the old bonds so new ones can form
]

Most collisions don't actually do anything. In a gas, every molecule gets hit billions of times a second. If every collision worked, every gas reaction would be over basically instantly. So the second and third rules must be filtering out almost all of them.

Orientation is easiest to see with the reaction #ce("CO(g) + O2(g) -> CO2(g) + O(g)"). The new bond has to form between the carbon of CO and an oxygen of #ce("O2"). In @fig12-orientation(a), the oxygen end of CO hits the #ce("O2"), so the carbon can't reach it, and the molecules just bounce off each other. In (b), the carbon end hits, and the reaction can happen.

#fig("figures/orientation.svg", [Two collisions between CO and #ce("O2"). (a) The O end of CO hits, so nothing happens. (b) The C end hits, so a C–O bond can form and the reaction goes], width: 90%) <fig12-orientation>

Even a perfectly lined-up collision needs enough energy, though. As two molecules come together, their old bonds start stretching and the new bonds start forming. For a split second there's an unstable arrangement that's halfway between the reactants and the products.

- *Transition state* (or *activated complex*) - the unstable, highest-energy arrangement of atoms partway through a reaction. It can't be isolated. It either falls apart back into the reactants or goes on to the products

=== Activation Energy and the Arrhenius Equation

- *Activation energy ($E_a$)* - the minimum energy a collision needs for the reaction to happen. It's the energy needed to get the reactants up to the transition state

The easiest way to see activation energy is a *reaction diagram* (also called an energy diagram), like @fig12-energy. It graphs the energy of the atoms as the reaction goes from reactants to products. Before the products can form, the reactants have to get over the hill, and the height of the hill from the reactants is $E_a$. The top of the hill is the transition state. The difference in height between the reactants and products is ΔH, just like in Chapter 5.

#fig("figures/energy.svg", [A reaction diagram for an exothermic reaction. $E_a$ is the hill the reactants have to get over, and ΔH is the difference between the reactants and the products], width: 75%) <fig12-energy>

*$E_a$ and ΔH are totally separate things.* ΔH says whether the reaction gives off or takes in heat. $E_a$ says how hard it is to get started. A reaction can be really exothermic and still super slow if its hill is high. Burning wood gives off tons of heat, but a log doesn't burst into flames on its own, because you need a match to get it over the hill first.

So why does temperature matter so much? At any temperature, the molecules don't all have the same energy. A few are slow, most are in the middle and a few are really fast. Only the collisions with more energy than $E_a$ can react. In @fig12-mb, that's the shaded area to the right of $E_a$.

- *In (a)*, at one temperature, a lower $E_a$ means a much bigger shaded area. More collisions have enough energy, so the reaction is faster
- *In (b)*, at a higher temperature, the whole curve spreads out to higher energies. The shaded area to the right of the same $E_a$ gets way bigger, even though the temperature didn't change that much

#fig("figures/mb.svg", [The fraction of molecules with each kinetic energy. The shaded area is the fraction with enough energy to react. (a) A lower $E_a$ lets more of them react. (b) A higher temperature gives more of them enough energy], width: 95%) <fig12-mb>

This is why the rate goes up so much with temperature. It's not mostly because the collisions happen more often. It's because a much bigger fraction of them are strong enough to get over the hill.

All of this is put together in the *Arrhenius equation*:

$ k = A e^(-E_a \/ R T) $

where

- *k* - the rate constant
- *A* - the *frequency factor*. It covers how often molecules collide and how many have the right orientation
- *$E_a$* - the activation energy, in J/mol
- *R* - the gas constant, 8.314 J/(mol·K)
- *T* - the temperature, in kelvin

The $e^(-E_a \/ R T)$ part is the fraction of collisions with enough energy. A bigger $E_a$ makes it smaller (slower), and a bigger T makes it bigger (faster).

If you take the natural log of both sides, it turns into a line:

$ underbrace(ln k, y) = underbrace(-E_a/R, m) underbrace((1/T), x) + underbrace(ln A, b) $

So *a graph of ln k vs. 1/T is a straight line with a slope of $-E_a \/ R$*. That's how activation energies are measured. You measure k at a few temperatures, graph it, and get $E_a$ from the slope.

*Ex.* The rate constant for the decomposition of hydrogen iodide, #ce("2 HI(g) -> H2(g) + I2(g)"), was measured at five temperatures (@tab12-hi). Find $E_a$.

#figure(
  table(
    columns: (auto, auto, auto, auto),
    align: center,
    [*T (K)*], [*k (L mol#super[−1] s#super[−1])*], [*1/T (K#super[−1])*], [*ln k*],
    [555], [3.52 × 10#super[−7]], [1.80 × 10#super[−3]], [−14.860],
    [575], [1.22 × 10#super[−6]], [1.74 × 10#super[−3]], [−13.617],
    [645], [8.59 × 10#super[−5]], [1.55 × 10#super[−3]], [−9.362],
    [700], [1.16 × 10#super[−3]], [1.43 × 10#super[−3]], [−6.759],
    [781], [3.95 × 10#super[−2]], [1.28 × 10#super[−3]], [−3.231],
  ),
  caption: [Rate constants for the decomposition of HI at five temperatures],
  placement: none,
) <tab12-hi>

*Solution*

+ Graph ln k against 1/T. The points make the straight line in @fig12-arrhenius, and its slope is −2.23 × 10#super[4] K
+ The slope is $-E_a \/ R$, so
  $ E_a = -"slope" times R = (2.23 times 10^4 #x("K")) times (8.314 "J")/("mol" dot #x("K")) = #ans[$1.85 times 10^5$ J/mol = 185 kJ/mol] $

#fig("figures/arrhenius.svg", [An Arrhenius plot for the decomposition of HI. The points are a straight line, and its slope is $-E_a \/ R$], width: 75%) <fig12-arrhenius>

You don't always need five points. Since the graph is a straight line, two points are enough. Writing the Arrhenius equation for two temperatures and subtracting gives the *two-point form*:

$ ln(k_2/k_1) = -E_a/R (1/T_2 - 1/T_1) $

*Ex.* For #ce("2 N2O5(g) -> 4 NO2(g) + O2(g)"), k = 1.66 L mol#super[−1] s#super[−1] at 650 K and 7.39 L mol#super[−1] s#super[−1] at 700 K. What is $E_a$?

*Solution*

+ Solve the two-point form for $E_a$. Flipping the order of the 1/T's gets rid of the minus sign:
  $ E_a = (R ln(k_2 \/ k_1))/(1\/T_1 - 1\/T_2) $
+ Plug in, with $T_1$ = 650 K and $T_2$ = 700 K:
  $ E_a = (8.314 "J/(mol·K)" times ln(7.39 \/ 1.66))/(1\/650 "K" - 1\/700 "K") = (8.314 times 1.493)/(1.099 times 10^(-4) "K"^(-1)) "J/(mol·K)" = #ans[$1.13 times 10^5$ J/mol = 113 kJ/mol] $

Now we can check that rule of thumb from @sec12-factors.

*Ex.* What activation energy would make a reaction go twice as fast at 35 °C as at 25 °C?

*Solution*

+ Twice as fast means $k_2 \/ k_1 = 2$. The temperatures are 298.15 K and 308.15 K
+ $ E_a = (8.314 "J/(mol·K)" times ln 2)/(1\/298.15 "K" - 1\/308.15 "K") = (5.763)/(1.088 times 10^(-4)) "J/mol" = #ans[$5.29 times 10^4$ J/mol = 52.9 kJ/mol] $
+ A lot of reactions have activation energies around 50 kJ/mol, which is why "10 °C doubles the rate" works so often. A reaction with a bigger $E_a$ speeds up even more than that

== Reaction Mechanisms <sec12-mechanisms>

Most balanced equations don't actually happen in one step. The equation only shows where the reaction starts and where it ends. In between, it usually goes through a few simple steps, and the list of those steps is the reaction's mechanism.

- *Reaction mechanism* - the series of individual steps a reaction goes through
- *Elementary reaction* - one single step, exactly as it happens at the molecular level
- *Molecularity* - how many particles collide in one elementary step (1, 2 or 3)
- *Intermediate* - a species that gets made in one step and used up in a later step. It isn't in the overall equation

For example, ozone breaks down into oxygen, #ce("2 O3(g) -> 3 O2(g)"), in two steps:

#rxn("O3(g) -> O2(g) + O")
#rxn("O + O3(g) -> 2 O2(g)")

Adding the steps gives the overall equation. The O atom made in step 1 gets used up in step 2, so it cancels and is an intermediate.

The big difference between an elementary step and an overall equation is this: *for an elementary step, you CAN write the rate law straight from the coefficients.* An elementary step is exactly what collides, so if two particles have to collide, the rate depends on both of their concentrations. (This only works for elementary steps, never for an overall equation!)

=== Unimolecular Elementary Reactions

A *unimolecular* step has one molecule falling apart or rearranging on its own. The first ozone step is one: #ce("O3 -> O2 + O"). Cyclobutane breaking into two ethylenes is another. A unimolecular step is always first order:

$ "A" -> "products" #h(2em) "rate" = k [A] $

The more molecules there are, the more of them break apart each second, so the rate is proportional to [A].

=== Bimolecular Elementary Reactions

A *bimolecular* step has two particles colliding. The second ozone step, #ce("O + O3 -> 2 O2"), is one. A bimolecular step is always second order. It can be two different particles or two of the same one:

$ "A" + "B" -> "products" #h(2em) "rate" = k [A][B] $
$ "A" + "A" -> "products" #h(2em) "rate" = k [A]^2 $

Bimolecular steps are by far the most common kind.

=== Termolecular Elementary Reactions

A *termolecular* step has three particles colliding at the exact same instant, like #ce("2 NO(g) + O2(g) -> 2 NO2(g)") if it happened in one step. It would be third order, rate = k[NO]#super[2]\[#ce("O2")\].

Termolecular steps are really rare. Two molecules colliding happens all the time, but three hitting the same spot at the same moment, all in the right orientation, almost never happens. Steps with four or more particles basically never happen at all.

=== Relating Reaction Mechanisms to Rate Laws

When a mechanism has more than one step, the steps usually go at really different speeds. The slowest one controls how fast the whole reaction goes.

- *Rate-determining step* (or *rate-limiting step*) - the slowest step in a mechanism. The overall reaction can't go any faster than this step

Think of a line at a drive-thru. It doesn't matter how fast they take your order or hand you the food. If the kitchen is slow, everyone waits on the kitchen, so the whole line moves at the kitchen's speed.

So the rate law of the whole reaction is just the rate law of the rate-determining step. Here's the reaction from the rate law section, which was second order in #ce("NO2") and zero order in CO:

#rxn("NO2(g) + CO(g) -> NO(g) + CO2(g)")

Its mechanism is

#align(center)[#ce("NO2 + NO2 -> NO3 + NO") #h(2em) (slow) \
#ce("NO3 + CO -> NO2 + CO2") #h(2em) (fast)]

The first step is slow and the second step is fast. Look at the energy diagram for it in @fig12-mechanism. Each step has its own hill, and the first hill is way taller, so that's the slow step. The dip between the hills is the intermediate, #ce("NO3").

#fig("figures/mechanism.svg", [Energy diagram for the two-step mechanism of #ce("NO2 + CO"). The first step has the biggest activation energy, so it's the slow, rate-determining step. The #ce("NO3") in the dip is an intermediate], width: 80%) <fig12-mechanism>

The slow step is bimolecular in #ce("NO2"), so its rate law is rate = k[#ce("NO2")]#super[2]. That's the rate law of the whole reaction, and it matches the experiment! It also explains why CO isn't in the rate law. CO only shows up in the fast step after the bottleneck, so adding more of it can't speed anything up.

#block(breakable: false)[
For a mechanism to be right, two things have to be true:

+ The elementary steps have to add up to the overall balanced equation
+ The rate law it predicts has to match the one found by experiment
]

A mechanism that passes both tests *could* be right, but that doesn't prove it is. A different mechanism might predict the same rate law.

==== When the Slow Step Isn't First

If the slow step comes *after* a fast step, its rate law might have an intermediate in it. That's a problem, since you can't measure the concentration of an intermediate. The trick is that a fast first step is usually reversible and gets to equilibrium, so its forward and reverse rates are equal. You can use that to replace the intermediate.

*Ex.* The reaction #ce("2 NO(g) + Cl2(g) -> 2 NOCl(g)") is thought to go through this mechanism:

#align(center)[#ce("NO + Cl2 <=> NOCl2") #h(2em) (fast) \
#ce("NOCl2 + NO -> 2 NOCl") #h(2em) (slow)]

What rate law does it predict?

*Solution*

+ Check that the steps add up. #ce("NOCl2") is made in step 1 and used in step 2, so it cancels and leaves #ce("2 NO + Cl2 -> 2 NOCl"). Good
+ The slow step sets the rate. It's bimolecular, so
  $ "rate" = k_2 #c("NOCl2") #c("NO") $
+ #ce("NOCl2") is an intermediate, so it can't be in the final answer. Step 1 is at equilibrium, so its forward rate equals its reverse rate:
  $ k_1 #c("NO") #c("Cl2") = k_(-1) #c("NOCl2") #h(2em) => #h(2em) #c("NOCl2") = k_1/k_(-1) #c("NO") #c("Cl2") $
+ Substitute that into the slow step and combine all the constants into one k:
  $ "rate" = k_2 k_1/k_(-1) #c("NO")^2 #c("Cl2") $
  #align(center, ans[$"rate" = k #c("NO")^2 #c("Cl2")$])
+ That's the exact rate law we found from the initial rates in @tab12-nocl, so this mechanism works

== Catalysis <sec12-catalysis>

We said a catalyst speeds up a reaction without getting used up. Now we can say *how*. A catalyst gives the reaction a different mechanism with a lower activation energy. The catalyst gets used in one step and made again in a later step, so overall there's just as much of it at the end as at the start.

You can see this in @fig12-catalyst. Without the catalyst, there's one tall hill. With the catalyst, the reaction takes a different path through two smaller hills, and the tallest one is a lot lower than the original. Lower $E_a$ means more collisions have enough energy to react, so the reaction is faster.

#fig("figures/catalyst.svg", [Reaction diagrams for the same endothermic reaction with and without a catalyst. The catalyst opens a new path with a lower activation energy, but the reactants, products and ΔH stay the same], width: 75%) <fig12-catalyst>

Some important things a catalyst does *not* do:

- It does *not* change ΔH. The reactants and products are the same, so the start and end of the diagram are at the same heights
- It does *not* get used up, so it isn't in the overall equation
- It does *not* change how much product you end up with. It speeds up the forward and reverse reactions equally, so it only helps you get to the same place faster (we'll see more about this in Chapter 13)

*Ex.* Two reaction diagrams are drawn for the same reaction. In diagram (a) the hill is 26 kJ above the reactants, and in diagram (b) it's 14 kJ above them. Which one is the catalyzed reaction?

*Solution*

+ A catalyst lowers the activation energy, so the catalyzed one has the shorter hill:
  #align(center, ans[diagram (b), with $E_a$ = 14 kJ])

=== Homogeneous Catalysts

- *Homogeneous catalyst* - a catalyst that's in the same phase as the reactants, like a gas catalyst for a gas reaction or a dissolved catalyst in a solution

A really important (and bad) example happens high up in the atmosphere. Chlorine atoms catalyze the breakdown of ozone:

#rxn("Cl + O3 -> ClO + O2")
#rxn("ClO + O -> Cl + O2")

Add them up and you get #ce("O3 + O -> 2 O2"). The Cl atom gets used in step 1 and comes right back in step 2, so it's a catalyst, and the ClO is an intermediate. Since the Cl keeps coming back, one chlorine atom can destroy thousands of ozone molecules before something finally takes it out.

=== Mario J. Molina

Mario Molina was a Mexican chemist who, working with F. Sherwood Rowland in the 1970s, figured out the chlorine problem above. Chlorofluorocarbons (CFCs) were used everywhere back then, in refrigerators, air conditioners and spray cans, and everyone thought they were safe because they don't react with much. Molina and Rowland showed that because they're so unreactive, they last long enough to drift all the way up to the stratosphere. There, UV light breaks them apart and releases chlorine atoms, which catalyze the destruction of ozone.

The ozone layer protects us from the sun's UV radiation, so this was a huge deal. Their work led to the Montreal Protocol in 1987, which phased out CFCs around the world, and Molina, Rowland and Paul Crutzen won the 1995 Nobel Prize in Chemistry for it. The "ozone hole" over Antarctica has been slowly recovering since then.

=== Glucose-6-Phosphate Dehydrogenase Deficiency

Enzymes are the catalysts in our bodies, and when one of them doesn't work right, it can cause real problems. Glucose-6-phosphate dehydrogenase (G6PD) is an enzyme in red blood cells. It catalyzes a reaction that makes a molecule called NADPH, and NADPH keeps another molecule, glutathione, ready to protect the cell from damage by oxidizing chemicals.

People with G6PD deficiency have an enzyme that doesn't work as well. Most of the time they're fine. But when their red blood cells face a lot of oxidizing stress, like from certain medicines, some infections or eating fava beans, the cells can't protect themselves and break apart. It's one of the most common enzyme deficiencies in the world.

=== Heterogeneous Catalysts

- *Heterogeneous catalyst* - a catalyst that's in a different phase from the reactants. Usually it's a solid, and the reactants are gases or liquids that react on its surface

A heterogeneous catalyst works in four steps:

+ *Adsorption* - the reactants stick to the surface of the catalyst
+ *Activation* - sticking to the surface weakens their bonds
+ *Reaction* - the activated reactants react with each other on the surface
+ *Desorption* - the products let go of the surface, which frees up that spot for more reactants

A great example is adding hydrogen to ethylene to make ethane, #ce("C2H4(g) + H2(g) -> C2H6(g)"), on a nickel surface. As shown in @fig12-nickel, the #ce("H2") sticks to the nickel and its bond breaks into two H atoms. The ethylene sticks next to them, the H atoms move over and bond to the carbons, and then the ethane floats off. Without the nickel this reaction is incredibly slow.

#fig("figures/nickel.svg", [Hydrogenation of ethylene on a nickel surface. The reactants stick to the metal, react there, and then the product lets go], width: 95%) <fig12-nickel>

This is also why the #ce("NH3") on tungsten in @fig12-zero was zero order. Once every spot on the surface is filled, adding more reactant can't make it any faster. Heterogeneous catalysts are used all over industry, like the iron catalyst in the Haber process that makes ammonia for fertilizer.

=== Automobile Catalytic Converters

A car engine doesn't burn its fuel perfectly. The exhaust has carbon monoxide (CO), unburned hydrocarbons and nitrogen oxides (#ce("NO") and #ce("NO2"), together called #ce("NO")#sub[x]), which are all toxic or make smog. A *catalytic converter* is a heterogeneous catalyst in the exhaust pipe that turns them into much safer gases.

Inside is a ceramic honeycomb coated with tiny particles of platinum, palladium and rhodium. The honeycomb shape gives it a huge surface area, and the exhaust gases react on the metal as they go through. The CO and hydrocarbons get oxidized to #ce("CO2") and #ce("H2O"), and the nitrogen oxides get reduced to #ce("N2"). For example,

#rxn("2 CO(g) + O2(g) -> 2 CO2(g)")
#rxn("2 NO(g) + 2 CO(g) -> N2(g) + 2 CO2(g)")

The catalysts can be "poisoned" by lead, which sticks to the metal and blocks the surface. That's one of the reasons leaded gasoline was banned in cars.

=== Enzyme Structure and Function

- *Enzyme* - a biological catalyst, usually a large protein
- *Substrate* - the molecule an enzyme acts on
- *Active site* - the pocket on the enzyme where the substrate binds and the reaction happens

Enzymes are amazing catalysts. They can make reactions go millions of times faster, and each one usually only works on one specific substrate. The catalase that broke down #ce("H2O2") on a cut back in the second section is an enzyme.

There are two models for how a substrate fits into an enzyme, compared in @fig12-enzyme:

- *Lock-and-key model* - the active site is already exactly the right shape for the substrate, like a key fitting a lock
- *Induced-fit model* - the active site changes shape a little as the substrate binds, wrapping around it. This is closer to what actually happens, since proteins are flexible

#fig("figures/enzyme.svg", [Two models of how a substrate binds to an enzyme's active site. (a) In lock and key, the shapes already match. (b) In induced fit, the active site changes shape to fit the substrate], width: 92%) <fig12-enzyme>

Either way, once the substrate is bound, the enzyme holds it in just the right orientation and strains its bonds, which lowers the activation energy. Enzymes are sorted into six main classes by what kind of reaction they catalyze, listed in @tab12-enzymes.

#figure(
  table(
    columns: (auto, 1fr),
    align: (left, left),
    [*Class*], [*What it catalyzes*],
    [oxidoreductases], [redox reactions (moving electrons)],
    [transferases], [moving a group of atoms from one molecule to another],
    [hydrolases], [breaking bonds by adding water (hydrolysis)],
    [lyases], [breaking bonds without water or oxidation, often making a double bond],
    [isomerases], [rearranging a molecule into an isomer],
    [ligases], [joining two molecules together, using energy],
  ),
  caption: [The six main classes of enzymes and the kinds of reactions they catalyze],
) <tab12-enzymes>

#place.flush()

#heading(level: 2, numbering: none)[Chapter 12 Summary] <summary12>

The equations from this chapter:

- *Rate of reaction* - $"rate" = -1/a (Delta [A])/(Delta t) = 1/c (Delta [C])/(Delta t)$ for #ce("a A -> c C"). Divide by the coefficients so every species gives the same rate
- *Rate law* - $"rate" = k [A]^m [B]^n$, where the orders m and n come from experiments, not coefficients
- *Method of initial rates* - $"rate"_2 \/ "rate"_1 = ([A]_2 \/ [A]_1)^m$ when only [A] changes
- *Integrated rate laws* - zero: $[A]_t = -k t + [A]_0$, first: $ln [A]_t = -k t + ln [A]_0$, second: $1\/[A]_t = k t + 1\/[A]_0$
- *Half-lives* - zero: $[A]_0 \/ 2 k$, first: $0.693 \/ k$, second: $1 \/ (k [A]_0)$
- *Arrhenius equation* - $k = A e^(-E_a \/ R T)$, or $ln k = -E_a \/ R (1\/T) + ln A$
- *Two-point Arrhenius* - $ln(k_2 \/ k_1) = -E_a \/ R (1\/T_2 - 1\/T_1)$, with R = 8.314 J/(mol·K) and T in kelvin

The things to *MEMORIZE!!!*

- *Orders aren't coefficients* - except in an elementary step, where they are
- *Which graph is straight* - [A] vs. t means zero order, ln[A] vs. t means first order, 1/[A] vs. t means second order
- *First-order half-life is constant* - it doesn't depend on how much you start with
- *Three things for a reaction* - collide, in the right orientation, with at least $E_a$
- *Slowest step wins* - the rate-determining step sets the rate law of the whole reaction
- *Catalysts lower $E_a$* - by changing the mechanism. They don't change ΔH and don't get used up
