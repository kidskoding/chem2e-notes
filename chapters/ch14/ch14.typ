#import "/template.typ": *

#show: chapter.with(14)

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

= Acid-Base Equilibria

In Chapter 4 we met acids and bases as one type of reaction: an #ce("H^+") jumps from one thing to another, and a strong acid plus a strong base makes salt and water. This chapter goes a lot deeper. Most acids and bases are actually *weak*, which means they only partly react with water and sit at an equilibrium. So everything from Chapter 13 (K expressions, ICE tables) comes back here, just with #ce("H^+") as the star.

By the end of this chapter you should be able to find the pH of pretty much anything: a strong acid, a weak base, a salt, a buffer, or a flask halfway through a titration. It looks like a lot of different problems, but they all come down to the same question. *What's actually in the solution, and is it strong or weak?*

== Brønsted-Lowry Acids and Bases

There are 3 definitions of acids and bases. Each one is wider than the one before it, as shown in @fig14-definitions.

- *Arrhenius* - an acid makes #ce("H^+") in water and a base makes #ce("OH^-") in water. This only works for things dissolved in water
- *Brønsted-Lowry* - an acid is an #ce("H^+") (proton) donor and a base is an #ce("H^+") acceptor. This is the one we use for this whole chapter
- *Lewis* - an acid accepts an electron pair and a base donates an electron pair. This is the widest one, and it gets its own section in Chapter 15

#fig("figures/definitions.svg", [The three definitions of acids and bases. Every Arrhenius acid is also a Brønsted-Lowry acid, and every Brønsted-Lowry acid is also a Lewis acid, but not the other way around], width: 88%) <fig14-definitions>

