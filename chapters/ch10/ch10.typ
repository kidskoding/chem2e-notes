#import "/template.typ": *

#show: chapter.with(10)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let shu = [J/(g·°C)]
#let cfrac(c) = $(#q(c, "J"))/(#x("g") dot #x("°C"))$
#let dHvap = $Delta H_"vap"$
#let dHfus = $Delta H_"fus"$
#let dHsub = $Delta H_"sub"$
// Justified text in narrow table cells hyphenates and stretches badly.
#show table: set par(justify: false)

= Liquids and Solids

Back in Chapter 9 we treated gas molecules like they basically ignore each other. They fly around, bump into things and keep going. That works for gases because the molecules are far apart. But squeeze them close together and cool them down, and the molecules start to *stick* to each other. That stickiness is what turns a gas into a liquid and a liquid into a solid.

So this chapter is about what holds liquids and solids together. First we look at the forces between molecules, then what those forces do to a liquid (why water beads up, why honey is slow), then how things change phase, how to read a phase diagram, and last how the particles in a solid are lined up.

The big idea for the whole chapter is that whether something is a solid, liquid or gas comes down to a fight between two things:

- *Kinetic energy* - the energy of motion. It tries to pull the particles apart, and it goes up with temperature
- *Intermolecular forces* - the attractions between particles. They try to hold the particles together

In a gas the kinetic energy wins easily. In a solid the attractions win and the particles are locked in place (they still vibrate). A liquid is in between: the particles stay touching but can slide past each other. That's why a gas fills its whole container, a liquid takes the shape of its container but keeps its volume, and a solid keeps its own shape.

== Intermolecular Forces

=== Forces between Molecules

There are two different kinds of forces, and it's really important not to mix them up:

- *Intramolecular forces* - the forces *inside* a molecule that hold its atoms together. These are the covalent bonds from Chapter 7
- *Intermolecular forces (IMFs)* - the attractions *between* separate molecules

To understand this better, let's use a concrete example: HCl. As shown in @fig10-intra, the H–Cl bond inside one molecule takes 431 kJ/mol to break. The attraction between two HCl molecules is only about 17 kJ/mol. So intermolecular forces are *way* weaker than bonds, usually only a few percent as strong.

#fig("figures/intra-inter.svg", [Intramolecular vs. intermolecular forces in HCl. The covalent bond inside a molecule (blue) is about 25 times stronger than the attraction between two molecules (orange)], width: 92%) <fig10-intra>

When you boil HCl or melt ice, you're only breaking the #strong[inter]molecular forces. The molecules stay whole. Boiling water gives you water vapor (#ce("H2O") molecules), not hydrogen and oxygen gas! This is why boiling points and melting points tell us how strong the IMFs are. Stronger IMFs mean you need more energy to pull the molecules apart, so the boiling point is higher.

All the IMFs come from the same thing: opposite charges attract. Partial positive (δ+) and partial negative (δ−) ends of molecules pull on each other. Together they're sometimes called *van der Waals forces*. There are three main types, and we'll go through them from weakest to strongest (for molecules about the same size).

=== Dispersion Forces

Every atom and molecule has dispersion forces. Even nonpolar things like #ce("He"), #ce("N2") and #ce("CH4") have them, which is the only reason they can become liquids at all.

The electrons in an atom are always moving around. Most of the time they're spread out evenly, but at any instant they might happen to be bunched up more on one side. For that split second the atom has a δ− side and a δ+ side, which we call an *instantaneous dipole*. That dipole pushes on the electrons of the atom next to it and makes it a dipole too (an *induced dipole*), and now the two attract. You can see the three steps in @fig10-disp.

#fig("figures/dispersion.svg", [How a dispersion force forms. A random lopsided moment in one atom's electron cloud (2) pushes the electrons in the next atom the same way (3), so the two attract for that instant], width: 95%) <fig10-disp>

- *Dispersion force (London dispersion force)* - the attraction between an instantaneous dipole and the dipole it induces in a neighbor
- *Polarizability* - how easily an atom or molecule's electron cloud gets pushed out of shape. Bigger electron clouds are more polarizable

Each individual dispersion attraction only lasts a moment, but it happens constantly between all the molecules. The bigger the molecule, the more electrons it has, the easier the cloud gets distorted, and the stronger the dispersion forces. This is why boiling point goes up with molar mass for nonpolar things. The halogens show it perfectly in @fig10-halogen. #ce("F2") and #ce("Cl2") are gases at room temperature, #ce("Br2") is a liquid and #ce("I2") is a solid, and they're all nonpolar, so the only difference is size.

#fig("figures/halogen-bp.svg", [Boiling points of the halogens. Bigger molecules have more electrons and stronger dispersion forces, so the boiling point goes way up from #ce("F2") to #ce("I2")], width: 80%) <fig10-halogen>

Shape matters too. Molecules that can touch along more of their surface have stronger dispersion forces. #emph[n]-pentane and neopentane both have the formula #ce("C5H12") (same molar mass, same number of electrons), but as shown in @fig10-pentane, n-pentane is long and skinny and can lie right alongside its neighbor. Neopentane is round like a ball, so two of them only touch at one spot. That's why n-pentane boils at 36.1 °C and neopentane boils at 9.5 °C.

#fig("figures/pentane.svg", [Same formula, different shape. Long n-pentane molecules touch along their whole length (orange dashes), but round neopentane molecules only touch at one point, so neopentane has weaker dispersion forces and a lower boiling point], width: 88%) <fig10-pentane>

A cool example of dispersion forces is geckos. A gecko's toes are covered with millions of tiny hairs that split into even tinier tips. Each tip gets super close to the wall, and the dispersion forces from all of them added together are strong enough to hold the gecko up, even upside down on glass.

=== Dipole-Dipole Attractions

Polar molecules (from Chapter 7) have a permanent δ+ end and δ− end. They don't need to wait for a random moment like with dispersion forces, because their dipole is always there. So polar molecules line up with the δ+ end of one next to the δ− end of the next, as shown in @fig10-dipole.

- *Dipole-dipole attraction* - the attraction between the δ+ end of one polar molecule and the δ− end of another

#fig("figures/dipole.svg", [Polar molecules in a liquid or solid line up so the δ+ end of one sits next to the δ− end of the next. Those attractions (green dashes) are the dipole-dipole forces], width: 92%) <fig10-dipole>

Polar molecules have dispersion forces *too*. Dipole-dipole forces get added on top. So if two molecules are about the same size, the polar one usually has the higher boiling point.

