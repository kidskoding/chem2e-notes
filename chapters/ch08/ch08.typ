#import "/template.typ": *

#show: chapter.with(8)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let sp2 = [sp#super[2]]
#let sp3 = [sp#super[3]]
#let sp3d = [sp#super[3]d]
#let sp3d2 = [sp#super[3]d#super[2]]
#let mo(kind, sub, star: false) = math.equation(math.attach(kind, b: sub, t: if star [\*] else { none }))
#let s1 = mo(sym.sigma, "1s")
#let s1x = mo(sym.sigma, "1s", star: true)
#let s2 = mo(sym.sigma, "2s")
#let s2x = mo(sym.sigma, "2s", star: true)
#let sp = mo(sym.sigma, "2p")
#let spx = mo(sym.sigma, "2p", star: true)
#let pp = mo(sym.pi, "2p")
#let ppx = mo(sym.pi, "2p", star: true)
#let occ(m, n) = $(#m)^#n$

= Advanced Theories of Covalent Bonding

In Chapter 7 we drew Lewis structures and used VSEPR to predict the shapes of molecules. That works really well, but it never actually says *why* two atoms sharing electrons hold together, or what the shared electrons are doing. This chapter answers that with two models. *Valence bond theory* says a bond is two atomic orbitals overlapping, and it gives us hybrid orbitals and σ and π bonds. *Molecular orbital theory* says the electrons in a molecule live in orbitals that spread over the whole molecule, and it explains things valence bond theory can't, like why liquid oxygen sticks to a magnet.

Both are just models. Neither one is "the right one", and chemists use whichever one explains the thing they're looking at more easily.

== Valence Bond Theory

- *Valence bond theory* - a covalent bond forms when an orbital on one atom overlaps an orbital on another atom, and the two electrons (with opposite spins) pair up in the overlap region
- *Overlap* - the region where two orbitals share the same space. Electrons there are attracted to *both* nuclei at once, and that attraction is what holds the atoms together
- *Bond length* - the distance between the two nuclei when the energy is as low as it gets
- *Bond energy* - the energy it takes to break the bond (the depth of the energy well)

The best way to see how a bond forms is to follow two hydrogen atoms as they get closer, which is exactly what @fig8-h2curve does. When the atoms are far apart, they don't interact at all, so the energy is zero. As they move closer, each electron starts feeling the other atom's nucleus, the 1s orbitals start to overlap, and the energy drops. At 74 pm the energy hits its lowest point, −436 kJ/mol. That's the H–H bond! If we push them even closer, the two nuclei (both positive) start repelling each other, and the energy shoots up.

#fig("figures/h2-curve.svg", [Energy of two H atoms as the distance between them changes. The bottom of the well is the H–H bond: the bond length is 74 pm, and it takes 436 kJ/mol to pull the atoms apart again], width: 90%) <fig8-h2curve>

So the bond length is where the attraction and repulsion balance out. And the 436 kJ/mol is both the energy given off when the bond forms *and* the energy we need to put in to break it.

In general, the more two orbitals overlap, the stronger the bond. Orbitals that overlap well make short, strong bonds, and orbitals that barely overlap make long, weak ones.

The way the orbitals overlap matters too. There are two kinds of covalent bonds, and they are compared side by side in @fig8-overlap.

- *Sigma (σ) bond* - the orbitals overlap end to end (head-on), so the shared electron density sits right on the line between the two nuclei (the *internuclear axis*). An s with an s, an s with a p, or two p orbitals pointing at each other all make σ bonds
- *Pi (π) bond* - two p orbitals overlap side by side, so the density sits above and below the internuclear axis. There's *no* density on the axis itself, which is called a *nodal plane*

#fig("figures/overlap.svg", [The two kinds of overlap. A σ bond (left) can come from s + s, s + p or p + p pointing head-on, and its density is on the axis. A π bond (right) comes from two p orbitals side by side, and its density is above and below the axis], width: 95%) <fig8-overlap>

The first bond between two atoms is *always* a σ bond. Any extra bonds have to be π bonds, because once the atoms are lined up for the σ bond, the only orbitals left can only overlap sideways. So:

- *Single bond* - 1 σ bond
- *Double bond* - 1 σ bond + 1 π bond
- *Triple bond* - 1 σ bond + 2 π bonds

A π bond is usually *weaker* than a σ bond, because side-by-side overlap is smaller than head-on overlap. You can see this with carbon. A C–C single bond (just σ) is 345 kJ/mol, and a C=C double bond is 611 kJ/mol. That means the π bond only added 611 − 345 = 266 kJ/mol, which is less than the σ bond.

