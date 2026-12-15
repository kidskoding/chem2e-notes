#import "/template.typ": *

#show: chapter.with(15)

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

= Equilibria of Other Reaction Classes

Chapter 13 set up the equilibrium tools (K, Q, ICE tables, Le Châtelier) and Chapter 14 used them on acids and bases. This chapter points the same tools at three other kinds of reactions:

- *Precipitation and dissolution* - an "insoluble" ionic solid dissolving a tiny bit in water, and ions crashing back out as a solid
- *Lewis acids and bases* - reactions where an electron pair gets shared, including metal ions grabbing onto molecules to make *complex ions*
- *Coupled equilibria* - two or more equilibria that share a species, so one of them pushes the other one along

Nothing here is a brand new kind of math. It's still "write the K expression, set up an ICE table, solve for x". The new part is knowing what the K means for each reaction type.

== Precipitation and Dissolution

=== The Solubility Product

Back in Chapter 4, the solubility rules sorted ionic compounds into "soluble" and "insoluble". That was a simplification. Nothing is *completely* insoluble. AgCl, for example, dissolves a tiny bit, about 0.0019 g in a liter of water. Compounds like this are called *slightly soluble*.

When you drop a slightly soluble solid in water, a few ions break off and go into solution. As the ions build up, some of them run into the solid and stick back on. Eventually ions leave the solid as fast as they come back, and the solution is *saturated*. As shown in @fig15-dissolution, both processes are still happening. They're just happening at the same rate, so it's a dynamic equilibrium like the ones in Chapter 13.

#fig("figures/dissolution.svg", [A saturated solution of AgCl. Ions keep leaving the solid and coming back, but at the same rate, so the amount of solid and the ion concentrations don't change], width: 82%) <fig15-dissolution>

For AgCl, the equilibrium is

#rxn("AgCl(s) <=> Ag^+(aq) + Cl^-(aq)")

and its equilibrium constant is called the *solubility product*, $K_"sp"$:

$ K_"sp" = #ce("[Ag^+]") #ce("[Cl^-]") = 1.6 times 10^(-10) $

The solid doesn't go in the expression, same as pure solids and liquids in any other K expression. So $K_"sp"$ is just the product of the ion concentrations, each one raised to its coefficient. For a general salt $"M"_p "X"_q$:

$ med "M"_p "X"_q "(s)" #h(0.4em) harpoons.rtlb #h(0.4em) p thin med "M"^(m+) "(aq)" + q thin "X"^(n-) "(aq)" $
$ K_"sp" = ["M"^(m+)]^p ["X"^(n-)]^q $

- *Slightly soluble* - an ionic compound that dissolves so little that we used to call it "insoluble"
- *Saturated solution* - the solid and its ions are at equilibrium, so no more will dissolve
- *Solubility product ($K_"sp"$)* - the equilibrium constant for a slightly soluble solid dissolving into its ions. A *smaller* $K_"sp"$ means *fewer* ions in solution

*Ex.* Write the dissolution equation and the $K_"sp"$ expression for each: AgI, #ce("CaCO3"), #ce("Mg(OH)2") and hydroxyapatite, #ce("Ca5(PO4)3OH").

*Solution*

Break each one into its ions, and every coefficient becomes an exponent:

#rxn("AgI(s) <=> Ag^+(aq) + I^-(aq)")
$ K_"sp" = #ce("[Ag^+]") #ce("[I^-]") $
#rxn("CaCO3(s) <=> Ca^2+(aq) + CO3^2-(aq)")
$ K_"sp" = #ce("[Ca^2+]") #ce("[CO3^2-]") $
#rxn("Mg(OH)2(s) <=> Mg^2+(aq) + 2OH^-(aq)")
$ K_"sp" = #ce("[Mg^2+]") #ce("[OH^-]")^2 $
#rxn("Ca5(PO4)3OH(s) <=> 5Ca^2+(aq) + 3PO4^3-(aq) + OH^-(aq)")
$ K_"sp" = #ce("[Ca^2+]")^5 #ce("[PO4^3-]")^3 #ce("[OH^-]") $

Be careful with the polyatomic ions. #ce("CO3^2-") and #ce("PO4^3-") stay together as one ion, so the 3 in #ce("CO3") is *not* an exponent. Only the number of each ion you get out of the formula is.

@tab15-ksp has the $K_"sp"$ values used in this chapter. They're all at 25 °C, like every other K so far.