Ammonia (#ce("NH3")) is the classic example of why we need Brønsted-Lowry. It doesn't have an OH in it, but it still makes a solution basic because it grabs an #ce("H^+") off of water. So a base doesn't need to contain OH. It just needs to accept #ce("H^+"), and the #ce("OH^-") is what's left of the water it took it from.

#ce("H^+") and #ce("H3O^+") are interchangeable. A bare proton never really floats around by itself in water. It's always stuck to a water molecule as hydronium (#ce("H3O^+")), but writing #ce("H^+") is shorter, so you'll see both.

Acids always have an H to give away, since giving away an #ce("H^+") is the whole definition. Bases need a spot to hold one (usually a lone pair on an O or N).

=== Conjugate Acid-Base Pairs

Every Brønsted-Lowry reaction has an acid giving an #ce("H^+") to a base. Once the acid gives it away, what's left can take it back, so it's a base now. That leftover is the *conjugate base*. When the base picks up the #ce("H^+"), it becomes the *conjugate acid*.

- *Conjugate base (CB)* - what's left after an acid loses one #ce("H^+")
- *Conjugate acid (CA)* - what a base turns into after it gains one #ce("H^+")
- *Conjugate acid-base pair* - two species that differ by exactly one #ce("H^+")

To understand this better, let's use a concrete example: hydrogen fluoride in water.

#rxn("HF(aq) + H2O(l) <=> H3O^+(aq) + F^-(aq)")

HF is the acid and #ce("F^-") is its conjugate base. #ce("H2O") is the base and #ce("H3O^+") is its conjugate acid. You always get two pairs, one acid and one base on each side of the arrow. (Chapter 4 has a figure of this exact pair.)

Be careful with salts here. The conjugate base of HCl is #ce("Cl^-"), not NaCl. In a salt like NaCl, the #ce("Na^+") is just a spectator ion that came along for the ride.

=== Amphiprotic Species

Some things can act as an acid *or* a base, depending on what they're mixed with.

- *Amphiprotic* - can either donate or accept an #ce("H^+")
- *Amphoteric* - can act as either an acid or a base (amphiprotic is the Brønsted-Lowry version of this)

The biggest example is water. In @fig14-water-both, water is the base when it reacts with HCl, because it takes the #ce("H^+") and becomes #ce("H3O^+"). With ammonia it flips and becomes the acid, because it gives an #ce("H^+") to #ce("NH3") and turns into #ce("OH^-").

#fig("figures/water-both-ways.svg", [Water is amphiprotic. It's a base with HCl (it gains an #ce("H^+")) and an acid with #ce("NH3") (it loses an #ce("H^+")). The brackets connect each conjugate pair that water is part of], width: 88%) <fig14-water-both>

Other amphiprotic species are the ions in the middle of a polyprotic acid, like #ce("HCO3^-"), #ce("HSO3^-") and #ce("H2PO4^-"). They still have an H to give away, and they also have a negative charge to grab one.

*Ex.* Write the equations for #ce("HSO3^-") acting as an acid and as a base in water.

*Solution*

+ As an acid, it gives its #ce("H^+") to water:
  #rxn("HSO3^-(aq) + H2O(l) <=> SO3^2-(aq) + H3O^+(aq)")
+ As a base, it takes an #ce("H^+") from water:
  #rxn("HSO3^-(aq) + H2O(l) <=> H2SO3(aq) + OH^-(aq)")

=== The Autoionization of Water

Since water can be an acid and a base, it can also react with *itself*. One water molecule hands an #ce("H^+") to another one:

#rxn("H2O(l) + H2O(l) <=> H3O^+(aq) + OH^-(aq)")

This is called *autoionization*. As shown in @fig14-autoion, you end up with one hydronium and one hydroxide every time. It happens to a really tiny fraction of the water, but it happens in every glass of water, all the time.

#fig("figures/autoionization.svg", [The autoionization of water. One water molecule acts as the acid and the other acts as the base, so they make one #ce("H3O^+") and one #ce("OH^-") together], width: 86%) <fig14-autoion>

The equilibrium constant for this is called the *ion-product constant for water*, $K_w$. Water is a pure liquid, so it doesn't show up in the expression:

$ K_w = #ce("[H3O^+]") #ce("[OH^-]") = 1.0 times 10^(-14) "at 25 °C" $

In pure water, every #ce("H3O^+") comes with one #ce("OH^-"), so the two concentrations are equal. Calling them both $x$ gives $x^2 = 1.0 times 10^(-14)$, so $x = 1.0 times 10^(-7)$ M. That's the concentration of both in pure water at 25 °C.

$K_w$ is the key to this whole chapter. It's *always* true for any water solution, not just pure water. If you add acid and #ce("[H3O^+]") goes up, then #ce("[OH^-]") has to go down so that the product stays at $1.0 times 10^(-14)$.

- *Acidic solution* - #ce("[H3O^+]") > #ce("[OH^-]")
- *Neutral solution* - #ce("[H3O^+]") = #ce("[OH^-]")
- *Basic solution* - #ce("[H3O^+]") < #ce("[OH^-]")

*Ex.* The #ce("[H3O^+]") in a solution is $2.0 times 10^(-6)$ M at 25 °C. What's the #ce("[OH^-]")? Is it acidic or basic?

*Solution*

+ Rearrange $K_w$:
  $ #ce("[OH^-]") = K_w / #ce("[H3O^+]") = (1.0 times 10^(-14)) / (2.0 times 10^(-6)) = #ans[$5.0 times 10^(-9)$ M] $
+ #ce("[H3O^+]") is bigger than #ce("[OH^-]"), so the solution is #ans[acidic]

$K_w$ changes with temperature (it's an equilibrium constant, after all). At 80 °C it's $2.4 times 10^(-13)$, so neutral water there has #ce("[H3O^+]") = $4.9 times 10^(-7)$ M. Unless a problem says otherwise, assume 25 °C.

== pH and pOH

Concentrations like $5.0 times 10^(-9)$ M are annoying to compare, so we use a log scale instead. pH stands for "power of hydrogen" and pOH stands for "power of hydroxide".

The p of anything just means "take the negative log of it". So pH is the negative log of #ce("[H3O^+]"), pOH is the negative log of #ce("[OH^-]"), and later on $"p"K_a$ is the negative log of $K_a$.

$ "pH" = -log #ce("[H3O^+]") #h(3em) "pOH" = -log #ce("[OH^-]") $

To go back the other way, raise 10 to the negative pH:

$ #ce("[H3O^+]") = 10^(-"pH") #h(3em) #ce("[OH^-]") = 10^(-"pOH") $

The minus sign is why the scale feels "backwards". *More* #ce("H3O^+") means a *lower* pH. And since it's a log, each pH unit is a factor of 10, so pH 3 has ten times more #ce("H3O^+") than pH 4 and a hundred times more than pH 5.

If you take the negative log of both sides of $K_w$, you get the most useful shortcut in this chapter:

$ "p"K_w = "pH" + "pOH" = 14.00 "at 25 °C" $

All four of these quantities are connected, and @fig14-ph-map shows how to get from any one of them to any other. Whatever a problem gives you, you can always get to pH in one or two steps.

#fig("figures/ph-map.svg", [How #ce("[H3O^+]"), #ce("[OH^-]"), pH and pOH are connected at 25 °C. The horizontal arrows are logs and powers of 10, and the vertical ones use $K_w$], width: 80%) <fig14-ph-map>

@tab14-conditions sums up what acidic, neutral and basic mean in terms of each of these numbers.

#figure(
  table(
    columns: 4,
    align: center,
    [*Solution*], [*Concentrations*], [*pH*], [*pOH*],
    [acidic], [#ce("[H3O^+]") > #ce("[OH^-]")], [pH < 7], [pOH > 7],
    [neutral], [#ce("[H3O^+]") = #ce("[OH^-]")], [pH = 7], [pOH = 7],
    [basic], [#ce("[H3O^+]") < #ce("[OH^-]")], [pH > 7], [pOH < 7],
  ),
  caption: [Acidic, neutral and basic solutions at 25 °C. Neutral is pH 7, not 0],
) <tab14-conditions>

=== The pH Scale

The pH scale usually goes from 0 to 14, as shown in @fig14-ph-scale. A pH of 7 is neutral, anything lower is acidic and anything higher is basic. The scale isn't actually capped though. A really concentrated strong acid can have a negative pH (2 M HCl has a pH of −0.30), and a really concentrated strong base can go past 14.

#fig("figures/ph-scale.svg", [The pH scale with the pOH and #ce("[H3O^+]") that go with each pH, and the approximate pH of some everyday solutions], width: 98%) <fig14-ph-scale>

=== Strong Acids and Strong Bases

A strong acid ionizes completely, so its #ce("[H3O^+]") is just the concentration of the acid. That makes the pH really easy:

$ #ce("[H3O^+]") = "molarity of the strong acid" $

It works the same way for strong bases. Every strong base unit gives its #ce("OH^-") away completely, so #ce("[OH^-]") is the molarity times however many #ce("OH^-") the formula has. For NaOH that's 1, and for #ce("Ba(OH)2") that's 2. This only works for *strong* acids and bases! For weak ones we need $K_a$ or $K_b$ (@sec14-ka).

*Ex.* What's the pH of a solution with #ce("[H3O^+]") = $1.2 times 10^(-3)$ M?

*Solution*

$ "pH" = -log(1.2 times 10^(-3)) = #ans[2.92] $

With logs, only the digits after the decimal point count as sig figs. $1.2 times 10^(-3)$ has 2 sig figs, so the pH gets 2 decimal places.

*Ex.* What are the pOH and pH of 0.0125 M KOH?

*Solution*

+ KOH is a strong base with one #ce("OH^-"), so #ce("[OH^-]") = 0.0125 M
+ $ "pOH" = -log(0.0125) = 1.903 $
+ $ "pH" = 14.00 - 1.903 = #ans[12.10] $

*Ex.* The pH of a solution is 4.62. What's the #ce("[OH^-]")?

*Solution*

+ Find the pOH first: pOH = 14.00 − 4.62 = 9.38
+ $ #ce("[OH^-]") = 10^(-9.38) = #ans[$4.2 times 10^(-10)$ M] $

You could also do $10^(-4.62)$ to get #ce("[H3O^+]") first and then divide $K_w$ by it. Both roads give the same answer, as you can see in @fig14-ph-map.

== Relative Strengths of Acids and Bases

The strength of an acid is how easily it gives away its #ce("H^+"). A strong acid gives away all of it, and a weak acid only gives away a little bit and keeps the rest.

There are 7 strong acids. *MEMORIZE THEM!!!* There are also 8 strong bases. Memorize Them too!!! They're all in @tab14-strong. If an acid or base isn't on this list, assume it's weak.

#figure(
  table(
    columns: (1fr, 1fr),
    align: (left, left),
    [*Strong acids (7)*], [*Strong bases (8)*],
    [HCl (hydrochloric acid)], [LiOH (lithium hydroxide)],
    [HBr (hydrobromic acid)], [NaOH (sodium hydroxide)],
    [HI (hydroiodic acid)], [KOH (potassium hydroxide)],
    [#ce("H2SO4") (sulfuric acid, first #ce("H^+") only)], [RbOH (rubidium hydroxide)],
    [#ce("HNO3") (nitric acid)], [CsOH (cesium hydroxide)],
    [#ce("HClO4") (perchloric acid)], [#ce("Ca(OH)2") (calcium hydroxide)],
    [#ce("HClO3") (chloric acid)], [#ce("Sr(OH)2") (strontium hydroxide)],
    [], [#ce("Ba(OH)2") (barium hydroxide)],
  ),
  caption: [The strong acids and strong bases. Chemistry 2e lists six strong acids, and most AP lists also count chloric acid. The strong bases are the Group 1 hydroxides plus the heavier Group 2 ones],
) <tab14-strong>

=== Acid and Base Ionization Constants <sec14-ka>

A weak acid (written HA as a generic weak acid) only partly ionizes, so it sits at an equilibrium:

#rxn("HA(aq) + H2O(l) <=> H3O^+(aq) + A^-(aq)")

The equilibrium constant for this is the *acid ionization constant*, $K_a$:

$ K_a = (#ce("[H3O^+]") #ce("[A^-]")) / #ce("[HA]") $

- HA - the generic weak acid
- #ce("A^-") - its conjugate base
- #ce("H3O^+") (or #ce("H^+")) - the hydronium it makes

Water is the solvent, so it isn't in the expression. A *bigger* $K_a$ means more products, so the acid is *stronger*. Strong acids don't get a $K_a$ at all, because they ionize completely and there's no equilibrium to describe.

Weak bases work the same way. A generic weak base B grabs an #ce("H^+") from water:

#rxn("B(aq) + H2O(l) <=> HB^+(aq) + OH^-(aq)")

$ K_b = (#ce("[HB^+]") #ce("[OH^-]")) / #ce("[B]") $

- B - the generic weak base
- #ce("HB^+") - its conjugate acid
- #ce("OH^-") - the hydroxide it makes

=== Finding the pH of a Weak Acid

Since a weak acid doesn't ionize all the way, we need an ICE table (Initial, Change, Equilibrium) to find out how much #ce("H3O^+") it actually makes. This is the same ICE table from Chapter 13. The steps are:

+ Write the ionization equation and the $K_a$ expression
+ Make an ICE table. Start with the acid's concentration and 0 for the products, then −x for the acid and +x for each product
+ Plug the equilibrium row into $K_a$ and solve for x
+ x is #ce("[H3O^+]"), so take its negative log to get the pH

*Ex.* A 0.065 M solution of a weak acid HA has $K_a = 1.3 times 10^(-6)$. What's the pH?

*Solution*

+ #rxn("HA(aq) + H2O(l) <=> H3O^+(aq) + A^-(aq)")
+ #ice(([#ce("HA")], [#ce("H3O^+")], [#ce("A^-")]), ([0.065 M], [0], [0]), ([−x], [+x], [+x]), ([0.065 − x], [x], [x]))
+ $ 1.3 times 10^(-6) = (x)(x) / (0.065 - x) approx x^2 / 0.065 $
  $ x^2 = 8.45 times 10^(-8) #h(2em) x = 2.9 times 10^(-4) "M" = #ce("[H3O^+]") $
+ $ "pH" = -log(2.9 times 10^(-4)) = #ans[3.54] $

In step 3 we dropped the x in $0.065 - x$. This is the *small x approximation*. $K_a$ is so small that x ends up tiny compared to 0.065 (here it's $2.9 times 10^(-4)$, which is 0.45% of 0.065), so subtracting it barely changes anything. It saves you from doing the quadratic formula. Very Useful!

The rule of thumb is that it's OK as long as x comes out to less than 5% of the starting concentration. Always check it after. If it's more than 5%, go back and solve the quadratic.

=== Finding the pH of a Weak Base

A weak base is the exact same process with $K_b$, except x is #ce("[OH^-]") instead of #ce("[H3O^+]"). So the steps are:

+ Find $K_b$ (sometimes you're given the $K_a$ of the conjugate acid instead, see @sec14-kakb)
+ ICE table to find x = #ce("[OH^-]")
+ Get the pOH, then pH = 14 − pOH

*Ex.* What's the pH of 0.25 M ammonia? The $K_a$ of its conjugate acid #ce("NH4^+") is $5.6 times 10^(-10)$.

*Solution*

+ $ K_b = K_w / K_a = (1.0 times 10^(-14)) / (5.6 times 10^(-10)) = 1.8 times 10^(-5) $
+ #rxn("NH3(aq) + H2O(l) <=> NH4^+(aq) + OH^-(aq)")
  #ice(([#ce("NH3")], [#ce("NH4^+")], [#ce("OH^-")]), ([0.25 M], [0], [0]), ([−x], [+x], [+x]), ([0.25 − x], [x], [x]))
  $ 1.8 times 10^(-5) = x^2 / (0.25 - x) approx x^2 / 0.25 #h(2em) x = 2.1 times 10^(-3) "M" = #ce("[OH^-]") $
  (x is 0.85% of 0.25, so the small x approximation is fine)
+ $ "pOH" = -log(2.1 times 10^(-3)) = 2.68 #h(2em) "pH" = 14.00 - 2.68 = #ans[11.32] $

=== Finding $K_a$ from the pH

You can also go backwards. If you measure the pH of a weak acid solution, you know #ce("[H3O^+]") at equilibrium, which is x. Then you can fill in the whole ICE table and solve for $K_a$.

*Ex.* A 0.0516 M solution of nitrous acid (#ce("HNO2")) has a pH of 2.34. What's its $K_a$?

*Solution*

+ $ #ce("[H3O^+]") = 10^(-2.34) = 4.6 times 10^(-3) "M" = x $
+ #ice(([#ce("HNO2")], [#ce("H3O^+")], [#ce("NO2^-")]), ([0.0516 M], [0], [0]), ([−0.0046], [+0.0046], [+0.0046]), ([0.0470], [0.0046], [0.0046]))
+ $ K_a = ((0.0046)(0.0046)) / 0.0470 = #ans[$4.4 times 10^(-4)$] $

Here x is about 9% of 0.0516, which is more than 5%, so we didn't drop it. Since we already know x, there's no quadratic to solve anyway. We just subtract.

=== Percent Ionization

- *Percent ionization* (aka percent dissociation) - how much of the weak acid actually ionized, as a percent

$ "percent ionization" = #ce("[H3O^+]")_"eq" / #ce("[HA]")_0 times 100% $

For the 0.065 M HA example, it's $(2.9 times 10^(-4)) / 0.065 times 100% = 0.45%$. So less than half a percent of that acid ever gives up its #ce("H^+")! That's what "weak" means.

Percent ionization goes *up* when the acid is *more dilute*. This is Le Châtelier's principle: adding water pushes the equilibrium toward the side with more dissolved particles (the ions). You can see this in @fig14-percent. Acetic acid is 0.42% ionized at 1.0 M, but 4.2% ionized at 0.010 M. The pH still goes up when you dilute (there's less acid overall), but a bigger fraction of it ionizes.

#fig("figures/percent-ionization.svg", [Percent ionization of acetic acid ($K_a = 1.8 times 10^(-5)$) at different starting concentrations. The more dilute the acid, the bigger the fraction that ionizes], width: 80%) <fig14-percent>

=== The Relationship Between $K_a$ and $K_b$ <sec14-kakb>

If you multiply the $K_a$ of an acid by the $K_b$ of its conjugate base, the HA and #ce("A^-") cancel out and you're left with $K_w$:

$ K_a times K_b = K_w = 1.0 times 10^(-14) $

So if you know one, you can always find the other. Make sure you divide the right way around: $K_b = K_w / K_a$, not $K_a / K_w$.

This also tells us how strong a conjugate is. The stronger the acid, the weaker its conjugate base, and the other way around:

- *Strong acid* - its conjugate base is so weak that it doesn't act as a base at all (#ce("Cl^-") doesn't grab #ce("H^+") back)
- *Weak acid* - its conjugate base is a weak base, but it's still basic enough to matter (#ce("F^-") and #ce("CH3COO^-") make water slightly basic)
- *Weak base* - its conjugate acid is a weak acid (#ce("NH4^+") makes water slightly acidic)

*Ex.* The $K_b$ of the nitrite ion (#ce("NO2^-")) is $2.17 times 10^(-11)$. What's the $K_a$ of its conjugate acid, #ce("HNO2")?

*Solution*

$ K_a = K_w / K_b = (1.0 times 10^(-14)) / (2.17 times 10^(-11)) = #ans[$4.61 times 10^(-4)$] $

=== pH and pKa

$K_a$ values have big negative exponents, so just like with pH, we take the negative log:

$ "p"K_a = -log K_a #h(3em) "p"K_b = -log K_b $

Taking the negative log flips things around, so *Smaller \# = Stronger Acid*.

- *Small $K_a$* - weak acid, *large* $"p"K_a$
- *Large $K_a$* - stronger acid, *small* $"p"K_a$

$"p"K_a$ values go from about −10 for the strongest acids up to around 50 for things that basically never give up an H. Taking the negative log of $K_a times K_b = K_w$ also gives a second version of the shortcut:

$ "p"K_a + "p"K_b = "p"K_w = 14.00 "at 25 °C" $

All of these are lined up in @fig14-ladder. As you go up the acid column the acids get stronger, and as you go down the base column the conjugate bases get stronger. The strongest acids are paired with the weakest bases.

#fig("figures/strength-ladder.svg", [Some acids and their conjugate bases, ordered by strength at 25 °C. For each pair, $"p"K_a + "p"K_b = 14.00$. The strongest acids have the weakest conjugate bases], width: 86%) <fig14-ladder>

pH and $"p"K_a$ look really similar, but they mean different things. pH describes a *solution*, and $"p"K_a$ describes an *acid*. @tab14-pka-ph compares them side by side.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    [], [*pH*], [*p#h(0pt)K#sub[a]*],
    [*Definition*], [$-log #ce("[H3O^+]")$], [$-log K_a$],
    [*What it describes*], [how acidic a solution is right now], [how much an acid wants to give away its #ce("H^+")],
    [*What its value tells us*], [below 7 is acidic, 7 is neutral, above 7 is basic], [smaller p#h(0pt)K#sub[a] = stronger acid],
    [*What it depends on*], [what's in the solution and how much of it], [only which acid it is (and the temperature)],
  ),
  caption: [pH vs. p#h(0pt)K#sub[a]. pH changes every time you add something to a solution, but an acid's p#h(0pt)K#sub[a] is a fixed property of that acid],
) <tab14-pka-ph>

The two do connect in one important way. The $"p"K_a$ is the pH where the acid is exactly half ionized, so #ce("[HA]") = #ce("[A^-]"). That leads to a really useful rule:

- *pH < pKa* - there's more HA than #ce("A^-") (the acid form wins)
- *pH = pKa* - #ce("[HA]") = #ce("[A^-]")
- *pH > pKa* - there's more #ce("A^-") than HA (the base form wins)

This idea shows up again in buffers and titrations, so remember it!

=== Why Some Acids Are Stronger Than Others

Acid strength comes down to one question: once the acid gives away its #ce("H^+"), how happy is the conjugate base that's left? The more stable the conjugate base is, the more willing the acid is to let go of the #ce("H^+"), so the stronger the acid.

- *Strong acids* - the conjugate base is really stable. In HCl, the Cl is very electronegative and big, so #ce("Cl^-") holds the negative charge comfortably and never wants the #ce("H^+") back
- *Strong bases* - the strong bases are ionic hydroxides, so they just release #ce("OH^-"), which is a very strong base. Its conjugate acid (#ce("H2O")) is an extremely weak acid
- *Weak acids* - the conjugate base is only somewhat stable, so it pulls the #ce("H^+") back a lot of the time

There are three things that make a conjugate base more stable (and the acid stronger):

+ *Electronegative atoms* - an electronegative atom holding the negative charge pulls it in tight and keeps it stable
+ *Induction* - electronegative atoms nearby (not even bonded to the H) pull electron density away from the O-H bond and help spread out the negative charge. This is why #ce("HClO4") is way stronger than HClO. Each extra O pulls harder
+ *Resonance* - if the negative charge can spread over more than one atom, the ion is more stable

The best example of resonance is a *carboxylic acid*, R-COOH. R stands for the rest of the molecule (a carbon chain, or just an H in formic acid). The acidic H is the one on the O. When it leaves, the negative charge on the carboxylate ion gets shared between both O atoms, as shown in @fig14-carboxylic. That sharing is what makes carboxylic acids acidic at all, unlike alcohols (R-OH), where the charge is stuck on one O. They're still weak acids though, because the carboxylate isn't nearly as stable as #ce("Cl^-").

#fig("figures/carboxylic.svg", [A carboxylic acid giving away its #ce("H^+"). In the carboxylate ion the negative charge is spread over both oxygens (the two resonance structures), which stabilizes the ion. R is the rest of the molecule], width: 92%) <fig14-carboxylic>

Weak bases are mostly *nitrogenous bases*, like ammonia and amines. The lone pair on the N grabs an #ce("H^+"), the same way the carboxylate ion grabs one back.

== Hydrolysis of Salt Solutions

When you dissolve a salt in water, the ions can react with water too. That's called *hydrolysis*, and it means a salt solution doesn't have to be neutral. It all depends on where the ions came from (which acid and which base made the salt).

- *Anion from a strong acid* (#ce("Cl^-"), #ce("Br^-"), #ce("NO3^-")) - too weak to grab an #ce("H^+"), so it does nothing
- *Anion from a weak acid* (#ce("F^-"), #ce("CH3COO^-"), #ce("CN^-")) - it's a weak base, so it grabs #ce("H^+") from water and makes #ce("OH^-"). The solution turns *basic*
- *Cation from a strong base* (#ce("Na^+"), #ce("K^+"), #ce("Ca^2+")) - does nothing
- *Cation from a weak base* (#ce("NH4^+")) - it's a weak acid, so it gives #ce("H^+") to water. The solution turns *acidic*

Put those together and you get the four cases in @fig14-salt-grid.

#fig("figures/salt-grid.svg", [Whether a salt solution is acidic, basic or neutral depends on where its cation and anion came from. If both ions react with water, the one with the bigger K wins], width: 90%) <fig14-salt-grid>

For example, ammonium chloride makes an acidic solution because the #ce("NH4^+") gives away an #ce("H^+") (the #ce("Cl^-") doesn't do anything):

#rxn("NH4^+(aq) + H2O(l) <=> H3O^+(aq) + NH3(aq)")

and sodium acetate makes a basic solution because the acetate grabs an #ce("H^+") (the #ce("Na^+") doesn't do anything):

#rxn("CH3COO^-(aq) + H2O(l) <=> CH3COOH(aq) + OH^-(aq)")

Calculating the pH is the exact same weak acid or weak base ICE table from before. The only trick is that you're usually given the $K$ of the *partner* (like the $K_a$ of acetic acid), so you have to flip it with $K_a times K_b = K_w$ first.

*Ex.* What's the pH of 0.10 M sodium acetate? $K_a$ for acetic acid is $1.8 times 10^(-5)$.

*Solution*

+ #ce("Na^+") is a spectator, and the acetate is a weak base, so find its $K_b$:
  $ K_b = K_w / K_a = (1.0 times 10^(-14)) / (1.8 times 10^(-5)) = 5.6 times 10^(-10) $
+ #ice(([#ce("CH3COO^-")], [#ce("CH3COOH")], [#ce("OH^-")]), ([0.10 M], [0], [0]), ([−x], [+x], [+x]), ([0.10 − x], [x], [x]))
  $ 5.6 times 10^(-10) = x^2 / 0.10 #h(2em) x = 7.5 times 10^(-6) "M" = #ce("[OH^-]") $
+ $ "pOH" = 5.13 #h(2em) "pH" = 14.00 - 5.13 = #ans[8.87] $

So the solution is basic, just like @fig14-salt-grid predicts.

*Ex.* What's the pH of 0.233 M aniline hydrochloride (#ce("C6H5NH3Cl"))? The $K_a$ of #ce("C6H5NH3^+") is $2.3 times 10^(-5)$.

*Solution*

+ #ce("Cl^-") is a spectator, and #ce("C6H5NH3^+") is the conjugate acid of a weak base, so it's a weak acid:
  #rxn("C6H5NH3^+(aq) + H2O(l) <=> H3O^+(aq) + C6H5NH2(aq)")
+ $ 2.3 times 10^(-5) = x^2 / 0.233 #h(2em) x = 2.3 times 10^(-3) "M" = #ce("[H3O^+]") $
+ $ "pH" = -log(2.3 times 10^(-3)) = #ans[2.64] $

=== When Both Ions React

In a salt like #ce("NH4F"), both ions react with water. #ce("NH4^+") makes it acidic and #ce("F^-") makes it basic, so you compare the two K values and the bigger one wins:

$ K_a (#ce("NH4^+")) = 5.6 times 10^(-10) #h(3em) K_b (#ce("F^-")) = (1.0 times 10^(-14)) / (6.8 times 10^(-4)) = 1.5 times 10^(-11) $

$K_a$ is bigger, so #ce("NH4F") is #ans[acidic].

The same trick works for amphiprotic ions like #ce("HCO3^-"), which can act as either. In #ce("NaHCO3"), compare its $K_a$ ($4.7 times 10^(-11)$) with its $K_b$ ($K_w$ divided by the $K_a$ of #ce("H2CO3"), which is $2.3 times 10^(-8)$). $K_b$ wins, so baking soda is basic.

=== Metal Ions

Small metal ions with a big charge, like #ce("Al^3+"), #ce("Fe^3+") and #ce("Cr^3+"), also make water acidic. In water they're surrounded by water molecules, like #ce("Al(H2O)6^3+"). The positive charge pulls so hard on those waters' electrons that one of them lets go of an #ce("H^+"):

#rxn("Al(H2O)6^3+(aq) + H2O(l) <=> H3O^+(aq) + Al(H2O)5(OH)^2+(aq)")

$K_a$ for this is $1.4 times 10^(-5)$, which is about as acidic as acetic acid! So 0.10 M #ce("AlCl3") has #ce("[H3O^+]") = $sqrt(1.4 times 10^(-5) times 0.10) = 1.2 times 10^(-3)$ M and a pH of 2.93.

== Polyprotic Acids

- *Polyprotic acid* - an acid that can donate more than one #ce("H^+") (#ce("H2SO4"), #ce("H2SO3"), #ce("H2CO3"), #ce("H3PO4"))
- *Polyprotic base* - a base that can accept more than one #ce("H^+") (#ce("CO3^2-"), #ce("PO4^3-"))

You'll sometimes see #ce("Ba(OH)2") called a polyprotic base too, since it releases two #ce("OH^-") and so it can neutralize two #ce("H^+").

A polyprotic acid gives its H's away *one at a time*, and every step has its own $K_a$. Phosphoric acid has three, as shown in @fig14-polyprotic.

#fig("figures/polyprotic.svg", [Phosphoric acid losing its three #ce("H^+") one step at a time. Each step has its own $K_a$, and each one is a lot smaller than the step before], width: 92%) <fig14-polyprotic>

Notice how each $K_a$ is way smaller than the one before it ($K_(a 1) > K_(a 2) > K_(a 3)$). It's always harder to pull a positive #ce("H^+") off of something that's already negative, and it gets harder with every extra negative charge. @tab14-polyprotic has the values for the common ones.

#figure(
  table(
    columns: 4,
    align: center,
    [*Acid*], [*K#sub[a1]*], [*K#sub[a2]*], [*K#sub[a3]*],
    [sulfuric, #ce("H2SO4")], [strong], [$1.2 times 10^(-2)$], [],
    [carbonic, #ce("H2CO3")], [$4.3 times 10^(-7)$], [$4.7 times 10^(-11)$], [],
    [hydrogen sulfide, #ce("H2S")], [$8.9 times 10^(-8)$], [$1.0 times 10^(-19)$], [],
    [phosphoric, #ce("H3PO4")], [$7.5 times 10^(-3)$], [$6.2 times 10^(-8)$], [$4.2 times 10^(-13)$],
  ),
  caption: [Ionization constants of some polyprotic acids at 25 °C (from Chemistry 2e)],
) <tab14-polyprotic>

Since $K_(a 2)$ is so much smaller, almost all the #ce("H3O^+") comes from the first step. So to find the pH of a polyprotic acid, just treat it like a normal weak acid and use $K_(a 1)$. The second step adds basically nothing.

*Ex.* Find the #ce("[H3O^+]") and the #ce("[CO3^2-]") in a 0.033 M solution of carbonic acid.

*Solution*

+ Use only the first step for #ce("[H3O^+]"):
  #rxn("H2CO3(aq) + H2O(l) <=> H3O^+(aq) + HCO3^-(aq)")
  $ 4.3 times 10^(-7) = x^2 / 0.033 #h(2em) x = #ans[$1.2 times 10^(-4)$ M] = #ce("[H3O^+]") = #ce("[HCO3^-]") $
+ For the second step, #ce("[H3O^+]") and #ce("[HCO3^-]") are the same number, so they cancel in $K_(a 2)$:
  $ K_(a 2) = (#ce("[H3O^+]") #ce("[CO3^2-]")) / #ce("[HCO3^-]") = #ce("[CO3^2-]") = #ans[$4.7 times 10^(-11)$ M] $

That second answer is a neat shortcut. For a diprotic acid by itself in water, the concentration of the fully deprotonated ion is just equal to $K_(a 2)$.

== Buffers

- *Buffer* - a solution that resists a change in pH when a small amount of strong acid or strong base is added
- *Buffer components* - a weak acid and its conjugate base (like HF and NaF), or a weak base and its conjugate acid (like #ce("NH3") and #ce("NH4Cl"))

A buffer can *NEVER* be made with a strong acid and its conjugate base! HCl and NaCl don't make a buffer, because #ce("Cl^-") is too weak to grab an #ce("H^+") back. A buffer works because *both* halves can react: the acid half eats added base, and the base half eats added acid.

=== How a Buffer Works

To understand this better, let's use a concrete example: a buffer made of acetic acid (HA) and acetate (#ce("A^-")), shown in the middle of @fig14-buffer-action.

If you add a strong acid, the #ce("A^-") grabs the #ce("H3O^+") and turns into HA:

#rxn("CH3COO^-(aq) + H3O^+(aq) -> CH3COOH(aq) + H2O(l)")

If you add a strong base, the HA neutralizes the #ce("OH^-") and turns into #ce("A^-"):

#rxn("CH3COOH(aq) + OH^-(aq) -> CH3COO^-(aq) + H2O(l)")

These use single arrows because a strong acid or base reacts completely. Either way, the strong stuff gets used up and turned into something weak. The only thing that changes is the *ratio* of HA to #ce("A^-"), and the pH only depends on that ratio (we'll see why in the next part), so the pH barely moves.

#fig("figures/buffer-action.svg", [A buffer of a weak acid (HA) and its conjugate base (#ce("A^-")). Adding strong acid turns some #ce("A^-") into HA, and adding strong base turns some HA into #ce("A^-"). The strong acid or base gets used up instead of changing the pH much], width: 98%) <fig14-buffer-action>

It's honestly kind of crazy how well this works. In @fig14-buffer-compare, adding just 1.0 mL of 0.10 M NaOH to 100 mL of pure water takes the pH from 7.00 all the way to 11.00. Adding the same 1.0 mL to 100 mL of the acetate buffer only takes it from 4.74 to 4.75.

#fig("figures/buffer-compare.svg", [Adding 0.10 M NaOH to 100 mL of pure water vs. 100 mL of a buffer that's 0.10 M acetic acid and 0.10 M sodium acetate. The water's pH shoots up right away, but the buffer's pH barely changes], width: 80%) <fig14-buffer-compare>

This connects to the *common ion effect*. If you add sodium acetate to acetic acid, the extra acetate is a "common ion" (it's already a product of the acid's ionization). By Le Châtelier, it pushes the equilibrium back toward HA, so the acid ionizes even less and the pH goes up a bit. That's exactly what's happening when you make a buffer.

=== The Henderson-Hasselbalch Equation

The Henderson-Hasselbalch equation is a shortcut that gives you the pH of a buffer directly. It *only* works for buffers. Here's where it comes from. Start with $K_a$:

$ K_a = #ce("[H3O^+]") (#ce("[A^-]") / #ce("[HA]")) $

Take the negative log of both sides. A log of a product splits into a sum:

$ -log K_a = -log #ce("[H3O^+]") - log (#ce("[A^-]") / #ce("[HA]")) $

$ "p"K_a = "pH" - log (#ce("[A^-]") / #ce("[HA]")) $

and then move the log over to get

$ "pH" = "p"K_a + log (#ce("[A^-]") / #ce("[HA]")) $

There's a base version too, for a weak base buffer:

$ "pOH" = "p"K_b + log (#ce("[HB^+]") / #ce("[B]")) $

The base version isn't on the AP formula sheet, so you have to memorize it (or just find the pH with the acid version using the $"p"K_a$ of #ce("HB^+")).

The big thing to notice is the ratio. As shown in @fig14-hh-range, the pH only depends on #ce("[A^-]") / #ce("[HA]"), not on the actual amounts:

- *#ce("[A^-]") = #ce("[HA]")* - the ratio is 1 and log 1 = 0, so pH = p#h(0pt)K#sub[a]
- *#ce("[A^-]") > #ce("[HA]")* - the log is positive, so pH > p#h(0pt)K#sub[a]
- *#ce("[A^-]") < #ce("[HA]")* - the log is negative, so pH < p#h(0pt)K#sub[a]

#fig("figures/hh-range.svg", [The Henderson-Hasselbalch equation for an acetic acid buffer ($"p"K_a = 4.74$). The pH equals the $"p"K_a$ when the ratio is 1, and a buffer works best when the ratio stays between 0.1 and 10 (pH = p#h(0pt)K#sub[a] ± 1)], width: 80%) <fig14-hh-range>

For example, if a buffer has 6 M of a weak acid with $"p"K_a = 5.13$ and 6 M of its conjugate base, then pH = 5.13 + log(6/6) = 5.13 + 0 = 5.13. The pH is just the $"p"K_a$.

This is also how you pick a buffer. If you want a buffer at a certain pH, choose a weak acid whose $"p"K_a$ is close to that pH (within about 1), then tweak the ratio. Your blood does this with carbonic acid and bicarbonate ($"p"K_a$ = 6.4) to keep its pH around 7.4.

*Ex.* Maddie makes a buffer that's 0.120 M acetic acid and 0.0900 M sodium acetate. $K_a$ for acetic acid is $1.8 times 10^(-5)$. What's the pH?

*Solution (ICE table)*

+ #ice(([#ce("CH3COOH")], [#ce("H3O^+")], [#ce("CH3COO^-")]), ([0.120 M], [0], [0.0900 M]), ([−x], [+x], [+x]), ([0.120 − x], [x], [0.0900 + x]))
+ x is tiny, so drop it from both:
  $ 1.8 times 10^(-5) = (x)(0.0900) / 0.120 #h(2em) x = 2.4 times 10^(-5) "M" = #ce("[H3O^+]") $
+ $ "pH" = -log(2.4 times 10^(-5)) = #ans[4.62] $

*Solution (Henderson-Hasselbalch)*

+ $"p"K_a = -log(1.8 times 10^(-5)) = 4.74$
+ $ "pH" = 4.74 + log(0.0900 / 0.120) = 4.74 - 0.12 = #ans[4.62] $

Same answer, just more convenient! There's more #ce("HA") than #ce("A^-") here, so the pH came out a little below the $"p"K_a$, just like the rule says.

=== Making a Buffer

There are 4 ways to mix up a buffer, listed in @tab14-buffer-recipes. The first two are the obvious way: mix the weak acid (or base) with its conjugate in a 1 : 1 ratio. The last two are sneakier.

#figure(
  table(
    columns: (1.3fr, auto, 1.6fr),
    align: (left, center, left),
    [*Mix*], [*Mole ratio*], [*Example*],
    [weak acid + its conjugate base (as a salt)], [1 : 1], [HF + NaF],
    [weak base + its conjugate acid (as a salt)], [1 : 1], [#ce("NH3") + #ce("NH4Cl")],
    [weak acid + strong base], [2 : 1], [10 mol HF + 5 mol NaOH],
    [weak base + strong acid], [2 : 1], [10 mol #ce("NH3") + 5 mol HCl],
  ),
  caption: [Four ways to make a buffer. Any ratio between about 10 : 1 and 1 : 10 still makes a buffer, but these give the best one (pH = p#h(0pt)K#sub[a])],
) <tab14-buffer-recipes>

Why does adding a strong base to a weak acid make a buffer? The strong base turns some of the weak acid into its conjugate base. If you use half as much strong base as weak acid, it converts exactly half, and you end up with equal amounts of both. In @fig14-hf-naoh, 10 mol of HF reacts with 5 mol of NaOH:

#rxn("HF(aq) + OH^-(aq) -> F^-(aq) + H2O(l)")

This uses one arrow because the #ce("OH^-") reacts completely. The 5 mol of #ce("OH^-") uses up 5 mol of HF and makes 5 mol of #ce("F^-"), so you're left with 5 mol HF and 5 mol #ce("F^-"). That's 5 : 5, which is the same as 1 : 1, so it's a perfect buffer!

#fig("figures/hf-naoh.svg", [Making a buffer from a weak acid and a strong base. Ten HF plus five #ce("OH^-") leaves five HF and five #ce("F^-") (plus water), which is the same as mixing HF and NaF 1 : 1], width: 94%) <fig14-hf-naoh>

=== Buffer Capacity

- *Buffer capacity* - how much strong acid or strong base a buffer can take before its pH starts to change a lot

A buffer only works while it still has both HA and #ce("A^-") left. Once all of one of them gets used up, there's nothing left to soak up the extra acid or base, and the pH jumps. So *more concentrated* buffers have a bigger capacity. A buffer made of 2 M HF and 2 M NaF has the same pH as one made of 1 M HF and 1 M NaF (the ratio is the same), but it can handle twice as much added acid or base.

*Ex.* Buffer 1 is 0.69 M HF and 0.69 M NaF, and buffer 2 is 0.50 M HF and 0.50 M NaF (1.0 L of each). What happens to each pH when 0.0200 mol of NaOH is added? $K_a$ for HF is $6.8 times 10^(-4)$, so $"p"K_a = 3.17$.

*Solution*

+ Both start at a 1 : 1 ratio, so both start at pH = p#h(0pt)K#sub[a] = 3.17
+ The #ce("OH^-") reacts completely with HF, so 0.0200 mol HF turns into #ce("F^-"). For buffer 1:
  #ice(([#ce("HF")], [#ce("OH^-")], [#ce("F^-")]), ([0.69 mol], [0.0200 mol], [0.69 mol]), ([−0.0200], [−0.0200], [+0.0200]), ([0.67 mol], [0], [0.71 mol]))
  $ "pH" = 3.17 + log(0.71 / 0.67) = #ans[3.19] $
+ Buffer 2 goes the same way, ending with 0.48 mol HF and 0.52 mol #ce("F^-"):
  $ "pH" = 3.17 + log(0.52 / 0.48) = #ans[3.20] $

Both barely changed, but buffer 2 changed a little more (by 0.035 instead of 0.025), because 0.0200 mol is a bigger fraction of what it had. The difference really shows up when you keep adding base. In @fig14-capacity, buffer 2 runs out of HF at 0.50 mol of NaOH and its pH shoots up, while buffer 1 keeps going until 0.69 mol.

#fig("figures/capacity.svg", [Adding NaOH to 1.0 L of two HF/NaF buffers. Both start at pH 3.17, but the more concentrated buffer can take more base before its HF runs out and the pH jumps], width: 80%) <fig14-capacity>

The ratio matters for capacity too:

- *#ce("[HA]") > #ce("[A^-]")* - more capacity against added *base* (there's more HA to eat it)
- *#ce("[HA]") < #ce("[A^-]")* - more capacity against added *acid* (there's more #ce("A^-") to eat it)
- *#ce("[HA]") = #ce("[A^-]")* - equal capacity both ways, which is why a 1 : 1 buffer is the best all-around

Henderson-Hasselbalch vs. buffer capacity: H-H tells you the buffer's *pH*, which depends only on the ratio. Capacity tells you *how much* it can handle, which depends on the actual amounts. Two buffers can have the exact same pH and totally different capacities.

== Acid-Base Titrations

We did titrations in Chapter 4, but only for strong acids and strong bases. Now that we know about weak acids and buffers, we can figure out the pH at *every* point of *any* titration.

- *Titrant* - the solution of *known* concentration that you add from the buret
- *Analyte* - the solution of *unknown* concentration in the flask
- *Equivalence point* - the point where the moles of titrant added exactly match the moles of analyte (by the mole ratio). In an acid-base perspective, it's where all of the acid or base in the flask has been neutralized
- *Half-equivalence point* - the volume of titrant it takes to get halfway to the equivalence point
- *Endpoint* - the visual indication that the end of the titration has been reached. It's based on the indicator, which changes color and tells you when to stop the titration

A *titration curve* plots the pH of the analyte solution versus the volume of the titrant added as the titration progresses. On the curve, the equivalence point is in the middle of the steep jump, where the curve is the steepest (the tangent line is almost vertical).

=== Acid-Base Reactions

Before we get into curves, we need to know what's in the flask after an acid and a base react. There are 4 types of neutralization, depending on whether each reactant is strong or weak. They're all in @tab14-neutralization.

#figure(
  table(
    columns: (auto, 1.4fr, 1.2fr),
    align: (left, left, left),
    [*Reactants*], [*Net ionic equation*], [*At equal moles*],
    [strong acid + strong base], [#ce("H3O^+ + OH^- -> 2H2O")], [neutral, pH = 7],
    [weak acid + strong base], [#ce("HA + OH^- -> A^- + H2O")], [basic, pH > 7 (#ce("A^-") is left)],
    [strong acid + weak base], [#ce("B + H3O^+ -> HB^+ + H2O")], [acidic, pH < 7 (#ce("HB^+") is left)],
    [weak acid + weak base], [#ce("HA + B <=> A^- + HB^+")], [compare $K_a$ and $K_b$],
  ),
  caption: [The four types of acid-base reactions. Anything with a strong acid or strong base goes to completion (single arrow)],
) <tab14-neutralization>

First, pH will matter whether the reactants are weak or strong. Then, which one is in excess matters. Here's how to find the pH for each case.

*Strong acid + strong base.* These react completely, and the net ionic equation is just #ce("H^+") and #ce("OH^-") making water. Meaning that they will always form water.

- Equal moles - pH = 7
- Excess of either one - divide the leftover moles of #ce("H3O^+") (or #ce("OH^-")) by the *total* volume to get its concentration, then take the pH (or pOH)

*Weak acid + strong base.* The #ce("OH^-") reacts completely with HA and makes #ce("A^-").

- Excess weak acid - you have HA and #ce("A^-") together, which is a buffer! Use Henderson-Hasselbalch
- Excess strong base - the leftover #ce("OH^-") decides the pH (moles of extra #ce("OH^-") divided by the total volume)
- Equal moles - only #ce("A^-") is left, so it's a weak base problem. Use the $K_b$ of #ce("A^-") ($K_w / K_a$) in an ICE table

*Strong acid + weak base.* The #ce("H3O^+") reacts completely with B and makes #ce("HB^+").

- Excess weak base - B and #ce("HB^+") together make a buffer. Use Henderson-Hasselbalch
- Excess strong acid - the leftover #ce("H3O^+") decides the pH
- Equal moles - only #ce("HB^+") is left, so it's a weak acid problem. Use the $K_a$ of #ce("HB^+") ($K_w / K_b$)

*Weak acid + weak base.* Neither one goes to completion, so it's an equilibrium. These don't make good titrations, because there's no sharp jump at the equivalence point.

=== Titration Curves

The shape of the curve depends on what's titrating what, as shown in @fig14-three-curves.

#fig("figures/three-curves.svg", [Titration curves for the three main types (25.00 mL of 0.100 M analyte with 0.100 M titrant). The black dot is the equivalence point and the purple square is the half-equivalence point. Only the strong acid + strong base curve has its equivalence point at pH 7], width: 100%) <fig14-three-curves>

*Strong acid + strong base*

- #ce("H3O^+ + OH^- -> 2H2O"), so mol acid = mol base (1 : 1 ratio) at the equivalence point
- The equivalence point is at pH = 7, because only water and spectator ions are left
- The pH starts really low, stays pretty flat, then jumps super steeply at the equivalence point

*Weak acid + strong base*

- Before the equivalence point: #ce("HA + OH^- -> A^- + H2O") (the #ce("OH^-") turns HA into #ce("A^-"))
- At the equivalence point: all the HA is gone, and the #ce("A^-") reacts with water, #ce("A^- + H2O <=> HA + OH^-"). That makes the solution basic, so the equivalence point is at pH > 7
- Halfway to the equivalence point, half the HA has turned into #ce("A^-"), so #ce("[HA]") = #ce("[A^-]") and *pH = pKa*. (Notice how this is a buffer!)

*Strong acid + weak base*

- Before the equivalence point: #ce("B + H3O^+ -> HB^+ + H2O")
- At the equivalence point: only #ce("HB^+") is left, and it reacts with water, #ce("HB^+ + H2O <=> B + H3O^+"). So the equivalence point is at pH < 7
- Halfway to the equivalence point, pH = p#h(0pt)K#sub[a] of #ce("HB^+") (or pOH = p#h(0pt)K#sub[b] of B)

The weak acid curve is a lot more interesting, so let's zoom in on it.

=== The Weak Acid Titration Curve

*Ex.* 25.00 mL of 0.100 M acetic acid is titrated with 0.100 M NaOH. Find the pH at the start, at the half-equivalence point, at the equivalence point, and after 37.50 mL of NaOH.

*Solution*

+ *Start (0 mL).* Just a weak acid:
  $ 1.8 times 10^(-5) = x^2 / 0.100 #h(2em) x = 1.34 times 10^(-3) "M" #h(2em) "pH" = #ans[2.87] $
+ *Half-equivalence (12.50 mL).* Half the acetic acid has turned into acetate, so #ce("[HA]") = #ce("[A^-]"):
  $ "pH" = "p"K_a + log(1) = #ans[4.74] $
+ *Equivalence (25.00 mL).* All 0.00250 mol of acetic acid is now 0.00250 mol of acetate, in 50.00 mL total:
  $ #ce("[CH3COO^-]") = (0.00250 "mol") / (0.05000 "L") = 0.0500 "M" #h(2em) K_b = (1.0 times 10^(-14)) / (1.8 times 10^(-5)) = 5.6 times 10^(-10) $
  $ 5.6 times 10^(-10) = x^2 / 0.0500 #h(2em) x = 5.3 times 10^(-6) "M" = #ce("[OH^-]") $
  $ "pOH" = 5.28 #h(2em) "pH" = 14.00 - 5.28 = #ans[8.72] $
+ *After 37.50 mL.* The acid is all gone, and 0.00125 mol of extra #ce("OH^-") is left in 62.50 mL:
  $ #ce("[OH^-]") = (0.00125 "mol") / (0.06250 "L") = 0.0200 "M" #h(2em) "pOH" = 1.70 #h(2em) "pH" = #ans[12.30] $

All four points are marked in @fig14-weak-curve, next to the HCl curve for comparison. The weak acid curve starts higher (2.87 vs. 1.00), because the acid is only partly ionized. Then there's a *buffer region* in the middle where the curve has a steadier slope, meaning a lesser ΔpH, because weak acid + strong base is a buffer. After the equivalence point, both curves are the same, since it's just extra NaOH either way.

#fig("figures/weak-acid-curve.svg", [Titration of 25.00 mL of 0.100 M acetic acid with 0.100 M NaOH. At the half-equivalence point pH = p#h(0pt)K#sub[a], and the equivalence point is above 7 because acetate is basic. The dashed line is 0.100 M HCl for comparison], width: 84%) <fig14-weak-curve>

This gives you a cool way to *measure* a $"p"K_a$. Titrate a weak acid, find the equivalence point volume, then read the pH at half that volume. That pH is the $"p"K_a$!

@tab14-titration-data has the calculated pH values for both titrations, so you can see exactly how they compare.

#figure(
  table(
    columns: 3,
    align: center,
    [*NaOH added (mL)*], [*pH, 0.100 M HCl*], [*pH, 0.100 M #ce("CH3COOH")*],
    [0.00], [1.00], [2.87],
    [5.00], [1.18], [4.14],
    [10.00], [1.37], [4.57],
    [12.50], [1.48], [4.74],
    [20.00], [1.95], [5.35],
    [24.00], [2.69], [6.13],
    [24.90], [3.70], [7.14],
    [25.00], [7.00], [8.72],
    [25.10], [10.30], [10.30],
    [30.00], [11.96], [11.96],
    [37.50], [12.30], [12.30],
    [50.00], [12.52], [12.52],
  ),
  caption: [Calculated pH values for the titrations of 25.00 mL of 0.100 M HCl and 25.00 mL of 0.100 M acetic acid with 0.100 M NaOH (from Chemistry 2e)],
) <tab14-titration-data>

=== Acid-Base Indicators

An *indicator* is a weak acid (written HIn) whose acid form and base form are different colors:

#rxn("HIn(aq) + H2O(l) <=> H3O^+(aq) + In^-(aq)")

When the pH is below the indicator's $"p"K_a$ it's mostly HIn (one color), and when it's above, it's mostly #ce("In^-") (the other color). So it changes color over about 2 pH units, from roughly $"p"K_a - 1$ to $"p"K_a + 1$. The ranges for some common indicators are in @fig14-indicators.

#fig("figures/indicators.svg", [Color change ranges of some common indicators. Each one changes color over about 2 pH units, centered on its p#h(0pt)K#sub[a]], width: 86%) <fig14-indicators>

To pick an indicator, choose one that changes color *on the steep part* of the curve, so the endpoint lands right at the equivalence point. For HCl with NaOH, the jump is so huge (pH 3 to 10) that almost anything works. For acetic acid with NaOH, the equivalence point is at 8.72 and the jump starts higher up, so phenolphthalein (8.2 to 10) is perfect, but methyl orange (3.1 to 4.4) would change color way too early. For a weak base titrated with a strong acid, you'd want one that changes on the acidic side, like methyl red.

=== Titration Calculations

The main math of a titration is still the Chapter 4 stoichiometry: at the equivalence point, mol of acid = mol of base (using the mole ratio).

*Ex.* Vanessa titrates a 50.0 mL sample of NaOH with 0.24 M HF. It takes 30.0 mL of the HF to reach the equivalence point. What's the concentration of the NaOH?

#rxn("HF(aq) + NaOH(aq) -> NaF(aq) + H2O(l)")

*Solution*

+ Get the moles of HF that were added, then use the 1 : 1 mole ratio:
  $ #xq("0.0300", "L HF") times (#q("0.24", "mol HF"))/(#xq("1", "L HF")) times (#q("1", "mol NaOH"))/(#xq("1", "mol HF")) = #q($7.2 times 10^(-3)$, "mol NaOH") $
+ Divide by the volume of the NaOH sample:
  $ M_"NaOH" = (7.2 times 10^(-3) "mol") / (0.0500 "L") = #ans[0.14 M NaOH] $

You might think you need an ICE table because HF is weak, but you don't! #ce("OH^-") is strong enough to pull the #ce("H^+") off *every* HF molecule, not just the ones that were already ionized. So all of the HF counts, and $K_a$ doesn't matter for finding the equivalence point. ($K_a$ only matters if you want the *pH* along the way.)

*Ex.* (AP free response) 25.0 mL of 0.10 M aniline (#ce("C6H5NH2"), $"p"K_b = 9.36$) is titrated with 0.10 M HCl. What's the pH after 5.0 mL of the acid has been added?

*Solution*

+ Find the starting moles of each:
  $ #xq("0.0250", "L") times (#q("0.10", "mol C6H5NH2"))/(#xq("1", "L")) = #q("0.0025", "mol C6H5NH2") $
  $ #xq("0.0050", "L") times (#q("0.10", "mol HCl"))/(#xq("1", "L")) = #q("0.00050", "mol HCl") $
+ The HCl is strong, so it reacts completely with the aniline (in moles):
  #rxn("C6H5NH2(aq) + H^+(aq) -> C6H5NH3^+(aq)")
  #ice(([#ce("C6H5NH2")], [#ce("H^+")], [#ce("C6H5NH3^+")]), ([0.0025 mol], [0.00050 mol], [0]), ([−0.00050], [−0.00050], [+0.00050]), ([0.0020 mol], [0], [0.00050 mol]))
+ Now there's a weak base and its conjugate acid together, so it's a buffer and we can use Henderson-Hasselbalch. The total volume is 25.0 + 5.0 = 30.0 mL:
  $ #ce("[C6H5NH2]") = (0.0020 "mol") / (0.0300 "L") = 0.0667 "M" #h(2em) #ce("[C6H5NH3^+]") = (0.00050 "mol") / (0.0300 "L") = 0.0167 "M" $
+ Plug into Henderson-Hasselbalch (the base version):
  $ "pOH" = "p"K_b + log (#ce("[C6H5NH3^+]") / #ce("[C6H5NH2]")) = 9.36 + log(0.0167 / 0.0667) = 8.76 $
+ $ "pH" = 14.00 - 8.76 = #ans[5.24] $

Watch out for the last step on the AP exam. The question asks for pH, so stopping at the pOH loses you the point! Also, since both concentrations are in the same 30.0 mL, you could have just used the moles in the ratio (0.00050 / 0.0020). The volume cancels out.

=== Acid-Base Titrations TTK

- *Strong acid + strong base* - equivalence point at pH = 7. No $K_a$ needed, because strong acids dissociate completely
- *Strong acid + weak base* - equivalence point at pH < 7. The acid is completely used up, so the major species is the base's conjugate acid. Therefore, the solution will be slightly acidic
- *Weak acid + strong base* - equivalence point at pH > 7. The strong base neutralizes the weak acid completely, so the major species is the weak acid's conjugate base, making the solution basic
- *Half-equivalence point* - for a weak acid, pH = p#h(0pt)K#sub[a] (for a weak base, pOH = p#h(0pt)K#sub[b])

#heading(level: 2, numbering: none)[Chapter 14 Summary] <summary14>

The calculations from this chapter:

- *Water* - $K_w = #ce("[H3O^+]") #ce("[OH^-]") = 1.0 times 10^(-14)$ and pH + pOH = 14.00 (at 25 °C)
- *pH and pOH* - pH = $-log #ce("[H3O^+]")$, and #ce("[H3O^+]") = $10^(-"pH")$
- *Strong acid or base* - the concentration of #ce("H3O^+") (or #ce("OH^-")) is just the molarity (times the number of #ce("OH^-") in the formula)
- *Weak acid* - $K_a = #ce("[H3O^+]") #ce("[A^-]") \/ #ce("[HA]")$, solve with an ICE table (x = #ce("[H3O^+]"))
- *Weak base* - $K_b = #ce("[HB^+]") #ce("[OH^-]") \/ #ce("[B]")$, solve with an ICE table (x = #ce("[OH^-]"))
- *Conjugates* - $K_a times K_b = K_w$ and $"p"K_a + "p"K_b = 14.00$
- *Percent ionization* - $#ce("[H3O^+]")_"eq" \/ #ce("[HA]")_0 times 100%$
- *Buffers* - $"pH" = "p"K_a + log(#ce("[A^-]") \/ #ce("[HA]"))$ and $"pOH" = "p"K_b + log(#ce("[HB^+]") \/ #ce("[B]"))$

Every pH problem starts the same way: figure out what's actually in the solution after any strong stuff has reacted. Then it's one of four things: a strong acid or base (use the concentration), a weak acid or base (ICE table), a buffer (Henderson-Hasselbalch), or a salt (flip K with $K_w$, then ICE table).

The things to *MEMORIZE!!!*

- *Strong acids* - HCl, HBr, HI, #ce("H2SO4"), #ce("HNO3"), #ce("HClO4"), #ce("HClO3")
- *Strong bases* - LiOH, NaOH, KOH, RbOH, CsOH, #ce("Ca(OH)2"), #ce("Sr(OH)2"), #ce("Ba(OH)2")
- *pKa* - smaller p#h(0pt)K#sub[a] = stronger acid, and at pH = p#h(0pt)K#sub[a], #ce("[HA]") = #ce("[A^-]")
- *Base H-H* - pOH = p#h(0pt)K#sub[b] + log(#ce("[HB^+]") / #ce("[B]")), since it isn't on the formula sheet
- *Buffers* - a weak acid + its conjugate base (or weak base + its conjugate acid), NEVER strong
- *Equivalence point pH* - SA + SB = 7, WA + SB > 7, SA + WB < 7