*Ex.* How many σ and π bonds are in acrylonitrile, #ce("H2C=CH–C≡N") (used to make acrylic fibers)?

*Solution*

+ Every bond between two atoms has exactly one σ. There are 3 C–H bonds, 1 C=C, 1 C–C and 1 C≡N, so that's 6 σ bonds
+ The double bond adds 1 π, and the triple bond adds 2 π, so that's 3 π bonds
+ The bonds are colored in @fig8-count, so you can count them right off the picture

#align(center, ans[6 σ bonds and 3 π bonds])

#fig("figures/count.svg", [Acrylonitrile with every σ bond in blue and every π bond in orange. Each bond line has exactly one σ, and the extra lines of a double or triple bond are π], width: 80%) <fig8-count>

A quick way to count: σ bonds = the number of atom-to-atom connections, and π bonds = the extra lines in the double and triple bonds. #ce("CO2") (#ce("O=C=O")) has 2 σ and 2 π, and HCN (#ce("H–C≡N")) also has 2 σ and 2 π.

== Hybrid Atomic Orbitals

Valence bond theory with plain s and p orbitals runs into a problem really fast. Look at water. Oxygen's two half-filled orbitals are 2p orbitals, and p orbitals are at 90° to each other. If each one overlapped with an H 1s orbital, the H–O–H angle should be 90°. But it's actually 104.5°, as shown in @fig8-water. Methane is even worse. Carbon is 1s#super[2] 2s#super[2] 2p#super[2], which only has two half-filled orbitals, so plain valence bond theory says carbon should make two bonds, not four. But #ce("CH4") has four identical C–H bonds pointing to the corners of a tetrahedron.

#fig("figures/pure-vs-hybrid.svg", [Water with plain p orbitals (left) would have a 90° bond angle. The real angle (right) is 104.5°, which is close to the tetrahedral 109.5°], width: 92%) <fig8-water>

The fix is *hybridization*.

- *Hybridization* - mixing the atomic orbitals on *one* atom to make a new set of orbitals with different shapes and directions
- *Hybrid orbitals* - the new orbitals we get from the mixing. They're named after what went into them, so one s and three p orbitals make four sp#super[3] orbitals

These are the rules hybrid orbitals follow:

- The number of hybrid orbitals you get out *always* equals the number of atomic orbitals you put in
- Only orbitals on the same atom mix, and only orbitals with similar energies (like 2s and 2p)
- All the hybrids in a set are identical, except they point in different directions. They spread out as far from each other as they can, which is the same idea as VSEPR
- Hybrid orbitals make σ bonds or hold lone pairs. They *don't* make π bonds
- Leftover p orbitals that didn't get mixed in are the ones that make π bonds

The five sets of hybrid orbitals we use are in @fig8-shapes. Their shapes are exactly the electron-pair geometries from Chapter 7, and that's not a coincidence. Hybridization is how valence bond theory explains the shapes VSEPR predicts.

#fig("figures/hybrid-shapes.svg", [The five sets of hybrid orbitals and the geometry each one makes. These match the VSEPR electron-pair geometries for 2, 3, 4, 5 and 6 electron regions], width: 88%) <fig8-shapes>

=== sp Hybridization

Let's start with beryllium chloride, #ce("BeCl2"). As a gas, it's a linear molecule with a 180° Cl–Be–Cl angle. Be is 1s#super[2] 2s#super[2], so its 2s orbital is full and its 2p orbitals are empty, and it doesn't have any half-filled orbitals to bond with.

When Be bonds, its 2s orbital mixes with one 2p orbital and makes two *sp hybrid orbitals*. Each sp orbital is lopsided: a big lobe on one side and a tiny lobe on the other. That's because the 2s orbital adds to one lobe of the p orbital and cancels the other one. In @fig8-spmix you can see this happen. Mixing "s + p" gives a hybrid pointing right, and mixing "s − p" gives one pointing left, so the two sp orbitals point exactly opposite ways, 180° apart.

#fig("figures/sp-mix.svg", [One 2s and one 2p orbital mix to make two sp hybrid orbitals. Two orbitals go in and two come out, and the hybrids point in opposite directions], width: 92%) <fig8-spmix>

Be's two valence electrons go one into each sp orbital (that's the left panel of @fig8-hybenergy). Now each sp orbital has one electron and overlaps with a half-filled 3p orbital on a Cl atom, so we get two Be–Cl σ bonds in a straight line. The two 2p orbitals that weren't used stay empty.

#fig("figures/hyb-energy.svg", [Orbital energy diagrams for hybridization. Be mixes its 2s with one 2p (sp), B with two 2p (sp#super[2]) and C with all three 2p (sp#super[3]). The hybrids sit between the 2s and 2p in energy, and any p orbitals not used stay behind], width: 98%) <fig8-hybenergy>