#figure(
  table(
    columns: 4,
    align: (left, center, left, center),
    [*Compound*], [*$K_"sp"$*], [*Compound*], [*$K_"sp"$*],
    [AgCl], [$1.6 times 10^(-10)$], [#ce("CaF2")], [$4.0 times 10^(-11)$],
    [AgBr], [$5.0 times 10^(-13)$], [#ce("Ca(OH)2")], [$1.3 times 10^(-6)$],
    [AgI], [$1.5 times 10^(-16)$], [#ce("CaC2O4·H2O")], [$1.96 times 10^(-9)$],
    [#ce("Ag2CrO4")], [$9.0 times 10^(-12)$], [CdS], [$1.0 times 10^(-28)$],
    [#ce("Al(OH)3")], [$2 times 10^(-32)$], [CuBr], [$6.3 times 10^(-9)$],
    [#ce("BaSO4")], [$1.08 times 10^(-10)$], [#ce("Hg2Cl2")], [$1.1 times 10^(-18)$],
    [#ce("CaCO3")], [$8.7 times 10^(-9)$], [#ce("Mg(OH)2")], [$8.9 times 10^(-12)$],
    [#ce("PbI2")], [$1.4 times 10^(-8)$], [#ce("Mn(OH)2")], [$2 times 10^(-13)$],
  ),
  caption: [Solubility products of some slightly soluble ionic compounds at 25 °C (from Chemistry 2e, Appendix J)],
) <tab15-ksp>

=== $K_"sp"$ and Solubility

$K_"sp"$ and solubility are related, but they aren't the same number.

- *Molar solubility* - how many moles of the solid dissolve per liter of solution to make a saturated solution (mol/L, M). We'll call it $s$ or $x$
- *Solubility* (aka gram solubility) - the same idea in grams per liter (g/L)
- *$K_"sp"$* - the equilibrium constant, which is the ion concentrations multiplied together

If you know the concentration of one ion, you can get all the others from the formula, and then $K_"sp"$ is just plugging in.

*Ex.* In a saturated solution of #ce("CaF2"), #ce("[Ca^2+]") is $2.15 times 10^(-4)$ M. What's the $K_"sp"$ of #ce("CaF2")?

*Solution*

+ Write the equilibrium:
  #rxn("CaF2(s) <=> Ca^2+(aq) + 2F^-(aq)")
+ Every #ce("CaF2") that dissolves makes 1 #ce("Ca^2+") and 2 #ce("F^-"), so #ce("[F^-]") is double #ce("[Ca^2+]"):
  $ #ce("[F^-]") = 2 times (2.15 times 10^(-4)) = 4.30 times 10^(-4) med "M" $
+ Plug both into $K_"sp"$, and remember #ce("[F^-]") gets squared:
  $ K_"sp" = #ce("[Ca^2+]") #ce("[F^-]")^2 = (2.15 times 10^(-4))(4.30 times 10^(-4))^2 $

$ K_"sp" = #ans[$3.98 times 10^(-11)$] $

==== Finding Molar Solubility from $K_"sp"$

Going the other way is an ICE table where the initial concentration of the ions is 0, and the solid column just gets a dash, since solids aren't in the K expression. If $x$ mol/L of the solid dissolves, then each ion goes up by $x$ times its coefficient.

*Ex.* The $K_"sp"$ of copper(I) bromide, CuBr, is $6.3 times 10^(-9)$. What's its molar solubility?

*Solution*

+ #rxn("CuBr(s) <=> Cu^+(aq) + Br^-(aq)")
  #ice(([#ce("CuBr")], [#ce("Cu^+")], [#ce("Br^-")]), ([—], [0], [0]), ([—], [+x], [+x]), ([—], [x], [x]))
+ $ K_"sp" = #ce("[Cu^+]") #ce("[Br^-]") = (x)(x) = x^2 = 6.3 times 10^(-9) $

$ x = sqrt(6.3 times 10^(-9)) = #ans[$7.9 times 10^(-5)$ M] $

There's no "small x" approximation here, because there's nothing for x to be small compared to. The ions start at 0, so it's just a square root.

When a formula has a 2 or a 3 in it, the coefficient shows up *twice*: once in front of the x in the ICE table, and again as an exponent in $K_"sp"$.

*Ex.* The $K_"sp"$ of calcium hydroxide is $1.3 times 10^(-6)$. What's its molar solubility, and what's the pH of a saturated #ce("Ca(OH)2") solution?

*Solution*

+ #rxn("Ca(OH)2(s) <=> Ca^2+(aq) + 2OH^-(aq)")
  #ice(([#ce("Ca(OH)2")], [#ce("Ca^2+")], [#ce("OH^-")]), ([—], [0], [0]), ([—], [+x], [+2x]), ([—], [x], [2x]))
+ $ K_"sp" = #ce("[Ca^2+]") #ce("[OH^-]")^2 = (x)(2x)^2 = 4x^3 = 1.3 times 10^(-6) $
+ $ x = root(3, (1.3 times 10^(-6)) / 4) = 6.9 times 10^(-3) med "M" $
+ The #ce("[OH^-]") is 2x, so it's $1.38 times 10^(-2)$ M. Then use pOH like in Chapter 14:
  $ "pOH" = -log(1.38 times 10^(-2)) = 1.86 #h(2em) "pH" = 14.00 - 1.86 = 12.14 $

$ #ans[$s = 6.9 times 10^(-3)$ M] #h(3em) #ans[pH = 12.14] $

A really common mistake is writing $(x)(x)^2$ or $x times 2x$. The 2 goes *inside* the parentheses and then the whole thing gets squared, so $(2x)^2 = 4x^2$.

==== Finding $K_"sp"$ from Gram Solubility

If a problem gives you the solubility in grams per liter, convert to mol/L with the molar mass first, then do the same thing as before.

*Ex.* Lead(II) chromate (#ce("PbCrO4")) is a yellow paint pigment. Its solubility is $4.6 times 10^(-6)$ g/L. What's its $K_"sp"$?

*Solution*

+ The molar mass of #ce("PbCrO4") is 323.2 g/mol:
  $ (#q($4.6 times 10^(-6)$, "") #x("g PbCrO4"))/("1 L") times (#q("1", "mol PbCrO4"))/(#xq("323.2", "g PbCrO4")) = 1.4 times 10^(-8) med "M" $
+ #rxn("PbCrO4(s) <=> Pb^2+(aq) + CrO4^2-(aq)")
  One #ce("Pb^2+") and one #ce("CrO4^2-") per formula unit, so both are $1.4 times 10^(-8)$ M.

$ K_"sp" = (1.4 times 10^(-8))^2 = #ans[$2.0 times 10^(-16)$] $

==== Mercury(I) Is Two Atoms

Watch out for mercury(I). The mercury(I) ion is *diatomic*, #ce("Hg2^2+"), two Hg atoms bonded together with a 2+ charge. So #ce("Hg2Cl2") breaks into one #ce("Hg2^2+") and two #ce("Cl^-"), not two #ce("Hg^+") and two #ce("Cl^-").

*Ex.* What's the molar solubility of #ce("Hg2Cl2") ($K_"sp" = 1.1 times 10^(-18)$)?

*Solution*

+ #rxn("Hg2Cl2(s) <=> Hg2^2+(aq) + 2Cl^-(aq)")
  #ice(([#ce("Hg2Cl2")], [#ce("Hg2^2+")], [#ce("Cl^-")]), ([—], [0], [0]), ([—], [+x], [+2x]), ([—], [x], [2x]))
+ $ K_"sp" = (x)(2x)^2 = 4x^3 = 1.1 times 10^(-18) $

$ x = root(3, (1.1 times 10^(-18)) / 4) = #ans[$6.5 times 10^(-7)$ M] $

==== The Shortcut for Each Formula Type

Since the pattern is always the same, you can skip the ICE table once you're comfortable with it. @tab15-ksp-s has the relationship for each formula type.

#figure(
  table(
    columns: 4,
    align: (center, left, center, center),
    [*Type*], [*Examples*], [*$K_"sp"$ in terms of $s$*], [*$s$ in terms of $K_"sp"$*],
    [AB], [AgCl, CuBr, #ce("BaSO4")], [$s^2$], [$sqrt(K_"sp")$],
    [#ce("AB2") or #ce("A2B")], [#ce("CaF2"), #ce("Ag2CrO4"), #ce("Hg2Cl2")], [$4s^3$], [$root(3, K_"sp" \/ 4)$],
    [#ce("AB3") or #ce("A3B")], [#ce("Al(OH)3"), #ce("Ag3PO4")], [$27s^4$], [$root(4, K_"sp" \/ 27)$],
    [#ce("A3B2") or #ce("A2B3")], [#ce("Ca3(PO4)2")], [$108s^5$], [$root(5, K_"sp" \/ 108)$],
  ),
  caption: [How molar solubility $s$ and $K_"sp"$ are related for each formula type, assuming the ions don't react with anything else in the water],
) <tab15-ksp-s>

The 4 comes from $(1)(2)^2$, the 27 from $(1)(3)^3$ and the 108 from $(3)^3 (2)^2$. If you forget the table, you can always rebuild it with an ICE table.

==== Comparing Solubilities

You can only compare $K_"sp"$ values directly when the two salts are the *same formula type*. AgCl ($1.6 times 10^(-10)$) is more soluble than AgBr ($5.0 times 10^(-13)$), since both are AB.

But compare AgCl with #ce("Ag2CrO4") ($K_"sp" = 9.0 times 10^(-12)$). The #ce("Ag2CrO4") has the *smaller* $K_"sp"$, but:

$ "AgCl:" s = sqrt(1.6 times 10^(-10)) = 1.3 times 10^(-5) med "M" #h(3em) #ce("Ag2CrO4")": " s = root(3, (9.0 times 10^(-12)) / 4) = 1.3 times 10^(-4) med "M" $

So #ce("Ag2CrO4") is actually about 10 times *more* soluble. When the formula types are different, calculate $s$ for each one before you compare.

This is also why barium sulfate can be used for X-rays of the stomach and intestines. #ce("Ba^2+") is toxic, but #ce("BaSO4") has $K_"sp" = 1.08 times 10^(-10)$, so only $1.04 times 10^(-5)$ M of it dissolves (about 2 mg per liter). The patient drinks a slurry of the solid, it coats the digestive tract and blocks X-rays, and almost none of the #ce("Ba^2+") gets into the body.

=== Predicting Precipitation

$K_"sp"$ tells you what happens at equilibrium. To know whether a solid will *form* when you mix two solutions, you compare the reaction quotient $Q$ with $K_"sp"$, the same way as in Chapter 13. $Q$ uses the same expression as $K_"sp"$, just with whatever the concentrations are right now:

$ Q = ["M"^(m+)]^p ["X"^(n-)]^q "(current concentrations)" $

There are three cases, shown in @fig15-q-ksp:

- *$Q < K_"sp"$* - the solution is *unsaturated*. No precipitate forms, and if there's any solid around, more of it dissolves
- *$Q = K_"sp"$* - the solution is *saturated*, right at equilibrium
- *$Q > K_"sp"$* - there are too many ions (*supersaturated*), so a *precipitate forms* until $Q$ drops back down to $K_"sp"$

#fig("figures/q-vs-ksp.svg", [Comparing Q with $K_"sp"$. Either way, the system moves until $Q = K_"sp"$: solid dissolves when $Q$ is too small, and solid precipitates when $Q$ is too big], width: 86%) <fig15-q-ksp>

*Ex.* A solution has #ce("[Mg^2+]") = 0.0010 M. Will #ce("Mg(OH)2") precipitate if the pH is raised to 10.00? $K_"sp" = 8.9 times 10^(-12)$.

*Solution*

+ Get #ce("[OH^-]") from the pH:
  $ "pOH" = 14.00 - 10.00 = 4.00 #h(2em) #ce("[OH^-]") = 10^(-4.00) = 1.0 times 10^(-4) med "M" $
+ $ Q = #ce("[Mg^2+]") #ce("[OH^-]")^2 = (0.0010)(1.0 times 10^(-4))^2 = 1.0 times 10^(-11) $
+ $1.0 times 10^(-11) > 8.9 times 10^(-12)$, so $Q > K_"sp"$

$ #ans[Yes, #ce("Mg(OH)2") precipitates] $

It's close, though. At a pH just a little lower, $Q$ would drop below $K_"sp"$ and nothing would form.

==== Mixing Two Solutions

When you mix two solutions, *both* of them get diluted, because the total volume goes up. So find each ion's concentration in the *mixed* volume before you calculate $Q$. Forgetting the dilution is the most common mistake on these.

*Ex.* 50.0 mL of $2.0 times 10^(-4)$ M #ce("AgNO3") is mixed with 50.0 mL of $2.0 times 10^(-4)$ M NaCl. Does AgCl precipitate? $K_"sp" = 1.6 times 10^(-10)$.

*Solution*

+ The total volume is 100.0 mL, so each ion gets diluted by half:
  $ #ce("[Ag^+]") = (2.0 times 10^(-4) med "M")(#x("50.0 mL")) / (#x("100.0 mL")) = 1.0 times 10^(-4) med "M" #h(2em) #ce("[Cl^-]") = 1.0 times 10^(-4) med "M" $
+ $ Q = #ce("[Ag^+]") #ce("[Cl^-]") = (1.0 times 10^(-4))(1.0 times 10^(-4)) = 1.0 times 10^(-8) $
+ $1.0 times 10^(-8) > 1.6 times 10^(-10)$, so $Q > K_"sp"$

$ #ans[Yes, AgCl precipitates] $

==== Concentration Needed to Start Precipitation

Sometimes you want the *exact* concentration where a solid just starts to form. That's when $Q$ is exactly equal to $K_"sp"$, so set them equal and solve for the unknown ion.

*Ex.* Kidney stones are often calcium oxalate, #ce("CaC2O4·H2O") ($K_"sp" = 1.96 times 10^(-9)$). If the #ce("[Ca^2+]") in a solution is $2.2 times 10^(-3)$ M, what #ce("[C2O4^2-]") is needed before calcium oxalate starts to precipitate?

*Solution*

+ #rxn("CaC2O4·H2O(s) <=> Ca^2+(aq) + C2O4^2-(aq) + H2O(l)")
+ Precipitation starts when $Q = K_"sp"$:
  $ (2.2 times 10^(-3)) #ce("[C2O4^2-]") = 1.96 times 10^(-9) $

$ #ce("[C2O4^2-]") = (1.96 times 10^(-9)) / (2.2 times 10^(-3)) = #ans[$8.9 times 10^(-7)$ M] $

Any more oxalate than that, and solid starts forming.

==== Concentrations Following Precipitation

Precipitation is also how you get an ion *out* of a solution, like taking metal ions out of wastewater. You add something that makes the metal precipitate, and whatever is left dissolved has to satisfy $K_"sp"$. So you can work out how far to push it.

*Ex.* Water with #ce("Mn^2+") in it stains laundry. To get #ce("[Mn^2+]") down to $1.8 times 10^(-6)$ M, you precipitate it as #ce("Mn(OH)2") ($K_"sp" = 2 times 10^(-13)$). What pH do you need?

*Solution*

+ #rxn("Mn(OH)2(s) <=> Mn^2+(aq) + 2OH^-(aq)")
+ At the target, the solution is saturated, so $K_"sp" = #ce("[Mn^2+]") #ce("[OH^-]")^2$:
  $ #ce("[OH^-]") = sqrt((2 times 10^(-13)) / (1.8 times 10^(-6))) = 3.3 times 10^(-4) med "M" $
+ $ "pOH" = -log(3.3 times 10^(-4)) = 3.48 #h(2em) "pH" = 14.00 - 3.48 = 10.52 $

$ #ans[pH $approx$ 10.5] $

The $K_"sp"$ only has 1 sig fig, so the pH is really only good to about 10.5. Any pH higher than that pushes even more #ce("Mn^2+") out.

==== Selective Precipitation

If a solution has two ions that both precipitate with the same reagent, they don't come out at the same time. The one that needs the *lower* concentration of the reagent comes out first. That lets you separate them.

*Ex.* A solution is 0.00010 M in #ce("Br^-") and 0.10 M in #ce("Cl^-"). Solid #ce("AgNO3") is slowly added. Which precipitates first, AgBr ($K_"sp" = 5.0 times 10^(-13)$) or AgCl ($K_"sp" = 1.6 times 10^(-10)$)?

*Solution*

+ Find the #ce("[Ag^+]") where AgBr starts to form ($Q = K_"sp"$):
  $ #ce("[Ag^+]") = (5.0 times 10^(-13)) / 0.00010 = 5.0 times 10^(-9) med "M" $
+ Do the same for AgCl:
  $ #ce("[Ag^+]") = (1.6 times 10^(-10)) / 0.10 = 1.6 times 10^(-9) med "M" $
+ AgCl only needs $1.6 times 10^(-9)$ M of #ce("Ag^+"), which is less, so it gets there first

$ #ans[AgCl precipitates first] $

This one surprises a lot of people. AgBr has the way smaller $K_"sp"$, so you'd expect it to come out first. But there's 1000 times more #ce("Cl^-") in the solution, and that more than makes up for it. As shown in @fig15-selective, once #ce("[Ag^+]") passes $1.6 times 10^(-9)$ M only AgCl forms, and AgBr doesn't join in until $5.0 times 10^(-9)$ M.

#fig("figures/selective.svg", [What precipitates as #ce("AgNO3") is added to a solution with 0.10 M #ce("Cl^-") and 0.00010 M #ce("Br^-"). AgCl starts first because there's so much more #ce("Cl^-")], width: 86%) <fig15-selective>

The separation isn't clean, though. When AgBr finally starts forming, #ce("[Cl^-]") $= (1.6 times 10^(-10)) / (5.0 times 10^(-9)) = 0.032$ M. So 68% of the #ce("Cl^-") has already come out, and from there on both solids form together. Moral of the story: *don't just compare $K_"sp"$ values, calculate the #ce("[Ag^+]") for each one.*

=== Common Ion Effect

What happens if the water already has one of the ions in it? Say you try to dissolve #ce("Ag2CrO4") in a solution that already has #ce("Ag^+") from some #ce("AgNO3"):

#rxn("Ag2CrO4(s) <=> 2Ag^+(aq) + CrO4^2-(aq)")

This is just Le Châtelier's principle. Adding a product pushes the equilibrium to the *left*, so *less* of the solid dissolves.

- *Common ion effect* - a slightly soluble salt is *less soluble* in a solution that already contains one of its ions

For #ce("Ag2CrO4"):

- *Add #ce("AgNO3")* (more #ce("Ag^+")) - shifts left, solubility goes *down*
- *Add #ce("K2CrO4")* (more #ce("CrO4^2-")) - shifts left, solubility goes *down*
- *Add more #ce("Ag2CrO4(s)")* - nothing changes, because the solid isn't in the $K_"sp"$ expression. The solution is already saturated, so the extra solid just sits there

The ICE table works the same as before. The only change is that the common ion *doesn't start at 0*.

*Ex.* What's the molar solubility of cadmium sulfide, CdS ($K_"sp" = 1.0 times 10^(-28)$), in 0.010 M #ce("CdBr2")?

*Solution*

+ #ce("CdBr2") is soluble, so it gives 0.010 M of #ce("Cd^2+") before any CdS dissolves:
  #rxn("CdS(s) <=> Cd^2+(aq) + S^2-(aq)")
  #ice(([CdS], [#ce("Cd^2+")], [#ce("S^2-")]), ([—], [0.010 M], [0]), ([—], [+x], [+x]), ([—], [0.010 + x], [x]))
+ $K_"sp"$ is so tiny that x is way smaller than 0.010, so $0.010 + x approx 0.010$:
  $ K_"sp" = (0.010 + x)(x) approx (0.010)(x) = 1.0 times 10^(-28) $

$ x = (1.0 times 10^(-28)) / 0.010 = #ans[$1.0 times 10^(-26)$ M] $

In pure water it would be $sqrt(1.0 times 10^(-28)) = 1.0 times 10^(-14)$ M, so the #ce("Cd^2+") already in the solution cut the solubility by a factor of $10^12$.

*Ex.* What's the molar solubility of #ce("Ag2CrO4") ($K_"sp" = 9.0 times 10^(-12)$) in 0.10 M #ce("AgNO3")?

*Solution*

+ #rxn("Ag2CrO4(s) <=> 2Ag^+(aq) + CrO4^2-(aq)")
  #ice(([#ce("Ag2CrO4")], [#ce("Ag^+")], [#ce("CrO4^2-")]), ([—], [0.10 M], [0]), ([—], [+2x], [+x]), ([—], [0.10 + 2x], [x]))
+ 2x is tiny next to 0.10, so drop it. The common ion still gets squared:
  $ K_"sp" = (0.10 + 2x)^2 (x) approx (0.10)^2 (x) = 0.010 x = 9.0 times 10^(-12) $

$ x = #ans[$9.0 times 10^(-10)$ M] $

That's compared with $1.3 times 10^(-4)$ M in pure water, so it's more than 100,000 times less soluble. Always check that the x you dropped really was small. Here $2x = 1.8 times 10^(-9)$ M, which is nothing next to 0.10 M.

== Lewis Acids and Bases

In Chapter 14 we used the Brønsted-Lowry definition, where everything is about moving an #ce("H^+"). The *Lewis* definition is the widest one of the 3, and it's about *electron pairs* instead:

- *Lewis acid* - any species that is capable of *accepting* a pair of electrons
- *Lewis base* - any species that is capable of *donating* a pair of electrons

When a Lewis base gives its lone pair to a Lewis acid, they form a new covalent bond where *both* electrons came from the base. That's called a *coordinate covalent bond*, and the product is called a *Lewis acid-base adduct* (or just an adduct).

- *Coordinate covalent bond* - a covalent bond where one atom supplied both electrons. Once it forms, it's the same as any other covalent bond
- *Adduct* - the single species you get when a Lewis acid and a Lewis base bond together

The classic example is boron trifluoride and ammonia, shown in @fig15-lewis. Remember from Chapter 7 that boron in #ce("BF3") only has 6 valence electrons around it (an incomplete octet), so it has an empty spot that can take a pair. Ammonia has a lone pair on its N that isn't doing anything. The N's lone pair goes into the empty spot on B, and now both atoms have an octet.

#rxn("BF3 + NH3 -> F3B-NH3")

#fig("figures/lewis-adduct.svg", [#ce("BF3") (the Lewis acid) accepts the lone pair from #ce("NH3") (the Lewis base). Both electrons in the new B−N bond came from the nitrogen, so it's a coordinate covalent bond], width: 92%) <fig15-lewis>

Notice there's no #ce("H^+") anywhere in that reaction, so it isn't a Brønsted-Lowry acid-base reaction at all. That's why the Lewis definition is wider.

==== Brønsted-Lowry Reactions Are Lewis Reactions Too

Every Brønsted-Lowry acid-base reaction is *also* a Lewis one. A bare #ce("H^+") has no electrons, so it's an electron-pair acceptor. When ammonia picks up an #ce("H^+"), the N's lone pair forms the new N−H bond:

#rxn("H^+ + NH3 -> NH4^+")

So #ce("H^+") is the Lewis acid and #ce("NH3") is the Lewis base. In the Brønsted-Lowry way of looking at it, the whole HCl or #ce("H3O^+") is "the acid". In the Lewis way, the acid is really just the #ce("H^+") part.

==== What Makes a Lewis Acid or Base

- *Lewis bases* - anything with a lone pair it can share: #ce("NH3"), #ce("H2O"), #ce("OH^-"), #ce("F^-"), #ce("Cl^-"), #ce("CN^-"). Every Brønsted-Lowry base is also a Lewis base
- *Lewis acids* - anything with room to take a pair:
  - #ce("H^+")
  - molecules with an incomplete octet, like #ce("BF3") and #ce("AlCl3")
  - molecules with a polar double bond that can shift a pair out of the way, like #ce("CO2") and #ce("SO2")
  - *metal cations*, like #ce("Ag^+"), #ce("Cu^2+") and #ce("Al^3+")

For example, #ce("CO2") is a Lewis acid when it reacts with hydroxide. The #ce("OH^-") donates a pair to the C, and one of the C=O pairs moves onto an oxygen:

#rxn("CO2(aq) + OH^-(aq) -> HCO3^-(aq)")

The metal cations are the big one for the rest of this chapter. In Chapter 14 we saw that #ce("Al^3+") in water is really #ce("Al(H2O)6^3+"). That's a Lewis acid-base adduct. Each water donates a lone pair on its O to the #ce("Al^3+"), so there are six coordinate covalent bonds holding it together.

==== Complex Ions

When a metal ion bonds to several Lewis bases like this, the result is a *complex ion*.

- *Complex ion* - a central metal ion bonded to one or more molecules or ions by coordinate covalent bonds
- *Central metal ion* - the metal in the middle. It's the Lewis acid
- *Ligand* - each molecule or ion bonded to the metal. They're the Lewis bases (#ce("NH3"), #ce("H2O"), #ce("CN^-"), #ce("OH^-"), #ce("Cl^-"), #ce("S2O3^2-"))
- *Coordination number* - how many bonds the ligands make to the metal (2 in #ce("[Ag(NH3)2]^+"), 4 in #ce("[Cu(NH3)4]^2+"), 6 in #ce("[Al(H2O)6]^3+"))

The charge of a complex ion is just the metal's charge plus the ligands' charges. #ce("NH3") is neutral, so #ce("[Ag(NH3)2]^+") keeps the +1 from #ce("Ag^+"). #ce("CN^-") is −1, so two of them on #ce("Ag^+") gives #ce("[Ag(CN)2]^-").

@fig15-complex shows silver ion picking up two ammonia ligands. Each N donates its lone pair to the #ce("Ag^+").

#rxn("Ag^+(aq) + 2NH3(aq) <=> [Ag(NH3)2]^+(aq)")

#fig("figures/complex-ion.svg", [Two ammonia ligands (Lewis bases) each donate a lone pair to #ce("Ag^+") (the Lewis acid), making the complex ion #ce("[Ag(NH3)2]^+")], width: 92%) <fig15-complex>

==== Formation Constants

Making a complex ion is an equilibrium, so it gets a K too. It's called the *formation constant*, $K_f$ (some books call it the stability constant):

$ K_f = #ce("[[Ag(NH3)2]^+]") / (#ce("[Ag^+]") #ce("[NH3]")^2) = 1.7 times 10^7 $

The reverse reaction, the complex falling apart into the metal and the ligands, has the *dissociation constant*, $K_d$. It's just the flip:

$ K_d = 1 / K_f $

Most $K_f$ values are *huge* (@tab15-kf), which means complex ions are very stable. Once a metal ion is in a solution with plenty of a good ligand, almost all of it gets tied up in the complex, and the free metal ion concentration ends up tiny.

#figure(
  table(
    columns: 4,
    align: (left, center, left, center),
    [*Complex ion*], [*$K_f$*], [*Complex ion*], [*$K_f$*],
    [#ce("[Ag(NH3)2]^+")], [$1.7 times 10^7$], [#ce("[Ni(NH3)6]^2+")], [$2.0 times 10^8$],
    [#ce("[Ag(S2O3)2]^3-")], [$4.7 times 10^13$], [#ce("[HgCl4]^2-")], [$1.1 times 10^16$],
    [#ce("[Ag(CN)2]^-")], [$1 times 10^21$], [#ce("[Zn(CN)4]^2-")], [$2.1 times 10^19$],
    [#ce("[Cu(NH3)4]^2+")], [$1.7 times 10^13$], [#ce("[Al(OH)4]^-")], [$1.1 times 10^33$],
    [#ce("[Cd(NH3)4]^2+")], [$1.3 times 10^7$], [#ce("[Fe(CN)6]^3-")], [$2 times 10^43$],
  ),
  caption: [Formation constants of some complex ions at 25 °C (from Chemistry 2e, Appendix K and Section 15.3)],
) <tab15-kf>

*Ex.* A solution starts out as 0.10 M #ce("[Ag(NH3)2]^+"). What's the concentration of free #ce("Ag^+") at equilibrium? $K_f = 1.7 times 10^7$.

*Solution*

+ We're starting with the complex, so use the dissociation (the reverse reaction):
  #rxn("[Ag(NH3)2]^+(aq) <=> Ag^+(aq) + 2NH3(aq)")
  $ K_d = 1 / K_f = 1 / (1.7 times 10^7) = 5.9 times 10^(-8) $
+ #ice(([#ce("[Ag(NH3)2]^+")], [#ce("Ag^+")], [#ce("NH3")]), ([0.10 M], [0], [0]), ([−x], [+x], [+2x]), ([0.10 − x], [x], [2x]))
+ $K_d$ is small, so $0.10 - x approx 0.10$:
  $ K_d = ((x)(2x)^2) / (0.10 - x) approx (4x^3) / 0.10 = 5.9 times 10^(-8) #h(2em) x = root(3, ((5.9 times 10^(-8))(0.10)) / 4) $

$ #ce("[Ag^+]") = x = #ans[$1.1 times 10^(-3)$ M] $

x is about 1% of 0.10, so the approximation holds. That means about 99% of the silver is still in the complex, and #ce("[NH3]") = 2x = $2.3 times 10^(-3)$ M.

When there's a lot of extra ligand around, a better strategy is to assume the complex forms *completely* first (since $K_f$ is so big), and then let a tiny bit fall back apart. It's the same idea as a buffer problem in Chapter 14, where the strong stuff reacts all the way first and then you look at the equilibrium.

*Ex.* Enough #ce("Cu(NO3)2") is dissolved in 1.0 M #ce("NH3") to make the solution 0.010 M in copper. What's the free #ce("[Cu^2+]")? $K_f$ for #ce("[Cu(NH3)4]^2+") is $1.7 times 10^13$.

*Solution*

+ #rxn("Cu^2+(aq) + 4NH3(aq) <=> [Cu(NH3)4]^2+(aq)")
  $K_f$ is enormous, so assume all 0.010 M of #ce("Cu^2+") turns into the complex. That uses up $4 times 0.010 = 0.040$ M of #ce("NH3"):
  $ #ce("[[Cu(NH3)4]^2+]") = 0.010 med "M" #h(2em) #ce("[NH3]") = 1.0 - 0.040 = 0.96 med "M" $
+ Now solve $K_f$ for the little bit of free #ce("Cu^2+") that's left:
  $ #ce("[Cu^2+]") = #ce("[[Cu(NH3)4]^2+]") / (K_f #ce("[NH3]")^4) = 0.010 / ((1.7 times 10^13)(0.96)^4) $

$ #ce("[Cu^2+]") = #ans[$6.9 times 10^(-16)$ M] $

So basically none of the copper is left as the free ion.

== Coupled Equilibria

So far every problem has had one equilibrium. But a lot of real situations have two or more going on at once, and they *share* a species. One reaction makes something and another one uses it up. These are called *coupled equilibria*.

- *Coupled equilibria* - two or more equilibria that share a reactant or product, so a shift in one causes a shift in the other

The way to think about it is Le Châtelier's principle. If a second reaction keeps *removing* a product of the first reaction, the first one keeps shifting right to replace it. That's how you can dissolve a solid that "doesn't dissolve".

==== Combining Equilibrium Constants

From Chapter 13: when you *add* reactions together, you *multiply* their K's, and when you *flip* a reaction, you take $1/K$. That's all you need to get a K for the overall coupled reaction:

$ K_"overall" = K_1 times K_2 times dots.c $

==== Dissolving in Acid

Calcium carbonate (limestone, marble, seashells, chalk) has $K_"sp" = 8.7 times 10^(-9)$, so it barely dissolves in water. But drop it in acid and it fizzes away, because the #ce("CO3^2-") it makes is a base (Chapter 14) and the #ce("H3O^+") grabs it:

#rxn("CaCO3(s) <=> Ca^2+(aq) + CO3^2-(aq)")
#rxn("CO3^2-(aq) + H3O^+(aq) <=> HCO3^-(aq) + H2O(l)")

As shown in @fig15-coupled, the second reaction eats the #ce("CO3^2-") from the first one, so the first one keeps shifting right and more solid dissolves. With enough acid, the #ce("HCO3^-") picks up another #ce("H^+") to make #ce("H2CO3"), which falls apart into #ce("CO2") and water. The #ce("CO2") bubbles out of the solution, which pulls everything even further to the right. That's the fizz.

#fig("figures/coupled.svg", [Calcium carbonate dissolving in acid. Each reaction uses up a product of the one above it, so all three keep shifting right and the solid keeps dissolving. The second and third reactions are the reverse of the ionizations of carbonic acid, so their K's are $1 \/ K_(a 2)$ and $1 \/ K_(a 1)$], width: 88%) <fig15-coupled>

Adding the first two reactions together gives the overall reaction. The second one is the reverse of the $K_(a 2)$ ionization of carbonic acid ($K_(a 2) = 4.7 times 10^(-11)$), so its K is $1 \/ K_(a 2)$:

#rxn("CaCO3(s) + H3O^+(aq) <=> Ca^2+(aq) + HCO3^-(aq) + H2O(l)")

$ K = K_"sp" times 1 / K_(a 2) = (8.7 times 10^(-9)) / (4.7 times 10^(-11)) = 1.9 times 10^2 $

So in acid, the K for dissolving goes from $10^(-9)$ up to about 190. That's the general rule: *salts of weak acids* (carbonates, hydroxides, sulfides, phosphates, fluorides) *dissolve better in acid*, because the acid removes the basic anion. Salts of strong acids, like AgCl, don't care, because #ce("Cl^-") is too weak of a base for #ce("H3O^+") to grab.

The same chemistry explains tooth decay. Tooth enamel is mostly hydroxyapatite, #ce("Ca5(PO4)3OH"). When bacteria in your mouth break down sugar, they make acids. The acid reacts with the #ce("OH^-") and #ce("PO4^3-") that the enamel releases, and the enamel slowly dissolves. Fluoride in toothpaste and tap water swaps the #ce("OH^-") for #ce("F^-") and makes fluorapatite, #ce("Ca5(PO4)3F"). #ce("F^-") is a much weaker base than #ce("OH^-"), so acid can't pull it out nearly as easily, and the enamel holds up better.

*Ex.* What's the molar solubility of #ce("Al(OH)3") ($K_"sp" = 2 times 10^(-32)$) in a buffer of 0.100 M acetic acid and 0.100 M sodium acetate? Compare it with neutral water. The p#h(0pt)K#sub[a] of acetic acid is 4.74.

*Solution*

+ Equal amounts of acid and conjugate base, so by Henderson-Hasselbalch the pH is just the p#h(0pt)K#sub[a]:
  $ "pH" = 4.74 #h(2em) "pOH" = 14.00 - 4.74 = 9.26 #h(2em) #ce("[OH^-]") = 10^(-9.26) = 5.5 times 10^(-10) med "M" $
+ The buffer holds the #ce("[OH^-]") there, so it's a known number, not 3x:
  #rxn("Al(OH)3(s) <=> Al^3+(aq) + 3OH^-(aq)")
  $ #ce("[Al^3+]") = K_"sp" / #ce("[OH^-]")^3 = (2 times 10^(-32)) / (5.5 times 10^(-10))^3 = 1.2 times 10^(-4) med "M" $

$ "molar solubility" = #ans[$1 times 10^(-4)$ M] $

$K_"sp"$ only has 1 sig fig, so that's about $1 times 10^(-4)$ M. In neutral water, #ce("[OH^-]") is $1.0 times 10^(-7)$ M (from water itself), so the solubility is only $(2 times 10^(-32)) / (1.0 times 10^(-7))^3 = 2 times 10^(-11)$ M. Dropping the pH from 7 to 4.74 made it millions of times more soluble.

==== Amphoteric Hydroxides

Some metal hydroxides dissolve in acid *and* in base. #ce("Al(OH)3") is the main example. In acid, it dissolves like we just did. In a strong base, the extra #ce("OH^-") acts as a ligand and makes a complex ion, aluminate:

#rxn("Al(OH)3(s) <=> Al^3+(aq) + 3OH^-(aq)")
#rxn("Al^3+(aq) + 4OH^-(aq) <=> [Al(OH)4]^-(aq)")

Add them up (the #ce("Al^3+") cancels, and 4 − 3 leaves one #ce("OH^-")):

#rxn("Al(OH)3(s) + OH^-(aq) <=> [Al(OH)4]^-(aq)")

$ K = K_"sp" times K_f = (2 times 10^(-32))(1.1 times 10^33) = 22 $

That K is way bigger than the $K_"sp"$ by itself, so #ce("Al(OH)3") dissolves well in a strong base like NaOH. Compounds that can react as an acid or a base like this are *amphoteric*, the same word from Chapter 14.

Put both effects on one graph and you get the shape in @fig15-amphoteric. At low pH the #ce("Al^3+") route takes over, at high pH the #ce("[Al(OH)4]^-") route takes over, and in between there's a pH where #ce("Al(OH)3") is the least soluble. That's the pH you'd want if you were trying to precipitate aluminum out of a solution, like in water treatment.

#fig("figures/amphoteric.svg", [Molar solubility of #ce("Al(OH)3") at different pH, using just the two equilibria above. The dashed lines are the #ce("Al^3+") and #ce("[Al(OH)4]^-") parts, and the solid line is their sum. Real aluminum solutions also make some in-between ions like #ce("Al(OH)^2+"), so the true curve is a bit different], width: 80%) <fig15-amphoteric>

==== Dissolving by Forming a Complex Ion

The other way to pull a solid into solution is to grab the metal ion as a complex. The solid makes the metal ion, the ligand ties it up, and the dissolving keeps shifting right. AgCl dissolves in ammonia this way, and photographers used to use sodium thiosulfate (#ce("Na2S2O3"), "hypo") to wash the leftover AgBr off of film:

#rxn("AgBr(s) <=> Ag^+(aq) + Br^-(aq)")
#rxn("Ag^+(aq) + 2S2O3^2-(aq) <=> [Ag(S2O3)2]^3-(aq)")

Added together:

#rxn("AgBr(s) + 2S2O3^2-(aq) <=> [Ag(S2O3)2]^3-(aq) + Br^-(aq)")

$ K = K_"sp" times K_f = (5.0 times 10^(-13))(4.7 times 10^13) = 23.5 $

So a $K_"sp"$ of $10^(-13)$ turns into an overall K of about 24, and the "insoluble" AgBr dissolves.

*Ex.* What mass of #ce("Na2S2O3") (158.1 g/mol) is needed to dissolve 1.00 g of AgBr (187.8 g/mol) in 1.00 L of solution?

*Solution*

+ Find how much AgBr we're dissolving:
  $ #xq("1.00", "g AgBr") times (#q("1", "mol AgBr"))/(#xq("187.8", "g AgBr")) = 5.32 times 10^(-3) "mol" $
  In 1.00 L, all of it dissolving means #ce("[[Ag(S2O3)2]^3-]") = #ce("[Br^-]") = $5.32 times 10^(-3)$ M.
+ Use the overall K to find how much free thiosulfate has to stay in solution at equilibrium (call it x):
  $ K = (#ce("[[Ag(S2O3)2]^3-]") #ce("[Br^-]")) / #ce("[S2O3^2-]")^2 #h(2em) 23.5 = (5.32 times 10^(-3))^2 / x^2 $
  $ x = sqrt((5.32 times 10^(-3))^2 / 23.5) = 1.10 times 10^(-3) med "M" $
+ The total thiosulfate is the amount tied up in the complex (2 per Ag) plus the free amount:
  $ 2(5.32 times 10^(-3)) + 1.10 times 10^(-3) = 0.0117 "mol" #ce("S2O3^2-") $
+ One #ce("S2O3^2-") per #ce("Na2S2O3"):
  $ #xq("0.0117", "mol Na2S2O3") times (#q("158.1", "g Na2S2O3"))/(#xq("1", "mol Na2S2O3")) $

$ #ans[1.86 g #ce("Na2S2O3")] $

The easy mistake here is to stop after step 1 and only count the thiosulfate in the complex. You also need some free thiosulfate left over, or the equilibrium won't sit far enough to the right.

#heading(level: 2, numbering: none)[Chapter 15 Summary] <summary15>

The equations from this chapter:

- *Solubility product* - for a solid $"M"_p "X"_q$, $K_"sp" = ["M"^(m+)]^p ["X"^(n-)]^q$ (the solid isn't in it)
- *Molar solubility* - ICE table with the ions starting at 0: $s = sqrt(K_"sp")$ for AB, $root(3, K_"sp" \/ 4)$ for #ce("AB2") (@tab15-ksp-s)
- *Gram solubility* - g/L ÷ molar mass = mol/L, then the same as above
- *Precipitation* - $Q < K_"sp"$ nothing forms, $Q = K_"sp"$ saturated, $Q > K_"sp"$ precipitate forms (dilute both solutions to the mixed volume first!)
- *Common ion* - same ICE table, but the common ion starts at its given concentration instead of 0
- *Formation constant* - $K_f = #ce("[complex]") \/ (#ce("[M]") #ce("[L]")^n)$, and $K_d = 1 \/ K_f$
- *Coupled equilibria* - add the reactions and multiply the K's: $K = K_"sp" times K_f$ for dissolving with a ligand, $K = K_"sp" \/ K_a$ for dissolving a salt of a weak acid in acid

Every $K_"sp"$ problem starts the same way: write the dissolution equation, figure out how many of each ion you get per formula unit, and remember the coefficient goes in front of x *and* in the exponent.

The things to *MEMORIZE!!!*

- *Lewis acid* - accepts an electron pair. *Lewis base* - donates an electron pair
- *Comparing solubility* - only compare $K_"sp"$ directly for the same formula type. Otherwise calculate $s$
- *Mercury(I)* - is #ce("Hg2^2+"), so #ce("Hg2Cl2") gives one #ce("Hg2^2+") and two #ce("Cl^-")
- *Selective precipitation* - the solid that needs the *lowest* concentration of the added ion comes out first (calculate it, don't just compare $K_"sp"$)
- *Acids dissolve salts of weak acids* (carbonates, hydroxides, sulfides, phosphates, fluorides), but not salts of strong acids (chlorides, bromides, iodides)
- *Amphoteric hydroxides* like #ce("Al(OH)3") dissolve in both acid and strong base