*Ex.* Butane (#ce("CH3CH2CH2CH3"), 58.12 g/mol) and acetone (#ce("CH3COCH3"), 58.08 g/mol) have almost the same molar mass. Which one has the higher boiling point?

*Solution*

+ Both have dispersion forces, and since they're the same size, those are about equal
+ Butane is only C and H, so it's nonpolar. Acetone has a polar C=O bond and the molecule is polar, so it also has dipole-dipole attractions
+ More IMFs means a higher boiling point, so #ans[acetone] has the higher one. (It boils at 56 °C. Butane boils at −0.5 °C, which is why a butane lighter has to be under pressure to stay a liquid.)

Be careful though. Size can beat polarity. HCl is polar and boils at −85 °C, but HI is barely polar and boils at −35 °C, because HI is so much bigger that its dispersion forces win. Dispersion forces are usually the biggest part of the total IMFs, even in polar molecules.

=== Hydrogen Bonding

Hydrogen bonds are a special, extra-strong kind of dipole-dipole attraction. They happen when H is bonded directly to N, O or F. Those three are really electronegative and small, so they pull the electrons almost completely off the H. That leaves the H as an almost bare proton with a big δ+ charge, and it gets strongly attracted to a lone pair on an N, O or F in a neighboring molecule.

- *Hydrogen bond* - the attraction between an H bonded to N, O or F and a lone pair on an N, O or F in another molecule (*MEMORIZE THIS ONE!!!* It's only N, O and F)

Water is the classic example. In @fig10-hbond, each H on one water molecule is pulled toward a lone pair on the O of another water. Each water molecule can make up to four hydrogen bonds: two using its own H's and two using its two lone pairs. A hydrogen bond is still an IMF, so it's way weaker than a real covalent bond, but it's the strongest of the three IMFs here.

#fig("figures/hbond-water.svg", [Hydrogen bonds (orange dashes) in water. The δ+ H's on the outer molecules are pulled toward the lone pairs on the δ− oxygen of the middle one, and its own H's do the same to their neighbors], width: 82%) <fig10-hbond>

You can see how big a deal hydrogen bonding is in @fig10-hydride, which plots the boiling points of the hydrogen compounds of groups 14 through 17. Going down a group, the boiling point normally goes up because the molecules get bigger (more dispersion forces). Group 14 (#ce("CH4"), #ce("SiH4")...) follows that trend all the way. But #ce("H2O"), #ce("HF") and #ce("NH3") at the top of their groups are way higher than they should be. If water followed the trend it would boil somewhere around −80 °C and there would be no liquid water on Earth. Hydrogen bonding is the only reason it boils at 100 °C!

#fig("figures/hydride-bp.svg", [Boiling points of the simple hydrogen compounds of groups 14 to 17. #ce("H2O"), #ce("HF") and #ce("NH3") break the trend because of hydrogen bonding (orange box). #ce("CH4") can't hydrogen bond, so it sits at the bottom like it should], width: 85%) <fig10-hydride>

*Ex.* Ethanol (#ce("CH3CH2OH")) and dimethyl ether (#ce("CH3OCH3")) both have the formula #ce("C2H6O"). Ethanol boils at 78 °C and dimethyl ether boils at −24 °C. Why are they so different?

*Solution*

+ Same formula means same molar mass and the same number of electrons, so their dispersion forces are about the same
+ Both are polar, so both have dipole-dipole attractions
+ Ethanol has an H bonded directly to O (the O–H at the end). Dimethyl ether's O is in the middle and all its H's are on carbons, so it *can't* make hydrogen bonds with itself
+ So the difference is #ans[hydrogen bonding in ethanol]

Hydrogen bonds matter a lot in biology too. The two strands of DNA are held together by hydrogen bonds between the base pairs (A with T, G with C). They're strong enough to keep the strands together, but weak enough that the cell can unzip them to copy the DNA.

To figure out which IMFs a substance has, go through these questions in order:

+ Every molecule has *dispersion forces*. Bigger molecule, stronger dispersion
+ Is the molecule polar? If yes, it also has *dipole-dipole* attractions
+ Is there an H bonded directly to N, O or F? If yes, it also has *hydrogen bonding*

All three are summed up in @tab10-imf.

#figure(
  table(
    columns: (auto, 1fr, 1fr, auto),
    align: (left, left, left, left),
    [*Force*], [*Who has it*], [*How strong*], [*Examples*],
    [dispersion], [every atom and molecule], [weakest for small molecules, grows with size and surface area], [#ce("CH4"), #ce("I2"), He],
    [dipole-dipole], [polar molecules], [adds on top of dispersion], [HCl, acetone],
    [hydrogen bonding], [H bonded to N, O or F], [strongest of the three], [#ce("H2O"), #ce("NH3"), HF],
  ),
  caption: [The three types of intermolecular forces. A molecule can have more than one, and every molecule has dispersion forces],
) <tab10-imf>

== Properties of Liquids

Now let's see what IMFs actually do to a liquid. Honey pours slowly, water beads up on a waxed car, and water climbs up a thin glass tube. All of these come from the same intermolecular forces.

==== Viscosity

The *viscosity* of a liquid is how much it resists flowing. Honey and motor oil have high viscosities (they're "thick") and water and gasoline have low viscosities. Two things make a liquid more viscous:

- *Stronger IMFs* - the molecules hold onto each other more, so it's harder for them to slide past each other
- *Long, tangly molecules* - long molecules like the ones in oil get tangled up with each other

Viscosity goes *down* when you heat a liquid. The molecules have more kinetic energy so they break away from each other more easily. That's why warm syrup pours so much faster than cold syrup. Some viscosities are listed in @tab10-liquids. Ethylene glycol (antifreeze) is almost 20 times more viscous than water, because each molecule has *two* O–H groups to hydrogen bond with.

==== Surface Tension

The *surface tension* of a liquid is the energy it takes to increase its surface area. It comes from the molecules at the surface being pulled differently than the ones inside. As shown in @fig10-surface, a molecule inside the liquid gets pulled equally in every direction, so it all cancels out. A molecule on the surface has nothing pulling it up from above, so it gets a net pull *inward*. That makes the surface act kind of like a stretched skin, and the liquid tries to have as little surface as possible.

#fig("figures/surface-tension.svg", [Why surface tension happens. A molecule inside the liquid (green) is pulled equally in every direction, but a molecule at the surface (orange) is only pulled down and sideways, so the surface gets pulled inward], width: 85%) <fig10-surface>

Surface tension is why water forms round drops (a sphere has the least surface for its volume), why a paper clip can float on water if you lay it down gently, and why some bugs can walk on water. Stronger IMFs mean a higher surface tension. Water's is really high for a small molecule because of hydrogen bonding, and mercury's is huge because of the metallic bonding between its atoms (@tab10-liquids).

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, center, center, left),
    [*Liquid*], [*Viscosity (mPa·s)*], [*Surface tension (mN/m)*], [*Main IMFs*],
    [water], [0.890], [71.99], [hydrogen bonding],
    [ethanol], [1.074], [21.97], [hydrogen bonding (one O–H)],
    [ethylene glycol], [16.1], [47.99], [hydrogen bonding (two O–H)],
    [octane], [0.508], [21.14], [dispersion only],
    [mercury], [1.526], [458.48], [metallic bonding],
  ),
  caption: [Viscosity and surface tension of some liquids at 25 °C. Stronger attractions between the particles usually mean bigger numbers for both],
) <tab10-liquids>

==== Cohesive and Adhesive Forces

There are two kinds of attractions going on when a liquid touches something else:

- *Cohesive forces* - attractions between molecules of the *same* substance (water to water)
- *Adhesive forces* - attractions between *different* substances (water to glass)

Which one wins decides what happens when the liquid touches a surface. Water has strong adhesive forces with glass (glass is full of polar O atoms that water can hydrogen bond to). So water spreads out on clean glass and climbs up the sides of a glass tube, making a *concave meniscus* that curves up at the edges. Mercury's cohesive forces are way stronger than its attraction to glass, so it pulls itself into a ball and makes a *convex meniscus* that bulges up in the middle. Both are shown in @fig10-meniscus.

#fig("figures/meniscus.svg", [The meniscus in a glass tube. Water's attraction to glass beats its attraction to itself, so it curves up at the edges. Mercury's attraction to itself wins, so it bulges up in the middle], width: 82%) <fig10-meniscus>

==== Capillary Action

When the tube is really thin, the adhesive forces can pull the water a long way up the tube. This is called *capillary action*. It's how paper towels soak up spills and how water gets from the roots of a plant up to its leaves. The height the liquid climbs is

$ h = (2 T cos theta)/(r rho g) $

where T is the surface tension, θ is the angle the liquid makes with the glass (about 0° for water on clean glass, so $cos theta = 1$), r is the radius of the tube, ρ is the density of the liquid and g is 9.8 m/s#super[2]. The skinnier the tube (smaller r), the higher the liquid goes.

*Ex.* How high will water at 25 °C climb in a glass tube with a radius of 0.10 mm? Take the density of water as 1000 kg/m#super[3].

*Solution*

+ Get everything in SI units: T = 71.99 mN/m = 0.07199 N/m, r = 0.10 mm = $1.0 times 10^(-4)$ m, and θ = 0° so $cos theta = 1$
+ A newton is $"kg" dot "m"\/"s"^2$, so the units cancel down to meters:
  $ h = (2 (0.07199 "N/m")(1))/((1.0 times 10^(-4) thin "m")(1000 thin "kg/m"^3)(9.8 "m/s"^2)) = 0.147 "m" $
+ That's #ans[14.7 cm], which is pretty far for such a skinny tube

== Phase Transitions

=== Vaporization and Condensation

If you leave a glass of water out, it slowly disappears. The molecules at the surface that happen to be moving fast enough break away from their neighbors and become gas. This is *vaporization* (or *evaporation*). The opposite, gas turning back into liquid, is *condensation*.

Now let's put some water in a flask and seal it, like in @fig10-vpeq. At first, molecules only leave the liquid. But the vapor molecules build up, and some of them hit the liquid surface and get stuck again (condense). The more vapor there is, the faster it condenses. Eventually condensation catches up to evaporation, and from then on the amount of vapor stays the same.

#fig("figures/vp-equilibrium.svg", [Vapor pressure in a sealed flask. At first only evaporation happens (up arrows). As vapor builds up, condensation (down arrows) speeds up until the two rates are equal and the vapor pressure stops changing], width: 95%) <fig10-vpeq>

- *Dynamic equilibrium* - when two opposite processes happen at the same rate, so nothing seems to change even though both are still going on
- *Vapor pressure* - the pressure of the vapor when it's in dynamic equilibrium with its liquid (sealed container). Water's is 23.8 torr at 25 °C

The vapor pressure depends on the IMFs and the temperature, *not* on how much liquid there is. Weak IMFs make it easy for molecules to escape, so the vapor pressure is high. These liquids evaporate fast and are called *volatile* (like nail polish remover or gasoline).

Raising the temperature raises the vapor pressure. To see why, look at @fig10-ke. At any temperature the molecules have a spread of kinetic energies, and only the ones past the dashed line have enough energy to escape the liquid. At a higher temperature the whole curve shifts right, and *way* more molecules are past the line (the shaded part). So more molecules escape and the vapor pressure goes up, and it goes up fast, not in a straight line.

#fig("figures/ke-dist.svg", [Kinetic energies of the molecules in a liquid at two temperatures. Only molecules to the right of the dashed line can escape. At the higher temperature that shaded part is a lot bigger], width: 85%) <fig10-ke>

=== Boiling Points

When you heat a liquid in an open pot, its vapor pressure keeps going up. When the vapor pressure gets as high as the air pressure pushing down on the liquid, bubbles of vapor can form inside the liquid instead of only at the surface. That's boiling.

- *Boiling point* - the temperature where the vapor pressure equals the pressure above the liquid
- *Normal boiling point* - the boiling point when that pressure is exactly 1 atm (760 torr)

You can read normal boiling points right off a vapor pressure curve. In @fig10-vpcurves, follow each curve until it hits the 760 torr line. Diethyl ether boils at 34.6 °C (weak IMFs), ethanol at 78.4 °C, water at 100 °C and ethylene glycol way up at 197.3 °C (two O–H groups). The stronger the IMFs, the further right the curve sits.

#fig("figures/vp-curves.svg", [Vapor pressure curves. Each liquid boils where its curve crosses 760 torr (1 atm). Stronger IMFs push the curve to the right and give a higher boiling point], width: 90%) <fig10-vpcurves>

The boiling point changes if the pressure changes. Up in the mountains the air pressure is lower, so water boils below 100 °C and food takes longer to cook. A pressure cooker does the opposite. It traps the steam, raises the pressure, and the water boils hotter (around 120 °C), so food cooks faster.

The curves in @fig10-vpcurves aren't straight, but there's a trick that makes them straight. The vapor pressure goes up *exponentially* with temperature:

$ P = A e^(-dHvap \/ R T) $

Take the natural log of both sides and you get the *Clausius-Clapeyron equation*:

$ ln P = -(dHvap)/(R T) + ln A $

This is a straight line, $y = m x + b$, if you plot ln P against 1/T. The slope is $-dHvap \/ R$. Usually we don't have A, so we use the two-point version, which compares the vapor pressure at two temperatures:

$ ln(P_2/P_1) = (dHvap)/R (1/T_1 - 1/T_2) $

T has to be in *kelvin* and R is 8.314 J/(mol·K), so $dHvap$ comes out in J/mol. P can be in any unit as long as both are the same, since they divide.

*Ex.* The vapor pressure of water is 23.8 torr at 25.0 °C and 92.5 torr at 50.0 °C. Find $dHvap$ for water.

*Solution*

+ Change to kelvin: $T_1$ = 298.15 K and $T_2$ = 323.15 K
+ Solve the two-point equation for $dHvap$:
  $ dHvap = (R ln(P_2 \/ P_1))/(1\/T_1 - 1\/T_2) = ((8.314 "J/mol·K") ln(92.5 \/ 23.8))/(1\/298.15 "K" - 1\/323.15 "K") $
+ ln(92.5/23.8) = 1.3575, and 1/298.15 − 1/323.15 = $2.5948 times 10^(-4)$ K#super[−1], so
  $ dHvap = ((8.314)(1.3575))/(2.5948 times 10^(-4)) = #q("43,500", "J/mol") = #ans[43.5 kJ/mol] $

*Ex.* Water boils at 100.0 °C at 1.000 atm and its $dHvap$ is 40.7 kJ/mol. At what temperature does it boil in a mountain town where the air pressure is 0.800 atm?

*Solution*

+ Point 1 is the normal boiling point: $P_1$ = 1.000 atm, $T_1$ = 373.15 K. Point 2 is $P_2$ = 0.800 atm and $T_2$ is what we want. $dHvap$ = 40,700 J/mol
+ Solve the equation for $1\/T_2$:
  $ 1/T_2 = 1/T_1 - R/(dHvap) ln(P_2/P_1) = 1/(373.15 "K") - (8.314)/(40700) ln(0.800) $
+ $1\/373.15 = 0.0026799$ and $(8.314 \/ 40700)(-0.2231) = -4.56 times 10^(-5)$, so $1\/T_2 = 0.0026799 + 0.0000456 = 0.0027255$ K#super[−1]
+ Flip it: $T_2$ = 366.9 K, which is #ans[93.8 °C]

That's why pasta takes longer up in the mountains. The water is boiling, but it's only about 94 °C.

=== Enthalpy of Vaporization

Vaporizing a liquid always takes in heat, because you have to pull the molecules away from each other against their IMFs. Condensing gives the same amount of heat back out.

- *Enthalpy of vaporization ($dHvap$)* - the heat needed to vaporize 1 mole of a liquid. It's always positive (endothermic)
- Condensation is the reverse, so $Delta H_"condensation" = -dHvap$ (exothermic)

For water, $dHvap$ = 40.7 kJ/mol at its boiling point and 44.0 kJ/mol at 25 °C. (It takes a little more at lower temperatures because the molecules are moving slower and the IMFs hold on tighter.) Stronger IMFs mean a bigger $dHvap$. Compare diethyl ether's 26.5 kJ/mol with water's 40.7 kJ/mol.

This is how sweating cools you off. Sweat evaporating from your skin needs heat, and it takes that heat from your body. It's also why a steam burn is worse than a burn from boiling water. The steam gives off its whole $dHvap$ when it condenses on your skin, *on top of* the heat it gives off cooling down.

*Ex.* How much heat does your body lose when 10.0 g of sweat (water) evaporates from your skin? At body temperature (37 °C), $dHvap$ of water is 43.46 kJ/mol.

*Solution*

+ Grams to moles to kJ, using $dHvap$ like a conversion factor:
  $ #xq("10.0", "g H2O") times (#q("1", "mol H2O"))/(#xq("18.02", "g H2O")) times (#q("43.46", "kJ"))/(#xq("1", "mol H2O")) = #ans[24.1 kJ] $

=== Melting and Freezing

When you heat a solid, its particles vibrate harder and harder until they shake loose from their fixed spots and the solid melts.

- *Melting (fusion)* - solid to liquid. The temperature where it happens is the *melting point*
- *Freezing* - liquid to solid. It happens at the same temperature (melting point = freezing point)
- *Enthalpy of fusion ($dHfus$)* - the heat needed to melt 1 mole of a solid. For water it's 6.01 kJ/mol

Notice that $dHfus$ for water (6.01 kJ/mol) is way smaller than $dHvap$ (40.7 kJ/mol). Melting only loosens the IMFs so the molecules can slide around, but they're still touching. Vaporizing pulls them completely apart, which takes a lot more energy. While a solid is melting, its temperature stays at the melting point the whole time. All the heat goes into loosening the IMFs, not into making the particles move faster. A glass of ice water stays at 0 °C until the last bit of ice is gone.

=== Sublimation and Deposition

Some solids skip the liquid phase completely and go straight to a gas.

- *Sublimation* - solid straight to gas. Dry ice (solid #ce("CO2")), iodine crystals and mothballs all do this at room temperature. Freezer burn is ice in the food subliming away
- *Deposition* - gas straight to solid. Frost forming on a cold window is water vapor depositing as ice
- *Enthalpy of sublimation ($dHsub$)* - the heat needed to sublime 1 mole of a solid

Going straight from solid to gas is the same as melting and then vaporizing, and enthalpy is a state function (Chapter 5), so

$ dHsub = dHfus + dHvap $

All six phase changes are shown in @fig10-phase. The ones that go *up* in energy (melting, vaporization, sublimation) are endothermic because they pull particles apart. The ones going the other way (freezing, condensation, deposition) are exothermic and give the same amount of heat back out.

#fig("figures/phase-changes.svg", [The six phase changes. Red arrows take heat in (endothermic) and blue arrows give heat out (exothermic). Each blue arrow is the reverse of a red one], width: 80%) <fig10-phase>

=== Heating and Cooling Curves

A *heating curve* shows what happens to the temperature of a substance as you keep adding heat. @fig10-heating is the heating curve for 1 mole of water starting as ice at −20 °C. It has five parts:

+ The ice warms up from −20 °C to 0 °C
+ The ice melts at 0 °C. This is *flat*, because the heat is going into melting and not into raising the temperature
+ The liquid water warms up from 0 °C to 100 °C
+ The water boils at 100 °C. Flat again, and this part is *way* longer, because $dHvap$ is so much bigger than $dHfus$
+ The steam warms up past 100 °C

#fig("figures/heating-curve.svg", [Heating curve for 1 mol of water. On the slanted parts the temperature goes up (use $q = m c Delta T$). On the flat parts the phase is changing (use $q = n Delta H$). Boiling takes by far the most heat], width: 90%) <fig10-heating>

So to find the total heat, break the trip up into steps and add them up. The slanted parts use $q = m c Delta T$ from Chapter 5 with the specific heat of that phase (ice 2.09, water 4.184, steam 1.84 #shu). The flat parts use $q = n Delta H$. A *cooling curve* is the same thing backwards, with all the signs flipped.

*Ex.* How much heat does it take to turn 25.0 g of ice at −10.0 °C into steam at 100.0 °C? Use 2.09 #shu for ice, 4.184 #shu for liquid water, $dHfus$ = 6.01 kJ/mol and $dHvap$ = 40.67 kJ/mol.

*Solution*

+ Warm the ice from −10.0 °C to 0.0 °C ($Delta T$ = 10.0 °C):
  $ q_1 = #xq("25.0", "g") times #cfrac("2.09") times #xq("10.0", "°C") = #q("523", "J") = #q("0.523", "kJ") $
+ Melt the ice at 0 °C:
  $ q_2 = #xq("25.0", "g") times (#q("1", "mol"))/(#xq("18.02", "g")) times (#q("6.01", "kJ"))/(#xq("1", "mol")) = #q("8.34", "kJ") $
+ Warm the water from 0.0 °C to 100.0 °C:
  $ q_3 = #xq("25.0", "g") times #cfrac("4.184") times #xq("100.0", "°C") = #q("10,460", "J") = #q("10.46", "kJ") $
+ Boil the water at 100 °C:
  $ q_4 = #xq("25.0", "g") times (#q("1", "mol"))/(#xq("18.02", "g")) times (#q("40.67", "kJ"))/(#xq("1", "mol")) = #q("56.42", "kJ") $
+ Add them all up:
  $ q = 0.523 + 8.34 + 10.46 + 56.42 = #ans[75.7 kJ] $

Boiling alone was 56.4 of the 75.7 kJ, about three quarters of the whole thing. That matches the long flat part in @fig10-heating.

== Phase Diagrams

A *phase diagram* shows which phase a substance is in at any temperature and pressure. Pressure goes up the side and temperature goes across the bottom. @fig10-waterpd is the phase diagram for water.

#fig("figures/water-pd.svg", [Phase diagram of water (not to scale). The lines are where two phases are in equilibrium. Water's solid-liquid line slants to the left, which almost nothing else does], width: 82%) <fig10-waterpd>

Here's how to read it:

- *The regions* - each open area is one phase: solid (ice), liquid or gas
- *The lines* - on a line, the two phases on either side are in equilibrium. The line between liquid and gas is the vapor pressure curve from @fig10-vpcurves
- *Normal melting and boiling points* - where the 1 atm line crosses the solid-liquid and liquid-gas lines (0 °C and 100 °C for water)
- *Triple point* - the one temperature and pressure where all three phases are in equilibrium at the same time. For water it's 0.01 °C and 0.00604 atm
- *Critical point* - where the liquid-gas line ends. For water it's 374 °C and 218 atm. Past this point there's no difference between liquid and gas anymore

Water's diagram is weird in one way. Its solid-liquid line slants slightly to the *left*. That's because ice is *less* dense than liquid water (the hydrogen bonds hold the molecules in an open honeycomb, which is why ice floats). So if you squeeze ice hard enough, it melts, since the liquid takes up less room. For almost every other substance the line slants to the right, because the solid is denser.

*Ex.* Use @fig10-waterpd to answer these.

+ What phase is water in at −10 °C and 1 atm? #h(0.5em) It's left of the solid-liquid line, so #ans[solid]
+ What phase is water in at 150 °C and 1 atm? #h(0.5em) It's right of the liquid-gas line, so #ans[gas]
+ A piece of ice at −10 °C is kept at 0.0040 atm and slowly warmed up. What happens? #h(0.5em) 0.0040 atm is *below* the triple point pressure (0.00604 atm), so the 0.0040 atm line goes straight from the solid region into the gas region. The ice #ans[sublimes] and never melts. This is how freeze-drying works

The phase diagram for carbon dioxide is in @fig10-co2pd. It looks like a normal substance: the solid-liquid line slants to the right. The big difference from water is that its triple point is at 5.11 atm, which is *above* 1 atm. That means liquid #ce("CO2") can't exist at 1 atm at all. At normal pressure, solid #ce("CO2") (dry ice) sublimes straight into gas at −78.5 °C, which is why dry ice makes "smoke" and never leaves a puddle. You only get liquid #ce("CO2") under high pressure, like inside a #ce("CO2") fire extinguisher.

#fig("figures/co2-pd.svg", [Phase diagram of carbon dioxide (not to scale). The triple point is above 1 atm, so at normal pressure dry ice sublimes at −78.5 °C instead of melting], width: 82%) <fig10-co2pd>

=== Supercritical Fluids

Above the critical temperature, no amount of pressure can turn a gas into a liquid. The molecules are moving too fast for the IMFs to hold them together. Above both the critical temperature *and* the critical pressure (the shaded corner in @fig10-waterpd and @fig10-co2pd), the substance is a *supercritical fluid*. It's dense like a liquid but flows and fills its container like a gas.

#ce("CO2") has a pretty easy critical point to reach (31.1 °C and 73 atm), so supercritical #ce("CO2") is used a lot. The big example is decaffeinating coffee. Supercritical #ce("CO2") gets pushed through the coffee beans and dissolves the caffeine out. Then the pressure is lowered, the #ce("CO2") turns into a gas and leaves, and there's no toxic solvent left behind in the coffee.

== The Solid State of Matter

In a solid, the particles are locked in place and can only vibrate. Solids come in two main kinds, based on how their particles are arranged:

- *Crystalline solid* - the particles are in a regular pattern that repeats over and over through the whole solid. Salt, sugar, quartz, ice and metals
- *Amorphous solid* - the particles have no long-range order (they're kind of jumbled like a frozen liquid). Glass, rubber and most plastics

The difference is easy to see in @fig10-crystal. Quartz and glass are both made of Si and O atoms, and each Si is bonded to O's in both. The difference is that in quartz the pattern repeats perfectly, and in glass it's all jumbled.

#fig("figures/crystal-amorphous.svg", [Crystalline quartz vs. amorphous glass. Both are made of silicon (tan) and oxygen (red). In quartz the same ring pattern repeats everywhere, and in glass there's no repeating pattern], width: 92%) <fig10-crystal>

Crystalline solids are sorted into four types by what the particles are and what holds them together. The four types are drawn side by side in @fig10-solids.

#fig("figures/solid-types.svg", [The four types of crystalline solids. Ionic solids are + and − ions, metals are cations in a sea of electrons, covalent network solids are atoms all bonded together, and molecular solids are separate molecules held by IMFs], width: 92%) <fig10-solids>

=== Ionic Solids

*Ionic solids* are made of positive and negative ions held together by the strong attraction between opposite charges (top left in @fig10-solids). NaCl is the classic example. Because those attractions are strong, ionic solids have high melting points, and they're hard but *brittle*. If you hit one, a layer of ions shifts over, + ends up next to + and − next to −, they repel, and the crystal cracks. They don't conduct electricity as solids because the ions can't move, but they do when melted or dissolved in water, because then the ions can move around.

=== Metallic Solids

*Metallic solids* are made of metal atoms. Each atom gives up its valence electrons to a "sea" of electrons that moves freely around the whole solid, and the positive metal ions are held together by that sea (top right in @fig10-solids). The free electrons are why metals conduct heat and electricity so well and why they're shiny. Metals are *malleable* (can be hammered flat) and *ductile* (can be pulled into wires), because the ions can slide past each other and the electron sea just goes with them. Melting points vary a ton: mercury is a liquid at room temperature and tungsten melts at 3422 °C.

=== Covalent Network Solid

A *covalent network solid* is one giant molecule. Every atom is covalently bonded to its neighbors all the way through the whole crystal (bottom left in @fig10-solids). To melt it you have to break actual covalent bonds, not just IMFs, so these are super hard and have really high melting points. Diamond is carbon with each C bonded to four other C's, and it's the hardest natural substance. Quartz (#ce("SiO2")) is another one. Most don't conduct electricity, since all the electrons are stuck in bonds. Graphite is the exception: it's carbon in flat sheets, and each sheet has electrons that can move along it.

=== Molecular Solid

A *molecular solid* is made of separate molecules held together by IMFs (bottom right in @fig10-solids). Ice, dry ice, iodine and sugar are examples. Since IMFs are so much weaker than real bonds, molecular solids are usually soft and have low melting points. They don't conduct electricity because there are no charges that can move.

=== Properties of Solids

A crystalline solid has a *sharp* melting point. Every particle sits in the same kind of spot held by the same forces, so they all break loose at the same temperature. An amorphous solid doesn't. Its particles are held in all different ways, so it softens gradually over a range of temperatures. That's why glass can be bent and blown when it's hot.

The properties of the four types are compared in @tab10-solids. If you know how a solid acts, you can usually figure out which type it is.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1.8fr, auto),
    align: (left, left, left, left, left),
    [*Type*], [*Particles*], [*Held together by*], [*Properties*], [*Examples*],
    [ionic], [cations and anions], [ionic attractions], [hard, brittle, high melting point, conducts only when melted or dissolved], [NaCl, #ce("Al2O3")],
    [metallic], [metal ions in a sea of electrons], [metallic bonding], [shiny, malleable, ductile, conducts as a solid, melting point varies], [Cu, Fe, Hg],
    [covalent network], [atoms], [covalent bonds], [very hard, very high melting point, usually doesn't conduct], [diamond, #ce("SiO2")],
    [molecular], [molecules], [IMFs], [soft, low melting point, doesn't conduct], [ice, #ce("I2"), dry ice],
  ),
  caption: [The four types of crystalline solids and their properties],
) <tab10-solids>

*Ex.* Classify each solid as ionic, metallic, covalent network or molecular.

+ A white solid that melts at 801 °C. It doesn't conduct as a solid, but its water solution does. #h(0.5em) Conducts only when dissolved, so it's #ans[ionic] (this is NaCl)
+ A dark solid that melts at 114 °C and doesn't conduct at all. #h(0.5em) Low melting point and no conducting, so it's #ans[molecular] (this is #ce("I2"))
+ A shiny solid that can be bent and conducts electricity. #h(0.5em) Shiny, bends and conducts as a solid, so it's #ans[metallic]
+ A very hard solid that melts at 1713 °C and doesn't conduct. #h(0.5em) Super high melting point with no conducting, so it's #ans[covalent network] (this is quartz, #ce("SiO2"))

=== Crystal Defects

Real crystals are never perfect. There are always some mistakes in the pattern, called *defects*, and the three main kinds are in @fig10-defects:

- *Vacancy* - a spot that should have a particle in it is empty
- *Interstitial* - an extra particle is squeezed into a space between the normal spots
- *Substitutional impurity* - a different kind of atom took one of the normal spots

#fig("figures/defects.svg", [The three kinds of crystal defects. A missing atom (vacancy), an extra atom squeezed between the others (interstitial), and a different atom in a normal spot (substitutional)], width: 92%) <fig10-defects>

Defects aren't always bad. A lot of useful materials are made by adding them on purpose. Steel is iron with small carbon atoms squeezed into the interstitial spaces, which makes it way stronger than pure iron. Computer chips are silicon with a tiny bit of boron or phosphorus substituted in (this is called *doping*), which changes how well it conducts.

== Lattice Structures in Crystalline Solids

=== The Structures of Metals

Since the pattern in a crystal repeats, we only need to describe one small piece of it. The *unit cell* is the smallest piece of the crystal that, if you stacked copies of it in every direction like boxes, would build the whole crystal. The whole repeating 3D pattern of points is called the *lattice*.

Most metals crystallize in one of three cubic unit cells, shown in @fig10-cubic:

- *Simple cubic* - one atom at each corner of a cube. Only polonium does this
- *Body-centered cubic (BCC)* - one atom at each corner plus one in the very center. Iron, sodium, chromium and tungsten
- *Face-centered cubic (FCC)* - one atom at each corner plus one in the center of each of the six faces. Aluminum, copper, silver, gold and nickel

#fig("figures/cubic-cells.svg", [The three cubic unit cells. Body-centered adds an atom in the middle (orange) and face-centered adds one in the middle of each face (green)], width: 95%) <fig10-cubic>

- *Coordination number* - the number of nearest neighbors each atom touches. It's 6 for simple cubic, 8 for BCC and 12 for FCC

The more neighbors, the more tightly the atoms are packed. The best you can possibly do with spheres is a coordination number of 12, and there are two ways to get it. Picture a layer of marbles packed as tight as they'll go (call it layer A). The next layer (B) sits in the dips of layer A. For the third layer there are two choices. It can sit right above layer A, giving an ABAB... pattern called *hexagonal closest packing (hcp)*, which magnesium, zinc and titanium have. Or it can sit over the dips that weren't used yet (C), giving an ABCABC... pattern called *cubic closest packing (ccp)*. Cubic closest packing is exactly the same thing as the FCC unit cell, just looked at from a different angle. Both hcp and ccp fill 74% of the space with atoms.

=== Unit Cells of Metals

To count how many atoms are actually in one unit cell, remember that the cells are stacked against each other, so a lot of the atoms are shared:

- *Corner atom* - shared by 8 cells, so it counts as 1/8
- *Edge atom* - shared by 4 cells, so it counts as 1/4
- *Face atom* - shared by 2 cells, so it counts as 1/2
- *Body (center) atom* - all inside one cell, so it counts as 1

A cube has 8 corners and 6 faces, so:

- *Simple cubic* - $8 (1\/8) = 1$ atom per cell
- *BCC* - $8 (1\/8) + 1 = 2$ atoms per cell
- *FCC* - $8 (1\/8) + 6 (1\/2) = 4$ atoms per cell

The atoms touch each other along different lines in each cell, and that's what links the edge length a of the cell to the radius r of the atom. As shown in @fig10-edge, in simple cubic they touch along an edge, so $a = 2r$. In BCC they touch along the *body diagonal* (corner, center atom, opposite corner), which is $a sqrt(3)$ long and crosses four radii, so $4r = a sqrt(3)$. In FCC they touch along a *face diagonal*, which is $a sqrt(2)$ long, so $4r = a sqrt(2)$. Everything is summed up in @tab10-cells.

#fig("figures/edge-radius.svg", [Where the atoms touch in each cubic cell. This is what connects the edge length a to the atomic radius r], width: 95%) <fig10-edge>

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    align: (left, center, center, center, center),
    [*Unit cell*], [*Atoms per cell*], [*Coordination number*], [*Edge vs. radius*], [*Space filled*],
    [simple cubic], [1], [6], [$a = 2r$], [52%],
    [body-centered cubic], [2], [8], [$4r = a sqrt(3)$], [68%],
    [face-centered cubic], [4], [12], [$4r = a sqrt(2)$], [74%],
  ),
  caption: [The three cubic unit cells. More neighbors means the atoms are packed tighter and more of the space is filled],
) <tab10-cells>

With the unit cell, we can calculate the density of a metal. One unit cell has the same density as the whole crystal, so

$ d = "mass of atoms in one cell" / "volume of one cell" = ("atoms per cell" times "molar mass" \/ N_A)/a^3 $

*Ex.* Nickel has an FCC unit cell and its atomic radius is 124.6 pm. Find the edge length of the unit cell and the density of nickel.

*Solution*

+ FCC atoms touch along the face diagonal, so $4r = a sqrt(2)$:
  $ a = (4r)/sqrt(2) = (4 (124.6 "pm"))/sqrt(2) = 352.4 "pm" $
+ Change to cm and cube it to get the volume (1 pm = $10^(-10)$ cm):
  $ #xq("352.4", "pm") times (#q($10^(-10)$, "cm"))/(#xq("1", "pm")) = 3.524 times 10^(-8) thin "cm" #h(2em) V = (3.524 times 10^(-8) thin "cm")^3 = 4.376 times 10^(-23) thin "cm"^3 $
+ FCC has 4 atoms per cell. Find their mass:
  $ #xq("4", "atoms") times (#q("1", "mol"))/(#xq($6.022 times 10^23$, "atoms")) times (#q("58.69", "g"))/(#xq("1", "mol")) = 3.898 times 10^(-22) thin "g" $
+ Density is mass over volume:
  $ d = (3.898 times 10^(-22) thin "g")/(4.376 times 10^(-23) thin "cm"^3) = #ans[8.91 g/cm#super[3]] $

The measured density of nickel is 8.90 g/cm#super[3], so this works really well.

We can also go backwards, from the density to the size of the atom.

*Ex.* Tungsten has a BCC unit cell and a density of 19.25 g/cm#super[3]. Find the edge length of the unit cell and the atomic radius of tungsten.

*Solution*

+ BCC has 2 atoms per cell:
  $ #xq("2", "atoms") times (#q("1", "mol"))/(#xq($6.022 times 10^23$, "atoms")) times (#q("183.84", "g"))/(#xq("1", "mol")) = 6.106 times 10^(-22) thin "g" $
+ Volume is mass over density:
  $ V = (6.106 times 10^(-22) #x("g"))/(19.25 #x("g") \/ "cm"^3) = 3.172 times 10^(-23) thin "cm"^3 $
+ Take the cube root for the edge length and change to pm:
  $ a = root(3, 3.172 times 10^(-23) thin "cm"^3) = 3.165 times 10^(-8) thin "cm" = #ans[316.5 pm] $
+ BCC atoms touch along the body diagonal, so $4r = a sqrt(3)$:
  $ r = (a sqrt(3))/4 = ((316.5 "pm") sqrt(3))/4 = #ans[137.1 pm] $

=== The Structures of Ionic Crystals

Ionic crystals are a little more complicated because there are two kinds of ions, and they're usually different sizes. The anions are usually bigger, so the way to think about it is that the anions pack together in one of the arrangements from the metals (simple cubic, FCC or hcp), and the smaller cations fit into the gaps between them, called *holes*. There are three kinds of holes:

- *Cubic hole* - in the middle of a cube of 8 anions (the biggest hole)
- *Octahedral hole* - surrounded by 6 anions
- *Tetrahedral hole* - surrounded by 4 anions (the smallest hole)

Which hole the cation goes in depends on how big it is compared to the anion, the *radius ratio* $r_"cation" \/ r_"anion"$. A cation wants a hole that's big enough to fit it but not so big that it rattles around. Roughly, a ratio of 0.73 or more fits a cubic hole (like CsCl), 0.41 to 0.73 fits an octahedral hole (like NaCl), and 0.22 to 0.41 fits a tetrahedral hole (like zinc sulfide, ZnS).

=== Unit Cells of Ionic Compounds

The unit cell has to have the same ratio of ions as the formula, because the whole crystal is just copies of it. The two most common ionic unit cells are in @fig10-ionic.

#fig("figures/nacl-cscl.svg", [Unit cells of NaCl and CsCl. In NaCl the #ce("Na^+") ions fill the octahedral holes between FCC #ce("Cl^-") ions. In CsCl the #ce("Cs^+") sits in the cubic hole in the middle of a simple cube of #ce("Cl^-") ions], width: 90%) <fig10-ionic>

*Ex.* Count the ions in each unit cell in @fig10-ionic and check that they match the formulas.

*Solution*

+ NaCl: the #ce("Cl^-") ions are at the 8 corners and 6 faces (an FCC arrangement), so $8 (1\/8) + 6 (1\/2) = 4$ #ce("Cl^-"). The #ce("Na^+") ions are on the 12 edges and one in the center, so $12 (1\/4) + 1 = 4$ #ce("Na^+")
+ That's 4 #ce("Na^+") to 4 #ce("Cl^-"), which is #ans[1 : 1, so NaCl]
+ CsCl: #ce("Cl^-") at the 8 corners is $8 (1\/8) = 1$, and the one #ce("Cs^+") in the center counts as 1, so it's #ans[1 : 1, so CsCl] too

The density of an ionic compound works just like a metal, but you count *formula units* per cell instead of atoms.

*Ex.* The edge length of the NaCl unit cell is 564.0 pm. Find the density of NaCl.

*Solution*

+ From the last example, each cell has 4 NaCl formula units (58.44 g/mol):
  $ #xq("4", "NaCl") times (#q("1", "mol"))/(#xq($6.022 times 10^23$, "NaCl")) times (#q("58.44", "g"))/(#xq("1", "mol")) = 3.882 times 10^(-22) thin "g" $
+ Volume: $a = 564.0 "pm" = 5.640 times 10^(-8) thin "cm"$, so $V = (5.640 times 10^(-8) thin "cm")^3 = 1.794 times 10^(-22) thin "cm"^3$
+ Density:
  $ d = (3.882 times 10^(-22) thin "g")/(1.794 times 10^(-22) thin "cm"^3) = #ans[2.164 g/cm#super[3]] $

=== Calculation of Ionic Radii

If we know the edge length of an ionic unit cell and the radius of one of the ions, we can find the radius of the other one. The trick is to find a line in the cell where the ions touch.

*Ex.* The edge length of the NaCl unit cell is 564.0 pm and the radius of #ce("Cl^-") is 181 pm. Find the radius of #ce("Na^+").

*Solution*

+ Look along one edge of the NaCl cell in @fig10-ionic. It goes #ce("Cl^-"), then #ce("Na^+"), then #ce("Cl^-"), and the ions touch along it. So the edge is two #ce("Cl^-") radii plus two #ce("Na^+") radii:
  $ a = 2 r_"Na+" + 2 r_"Cl-" $
+ Solve for the #ce("Na^+") radius:
  $ r_"Na+" = (a - 2 r_"Cl-")/2 = (564.0 "pm" - 2(181 "pm"))/2 = #ans[101 pm] $

This only works if the ions actually touch along that line, so it's an estimate. It's close to the accepted value of 102 pm.

=== X-Ray Crystallography

So how do we actually know what's inside a crystal, like that NaCl's edge is 564.0 pm? We shine X-rays at it. X-rays have wavelengths about the same size as the spaces between atoms, so the layers of atoms in the crystal act like a stack of mirrors.

As shown in @fig10-bragg, an X-ray that bounces off the second layer travels a little farther than one that bounces off the first layer. That extra distance is $2d sin theta$, where d is the space between the layers and θ is the angle the X-rays hit at. If the extra distance is a whole number of wavelengths, the two waves line up (they're *in phase*) and add up into a bright spot. If not, they cancel out. So you get bright spots only at certain angles, and this is the *Bragg equation*:

$ n lambda = 2 d sin theta $

where n is a whole number (1, 2, 3, ...), λ is the X-ray wavelength, d is the distance between the layers and θ is the angle.

#fig("figures/bragg.svg", [X-ray diffraction off layers of atoms. The lower ray travels an extra 2d sin θ (green). When that's a whole number of wavelengths, the two rays add up into a bright spot], width: 90%) <fig10-bragg>

*Ex.* X-rays with a wavelength of 0.1542 nm hit a crystal, and the first bright spot (n = 1) shows up at θ = 15.9°. What's the distance between the layers of atoms?

*Solution*

+ Solve the Bragg equation for d:
  $ d = (n lambda)/(2 sin theta) = ((1)(0.1542 "nm"))/(2 sin 15.9 degree) = (0.1542 "nm")/(2 (0.2740)) = #ans[0.2814 nm] $

That's 281.4 pm, which is exactly half of NaCl's 564.0 pm edge. That makes sense, since NaCl has a layer of ions every half cell. Scientists measure hundreds of these spots at different angles and use them to work out where every atom in the crystal is. This is how the structure of DNA was figured out (Rosalind Franklin's X-ray photos showed it was a helix).

#heading(level: 2, numbering: none)[Chapter 10 Summary] <summary10>

The equations from this chapter:

- *Capillary rise* - $h = 2 T cos theta \/ (r rho g)$
- *Clausius-Clapeyron* - $ln P = -dHvap \/ R T + ln A$, with T in kelvin and R = 8.314 J/(mol·K)
- *Clausius-Clapeyron for two points* - $ln(P_2 \/ P_1) = (dHvap \/ R)(1\/T_1 - 1\/T_2)$
- *Heat for a phase change* - $q = n Delta H$ (and $q = m c Delta T$ for the parts in between)
- *Sublimation* - $dHsub = dHfus + dHvap$
- *Density from a unit cell* - $d = ("atoms per cell" times "molar mass" \/ N_A) \/ a^3$
- *Bragg equation* - $n lambda = 2 d sin theta$

Almost everything in this chapter comes back to how strong the intermolecular forces are. Stronger IMFs mean a higher boiling point, higher melting point, higher viscosity, higher surface tension, bigger $dHvap$ and *lower* vapor pressure.

The things to *MEMORIZE!!!*

- *The three IMFs* - dispersion (everything has it, grows with size), dipole-dipole (polar molecules) and hydrogen bonding (H on N, O or F)
- *Boiling* - happens when the vapor pressure equals the outside pressure. The normal boiling point is at 1 atm
- *Phase changes* - melting, vaporization and sublimation are endothermic. Freezing, condensation and deposition are exothermic
- *Flat parts of a heating curve* - the temperature doesn't change while the phase is changing
- *Phase diagram points* - triple point (all three phases) and critical point (end of the liquid-gas line)
- *Four types of solids* - ionic, metallic, covalent network and molecular
- *Cubic cells* - simple cubic 1 atom ($a = 2r$), BCC 2 atoms ($4r = a sqrt(3)$), FCC 4 atoms ($4r = a sqrt(2)$)
- *Sharing* - corner 1/8, edge 1/4, face 1/2, center 1