Hybridizing isn't something an isolated atom does by itself. It only makes sense when the atom is bonding, because the energy released by making the bonds is what pays for it.

=== sp#super[2] Hybridization

Boron trifluoride, #ce("BF3"), is trigonal planar with 120° angles. Boron is 1s#super[2] 2s#super[2] 2p#super[1]. To make three bonds, its 2s mixes with two of its 2p orbitals to make three *sp#super[2] orbitals* (1 s + 2 p = 3 hybrids). They lie in a plane and point to the corners of a triangle, 120° apart. Each one gets one of boron's three valence electrons and overlaps with a 2p orbital on F to make a B–F σ bond.

One 2p orbital didn't get mixed in. It sits perpendicular to the plane and is empty (the middle panel of @fig8-hybenergy). That empty p orbital is why #ce("BF3") is a Lewis acid that loves grabbing a lone pair from something like #ce("NH3").

Any atom with three electron regions is sp#super[2]. This includes the C atoms in ethene, #ce("C2H4"), and the C in formaldehyde, #ce("H2CO"). In both of those, the leftover p orbital isn't empty, and it makes a π bond. We'll come back to that in the multiple bonds section.

=== sp#super[3] Hybridization

Now methane. Carbon mixes its 2s with all three 2p orbitals and gets four *sp#super[3] orbitals* (1 s + 3 p = 4 hybrids). They point to the corners of a tetrahedron, 109.5° apart. Carbon's four valence electrons go one in each (the right panel of @fig8-hybenergy), so there are four half-filled orbitals ready to make four identical C–H bonds. That fixes both problems from before: carbon makes *four* bonds, and they're at 109.5°.

sp#super[3] orbitals can also hold lone pairs. Nitrogen in ammonia and oxygen in water both have four electron regions, so they're both sp#super[3].

- *#ce("NH3")* - N has 5 valence electrons. Three sp#super[3] orbitals have one electron each and bond to H, and the fourth holds a lone pair
- *#ce("H2O")* - O has 6 valence electrons. Two sp#super[3] orbitals bond to H, and the other two hold lone pairs


The angles aren't exactly 109.5°. Lone pairs spread out more than bonding pairs (just like in VSEPR), so they push the bonds a little closer together. One lone pair squeezes the angle to 107°, and two squeeze it to 104.5°.

=== sp#super[3]d and sp#super[3]d#super[2] Hybridization

Atoms in period 3 and below (like P, S, Cl and Xe) can have more than four electron regions, which means they need more than four hybrid orbitals. Since s + p only gives four, these atoms bring in d orbitals from the same shell.

- *sp#super[3]d* - one s, three p and one d orbital make five sp#super[3]d orbitals pointing to the corners of a *trigonal bipyramid* (three around the middle at 120°, and two straight up and down at 90°). Phosphorus in #ce("PCl5") uses these
- *sp#super[3]d#super[2]* - one s, three p and two d orbitals make six sp#super[3]d#super[2] orbitals pointing to the corners of an *octahedron* (all 90° apart). Sulfur in #ce("SF6") uses these

Second-period atoms like C, N and O can *never* do this. They don't have a 2d subshell, so they top out at four hybrid orbitals and four electron regions.

Lone pairs work the same way here. #ce("SF4") has 4 bonds and 1 lone pair around S (5 regions), so S is sp#super[3]d. #ce("XeF4") has 4 bonds and 2 lone pairs around Xe (6 regions), so Xe is sp#super[3]d#super[2].

Chemists today think d orbitals don't really mix in as much as this model says, and that the bonding in molecules like #ce("SF6") is more complicated. But sp#super[3]d and sp#super[3]d#super[2] still predict the right shapes, so that's how we'll describe them.

=== Assignment of Hybrid Orbitals to Central Atoms

We never have to figure out hybridization from scratch, because the number of electron regions tells us everything. Draw the Lewis structure, count the electron regions around the atom (lone pairs and bonds, with a double or triple bond counting once), and match that count to a hybridization in @tab8-hyb.


- *Electron region* - a lone pair, or a bond to another atom. Single, double and triple bonds each count as *one* region, because the π bonds don't use hybrid orbitals

#figure(
  table(
    columns: (auto, auto, 1.3fr, auto, 1fr),
    align: (center, center, left, center, left),
    [*Regions*], [*Hybridization*], [*Electron-pair geometry*], [*Angle*], [*Examples*],
    [2], [sp], [linear], [180°], [#ce("BeCl2"), #ce("CO2"), HCN],
    [3], [sp#super[2]], [trigonal planar], [120°], [#ce("BF3"), #ce("H2CO"), #ce("NO3^-")],
    [4], [sp#super[3]], [tetrahedral], [109.5°], [#ce("CH4"), #ce("NH3"), #ce("H2O")],
    [5], [sp#super[3]d], [trigonal bipyramidal], [90°, 120°], [#ce("PCl5"), #ce("SF4"), #ce("I3^-")],
    [6], [sp#super[3]d#super[2]], [octahedral], [90°], [#ce("SF6"), #ce("XeF4")],
  ),
  caption: [The number of electron regions around an atom sets both its hybridization and its electron-pair geometry. *MEMORIZE THIS!!!*],
) <tab8-hyb>

*Ex.* What is the hybridization of the central atom in (a) #ce("XeF4"), (b) #ce("SO2") and (c) #ce("I3^-")?

*Solution*

+ #ce("XeF4"). Xe has 8 valence electrons. It uses 4 to bond to the four F atoms and has 2 lone pairs left. 4 bonds + 2 lone pairs = 6 regions, so Xe is #ans[sp#super[3]d#super[2]]
+ #ce("SO2"). The Lewis structure has one S=O, one S–O and one lone pair on S. 2 bonds + 1 lone pair = 3 regions (the double bond counts once!), so S is #ans[sp#super[2]]
+ #ce("I3^-"). The central I has 2 bonds and 3 lone pairs, which is 5 regions, so it's #ans[sp#super[3]d]. The three lone pairs sit around the middle of the trigonal bipyramid, and the two bonds point up and down, which is why #ce("I3^-") is linear

Hybridization isn't just for central atoms. Any atom with more than one electron region can be described this way.

*Ex.* Give the hybridization of each C and each O in acetic acid, #ce("CH3COOH") (the acid in vinegar). The Lewis structure has a #ce("CH3") group bonded to a C that has a double bond to one O and a single bond to an OH.

*Solution*

+ The #ce("CH3") carbon has 4 single bonds, so 4 regions, and it's sp#super[3]
+ The other carbon has a C–C bond, a C=O and a C–O, so 3 regions, and it's sp#super[2]
+ The O in C=O has 1 bond and 2 lone pairs, so 3 regions, and it's sp#super[2]
+ The O in the OH has 2 bonds and 2 lone pairs, so 4 regions, and it's sp#super[3]

#align(center, ans[C: sp#super[3] (#ce("CH3")) and sp#super[2] (C=O), O: sp#super[2] (C=O) and sp#super[3] (O–H)])

== Multiple Bonds

Now we can finally see what a double or triple bond looks like using hybrid orbitals. The trick is the leftover p orbitals.

Let's start with ethene, #ce("C2H4") (#ce("H2C=CH2")). Each carbon has three electron regions (two C–H bonds and the C=C), so each one is sp#super[2]. The three sp#super[2] orbitals on each C make three σ bonds: two to H atoms and one to the other C. All of these σ bonds lie in one flat plane.

Each C still has one 2p orbital that wasn't hybridized, with one electron in it. That p orbital points straight up and down, perpendicular to the plane. The two p orbitals are right next to each other and parallel, so they overlap side by side and make a π bond, as shown in @fig8-ethene. So the C=C double bond is one σ bond (sp#super[2] + sp#super[2]) and one π bond (p + p).

#fig("figures/ethene.svg", [Bonding in ethene. Each sp#super[2] carbon makes three σ bonds in a plane (left), and the leftover p orbitals overlap above and below the plane to make one π bond (right)], width: 95%) <fig8-ethene>

Careful! The π bond has two halves, one above the plane and one below it, but that's still *one* π bond holding *two* electrons. It's just like how a p orbital has two lobes but is one orbital.

Ethyne (acetylene), #ce("C2H2") (#ce("H–C≡C–H")), has a triple bond. Each carbon has two electron regions, so each one is sp. The two sp orbitals on each C make σ bonds to an H and to the other C, all in a straight line. That leaves *two* unhybridized p orbitals on each carbon, at 90° to each other. One pair overlaps above and below the axis, and the other pair overlaps in front and behind it. That gives two π bonds, as shown in @fig8-ethyne. The two π bonds together wrap around the C–C axis like a cylinder of electron density.

#fig("figures/ethyne.svg", [Bonding in ethyne. Each sp carbon has two leftover p orbitals (left), and they overlap to make two π bonds at 90° to each other (right). The triple bond is 1 σ + 2 π], width: 95%) <fig8-ethyne>

#ce("CO2") is the same idea with oxygen. The C has 2 regions, so it's sp, and it makes two σ bonds and has two leftover p orbitals. One p orbital makes a π bond with the left O, and the other makes a π bond with the right O. Each O has 3 regions (one bond and two lone pairs), so the O atoms are sp#super[2].

Putting the three kinds of carbon-carbon bonds side by side in @tab8-cc shows the pattern. Every π bond added makes the bond shorter and stronger, but each π bond adds less energy than the σ bond did.

#figure(
  table(
    columns: (auto, auto, auto, auto, auto),
    align: center,
    [*Bond*], [*Made of*], [*C hybridization*], [*Length (pm)*], [*Energy (kJ/mol)*],
    [C–C (ethane)], [1 σ], [sp#super[3]], [154], [345],
    [C=C (ethene)], [1 σ + 1 π], [sp#super[2]], [134], [611],
    [C≡C (ethyne)], [1 σ + 2 π], [sp], [120], [837],
  ),
  caption: [Carbon-carbon single, double and triple bonds. More bonds between the same two atoms means a shorter, stronger bond],
) <tab8-cc>

A double bond also can't twist. Around a single bond, the two ends spin freely, because spinning doesn't change how a σ bond overlaps. But a π bond only works when the two p orbitals are parallel. If we twist one end of a C=C by 90°, the p orbitals end up perpendicular and don't overlap at all, so the π bond breaks (look at @fig8-rotation). That costs roughly 266 kJ/mol, which is way more energy than molecules have at room temperature. This is why the cis and trans versions of a molecule like 2-butene are two different compounds that don't flip into each other.

#fig("figures/rotation.svg", [Why double bonds don't rotate. The π bond needs the two p orbitals to be parallel, so twisting one carbon 90° breaks the π bond], width: 90%) <fig8-rotation>

Resonance from Chapter 7 makes more sense with π bonds. Benzene, #ce("C6H6"), has two resonance structures with alternating single and double bonds. Each C has 3 regions, so all six carbons are sp#super[2], and the ring is flat. Every C has one leftover p orbital sticking up and down. Those six p orbitals are all parallel and right next to each other, so each one overlaps with *both* of its neighbors, not just one.

This means the 6 π electrons aren't stuck in three separate double bonds. They're spread out (*delocalized*) over all six carbons, in a ring of density above the plane and another ring below it, as shown in @fig8-benzene. That's why all six C–C bonds in benzene are the same length (139 pm), somewhere between a single and a double bond. It's also why benzene is often drawn as a hexagon with a circle in it.

#fig("figures/benzene.svg", [Benzene's two resonance structures (left) and what's really going on (right). All six p orbitals overlap with each other, so the π electrons are shared around the whole ring], width: 95%) <fig8-benzene>

The hybridization of an atom is the *same* in every resonance structure, since moving π electrons around doesn't change how many electron regions an atom has. So you can use any one resonance structure to find it.

*Ex.* What is the hybridization of N in the nitrate ion, #ce("NO3^-")? It has three resonance structures, each with one N=O and two N–O bonds.

*Solution*

+ Pick any resonance structure. N has one double bond and two single bonds and no lone pairs
+ That's 3 electron regions (the double bond counts once)
+ The leftover p orbital on N overlaps with p orbitals on all three O atoms, so the π electrons are delocalized over the whole ion. That's why all three N–O bonds are the same length

#align(center, ans[N is sp#super[2]])

== Molecular Orbital Theory

Valence bond theory explains a lot, but it fails on one big thing: oxygen. The Lewis structure of #ce("O2") is #ce("O=O") with two lone pairs on each O, so every electron is paired. But liquid oxygen is attracted to a magnet, and that only happens when a substance has *unpaired* electrons.

- *Diamagnetic* - all electrons are paired. It's very weakly pushed away by a magnet (basically not attracted at all)
- *Paramagnetic* - it has one or more unpaired electrons, so it's pulled into a magnetic field

If you pour liquid oxygen between the poles of a strong magnet, it gets stuck there, but liquid nitrogen pours straight through. #ce("O2") is paramagnetic, so it has unpaired electrons, and our Lewis structure can't show that. We need a better model.


- *Molecular orbital (MO) theory* - electrons in a molecule are in *molecular orbitals*, which spread over the whole molecule instead of belonging to one atom or one bond
- *Molecular orbital* - a region where an electron in a molecule is likely to be. Just like an atomic orbital, it holds at most two electrons with opposite spins

We build molecular orbitals by combining atomic orbitals (this is called the *linear combination of atomic orbitals*, or LCAO). Electrons act like waves, and when two waves meet, they can either add up or cancel out. Combining two atomic orbitals always gives two molecular orbitals:

- *Bonding orbital* - the waves are in phase and *add*, so electron density builds up between the nuclei. Electrons here pull the nuclei together, so it's *lower* in energy than the atomic orbitals it came from
- *Antibonding orbital* - the waves are out of phase and *cancel*, which leaves a *node* (zero density) between the nuclei. Electrons here push the atoms apart, so it's *higher* in energy. Antibonding orbitals get a star (\*)

@fig8-mo1s shows this for two H 1s orbitals. Adding them makes the #s1 bonding orbital, a single blob around both nuclei. Subtracting them makes the #s1x antibonding orbital, which has a node right in the middle.

#fig("figures/mo-1s.svg", [Two 1s atomic orbitals combine into two molecular orbitals. In phase gives the bonding #s1 orbital (lower energy), and out of phase gives the antibonding #s1x orbital with a node between the nuclei (higher energy)], width: 95%) <fig8-mo1s>

The 2p orbitals combine in two ways, as shown in @fig8-mo2p. The two p orbitals that point at each other along the axis overlap head-on and make #sp and #spx, which are σ-type orbitals. The other two pairs of p orbitals overlap side by side and make π-type orbitals: two #pp bonding orbitals and two #ppx antibonding orbitals. The two #pp orbitals have the same energy (they're just turned 90° from each other), and so do the two #ppx orbitals.

#fig("figures/mo-2p.svg", [Molecular orbitals from 2p orbitals. Head-on overlap (left) makes #sp and #spx, and side-by-side overlap (right) makes #pp and #ppx. Each p combination makes one bonding and one antibonding orbital], width: 95%) <fig8-mo2p>

*Ex.* Two p orbitals overlap side by side, and their phases are opposite (the top lobe of one is + and the top lobe of the other is −). What kind of molecular orbital forms?

*Solution*

+ Side-by-side overlap makes a π-type orbital
+ Opposite phases cancel between the nuclei and leave a node there, so it's antibonding
+ It looks like the top right of @fig8-mo2p

#align(center, ans[#ppx (π antibonding) orbital])

The two theories are summed up in @tab8-compare. MO theory is better at describing what the electrons are doing, but valence bond theory is easier to use for shapes and big molecules. So we use both.

#figure(
  table(
    columns: (1fr, 1fr),
    align: (left, left),
    [*Valence bond theory*], [*Molecular orbital theory*],
    [a bond is two atomic orbitals overlapping], [atomic orbitals combine into new orbitals for the whole molecule],
    [electrons are in one bond, between two atoms], [electrons can be spread over the whole molecule],
    [uses hybrid orbitals to explain shapes], [doesn't use hybrids, and is harder to use for shape],
    [needs resonance for things like benzene], [delocalization comes out naturally],
    [can't explain why #ce("O2") is paramagnetic], [predicts #ce("O2") has two unpaired electrons],
  ),
  caption: [Comparing the two bonding theories. Each one explains some things better than the other],
) <tab8-compare>

=== Molecular Orbital Energy Diagrams

- *Molecular orbital energy diagram* - a diagram with the atomic orbitals of each atom on the sides and the molecular orbitals in the middle, stacked by energy

We fill a molecular orbital diagram the same way we filled atomic orbitals in Chapter 6: lowest energy first (aufbau), at most two electrons per orbital with opposite spins (Pauli), and spread out one at a time across orbitals with the same energy before pairing (Hund's rule).

@fig8-h2he2 shows the two simplest ones. In #ce("H2"), each H brings 1 electron, so there are 2 electrons, and both go into #s1. Both electrons are in a bonding orbital, so the molecule is lower in energy than two H atoms, and it holds together. In #ce("He2"), each He brings 2 electrons, so there are 4. Two go into #s1, and the other two have to go into #s1x. The antibonding pair cancels out the bonding pair, so #ce("He2") isn't any more stable than two separate He atoms. That's why helium stays as single atoms.

#fig("figures/h2-he2.svg", [MO diagrams for #ce("H2") and #ce("He2"). #ce("H2") has two bonding electrons and a bond order of 1, while #ce("He2") has equal bonding and antibonding electrons, a bond order of 0, and doesn't form], width: 95%) <fig8-h2he2>

=== Bond Order

MO theory gives us a number for how strong a bond is.

$ "bond order" = ("number of bonding electrons" - "number of antibonding electrons") / 2 $

- Bond order 1 is a single bond, 2 is a double bond and 3 is a triple bond
- The bigger the bond order, the stronger and shorter the bond
- A bond order of 0 means the molecule isn't stable and won't form
- Bond orders can be fractions! A bond order of 1/2 is still a (weak) bond

*Ex.* What's the bond order of #ce("H2^+") (the hydrogen molecular ion), and is it stable?

*Solution*

+ #ce("H2^+") has only 1 electron, and it goes into #s1
+ Bond order = (1 − 0)/2 = 1/2
+ The bond order is bigger than 0, so it holds together, just more weakly than #ce("H2"). #ce("H2^+") really does exist, and its bond is about 255 kJ/mol, compared with 436 kJ/mol for #ce("H2")

#align(center, ans[bond order = 1/2, and #ce("H2^+") is stable])

=== Bonding in Diatomic Molecules

For the second-period diatomic molecules (#ce("Li2") through #ce("Ne2")), we only need the valence orbitals, 2s and 2p. The 1s electrons are core electrons. They fill both #s1 and #s1x, so they cancel out and don't affect the bond order.

The two 2s orbitals make #s2 and #s2x, and the six 2p orbitals make six MOs: #sp, two #pp, two #ppx and #spx. That's 8 atomic orbitals in and 8 molecular orbitals out.

The order of these MOs isn't the same for every molecule, though. For the lighter atoms (Li to N), the 2s and 2p orbitals are close in energy, so they mix a little. This is called *s–p mixing*, and it pushes #sp *above* #pp. For O, F and Ne, the 2s is much lower than the 2p, so there's barely any mixing, and #sp stays *below* #pp. Both orders are in @fig8-mixing.

#fig("figures/mixing.svg", [The two orders of molecular orbitals for second-period diatomics. Li#sub[2] to N#sub[2] (left) have s–p mixing, which puts #sp above #pp. O#sub[2] to Ne#sub[2] (right) keep #sp below #pp], width: 85%) <fig8-mixing>

You only need to remember the one swap: #sp and #pp trade places between N and O. Everything else stays in the same order.

==== The Diatomic Molecules of the Second Period

Now let's finally fix oxygen. Each O has 6 valence electrons, so #ce("O2") has 12. We use the right-hand order (no s–p mixing) and fill from the bottom, as shown in @fig8-o2.

#fig("figures/o2-mo.svg", [Valence MO diagram for #ce("O2"). The last two electrons go into the two #ppx orbitals one at a time (Hund's rule), so #ce("O2") has two unpaired electrons and is paramagnetic], width: 85%) <fig8-o2>

- #s2 gets 2 and #s2x gets 2 (4 so far)
- #sp gets 2 (6)
- the two #pp orbitals get 4 (10)
- that leaves 2 electrons for the two #ppx orbitals. By Hund's rule, they go in *one each*, with parallel spins

Bond order = (8 bonding − 4 antibonding)/2 = 2. That's a double bond, just like the Lewis structure said. But MO theory also shows the two unpaired electrons in the #ppx orbitals. That's exactly why #ce("O2") is paramagnetic, and it's the thing the Lewis structure got wrong.

If we do this for every second-period diatomic, we get @tab8-diatomics. Bond order goes up from #ce("B2") to #ce("N2") as electrons fill bonding orbitals, then back down from #ce("N2") to #ce("F2") as electrons fill antibonding orbitals. #ce("N2") has a bond order of 3, which makes it one of the strongest bonds there is. That's why nitrogen gas is so unreactive.

#figure(
  table(
    columns: (auto, auto, 1fr, auto, auto),
    align: (center, center, left, center, left),
    [*Molecule*], [*Valence e#super[−]*], [*Valence MO configuration*], [*Bond order*], [*Magnetism*],
    [#ce("Li2")], [2], [#occ(s2, 2)], [1], [diamagnetic],
    [#ce("Be2")], [4], [#occ(s2, 2) #occ(s2x, 2)], [0], [doesn't form],
    [#ce("B2")], [6], [#occ(s2, 2) #occ(s2x, 2) #occ(pp, 2)], [1], [paramagnetic],
    [#ce("C2")], [8], [#occ(s2, 2) #occ(s2x, 2) #occ(pp, 4)], [2], [diamagnetic],
    [#ce("N2")], [10], [#occ(s2, 2) #occ(s2x, 2) #occ(pp, 4) #occ(sp, 2)], [3], [diamagnetic],
    [#ce("O2")], [12], [#occ(s2, 2) #occ(s2x, 2) #occ(sp, 2) #occ(pp, 4) #occ(ppx, 2)], [2], [paramagnetic],
    [#ce("F2")], [14], [#occ(s2, 2) #occ(s2x, 2) #occ(sp, 2) #occ(pp, 4) #occ(ppx, 4)], [1], [diamagnetic],
    [#ce("Ne2")], [16], [#occ(s2, 2) #occ(s2x, 2) #occ(sp, 2) #occ(pp, 4) #occ(ppx, 4) #occ(spx, 2)], [0], [doesn't form],
  ),
  caption: [Valence electron configurations and bond orders of the second-period diatomic molecules. Li#sub[2] to N#sub[2] use the s–p mixing order],
) <tab8-diatomics>

@fig8-trend lines the bond orders up with real measurements for #ce("B2") through #ce("F2"). Higher bond order means a higher bond energy and a shorter bond, and #ce("N2") wins both. Look at #ce("C2") and #ce("O2"): both have a bond order of 2, and their bond lengths are almost the same (124 and 121 pm).

#fig("figures/bond-trend.svg", [Bond energy (left) and bond length (right) for #ce("B2") through #ce("F2"), labeled with each bond order (BO). As bond order goes up, bonds get stronger and shorter. Values are approximate experimental data], width: 95%, placement: top) <fig8-trend>

*Ex.* Draw the MO configuration for #ce("C2"). What is its bond order, and how many unpaired electrons does it have?

*Solution*

+ Each C has 4 valence electrons, so #ce("C2") has 8
+ C comes before O, so use the s–p mixing order: #s2, #s2x, #pp, #sp, ...
+ Fill from the bottom: #occ(s2, 2) #occ(s2x, 2) #occ(pp, 4). The two #pp orbitals each get 2, so everything is paired
+ Bond order = (6 − 2)/2 = 2

#align(center, ans[bond order 2, with 0 unpaired electrons (diamagnetic)])

#ce("B2") is the one to watch out for. It has 6 valence electrons, and after #s2 and #s2x, the last 2 go into the two #pp orbitals one each. So #ce("B2") is paramagnetic too, and *that* is how we know s–p mixing is real. Without the mixing, those 2 electrons would pair up in #sp, and #ce("B2") would be diamagnetic.

MO diagrams also work for ions. To make a cation, take electrons out of the highest filled orbital. To make an anion, add them to the lowest empty (or half-filled) one.

*Ex.* Put #ce("O2"), #ce("O2^+") and #ce("O2^-") in order of bond length.

*Solution*

+ #ce("O2") has 12 valence electrons, with 2 in #ppx (bond order 2)
+ #ce("O2^+") has 11. The electron comes out of #ppx, which is antibonding, so taking it out *strengthens* the bond. Bond order = (8 − 3)/2 = 2.5
+ #ce("O2^-") has 13. The extra electron goes into #ppx, so the bond gets weaker. Bond order = (8 − 5)/2 = 1.5
+ Higher bond order means a shorter bond

#align(center, ans[#ce("O2^+") < #ce("O2") < #ce("O2^-") (shortest to longest)])

It feels backwards that taking an electron *away* makes the bond stronger, but it makes sense once you know it came out of an antibonding orbital. Removing an electron from #ce("N2") does the opposite: it comes out of #sp, which is bonding, so #ce("N2^+") has a bond order of 2.5 and a *weaker* bond than #ce("N2").

#heading(level: 2, numbering: none)[Chapter 8 Summary] <summary8>

The big ideas from this chapter:

- *Valence bond theory* - a bond is two orbitals overlapping. The first bond between two atoms is σ (head-on), and any extra ones are π (side by side)
- *Counting* - single = 1 σ, double = 1 σ + 1 π, triple = 1 σ + 2 π
- *Hybridization* - count the electron regions (lone pairs plus bonded atoms) and use @tab8-hyb: 2 = sp, 3 = sp#super[2], 4 = sp#super[3], 5 = sp#super[3]d, 6 = sp#super[3]d#super[2]
- *Leftover p orbitals* - hybrids make σ bonds and hold lone pairs, and unhybridized p orbitals make π bonds
- *Double bonds don't rotate* - twisting breaks the π bond
- *MO theory* - n atomic orbitals make n molecular orbitals. Bonding orbitals are lower in energy and antibonding (\*) are higher
- *Bond order* - $("bonding" - "antibonding") \/ 2$. Bigger means stronger and shorter, and 0 means it doesn't form
- *MO order* - #sp and #pp swap places between #ce("N2") and #ce("O2") because of s–p mixing
- *Magnetism* - unpaired electrons mean paramagnetic (#ce("O2"), #ce("B2")), and all paired means diamagnetic

The things to *MEMORIZE!!!*

- *@tab8-hyb* - regions, hybridization, geometry and angle
- *Both MO orders* - with mixing (Li#sub[2] to N#sub[2]) #s2, #s2x, #pp, #sp, #ppx, #spx, and without mixing (O#sub[2] to Ne#sub[2]) #s2, #s2x, #sp, #pp, #ppx, #spx
- *#ce("O2") is paramagnetic* - it has two unpaired electrons in #ppx
