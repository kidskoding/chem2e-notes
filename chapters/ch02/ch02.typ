#import "/template.typ": *

#show: chapter.with(2)
#show table: set par(justify: false)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
#let nuc(a, z, s, ..c) = {
  let ch = c.pos().at(0, default: none)
  $attach(upright(#s), tl: #a, bl: #z, tr: #ch)$
}

= Atoms, Molecules, and Ions

In Chapter 1 we kept saying that matter is made of atoms and molecules, but we never really asked what an atom actually is. This chapter does that. We start with the experiments that showed atoms exist at all, then crack them open to find electrons, protons and neutrons inside. After that we look at how atoms stick together into molecules and ions, how the periodic table organizes all of it, and finally how to *name* compounds and write their formulas.

The naming part at the end is mostly memorizing, and honestly it's the part people struggle with the most later on. If you can't tell sulfate from sulfite, the rest of the course gets a lot harder, so it's worth drilling until it's automatic!

== Early Ideas in Atomic Theory

The idea of atoms is really old. Around 400 BCE, the Greek philosophers Leucippus and Democritus argued that if you kept cutting something in half, you'd eventually hit a piece that couldn't be cut anymore. They called it *atomos*, which means "indivisible". Aristotle disagreed and thought matter was continuous, and since Aristotle was more popular, the atom idea mostly sat around for about 2000 years. Nobody had any experiments to settle it either way.

=== Dalton's Atomic Theory

In the early 1800s, John Dalton (an English schoolteacher) used actual measurements to bring atoms back. His *atomic theory* says:

+ Matter is made of really small particles called *atoms*. An atom is the smallest unit of an element that can take part in a chemical change
+ All atoms of one element have the same mass and the same properties. Atoms of different elements have different masses and properties
+ Compounds form when atoms of two or more elements combine in a fixed, small whole-number ratio
+ Atoms are not created or destroyed in a chemical change. A chemical reaction just rearranges them

The first and fourth parts aren't completely right anymore (atoms CAN be split, and atoms of the same element can have different masses, which we will see with isotopes). But the main idea held up, and it explains a lot.

Each part of the theory is drawn in @fig2-dalton. On the left, every X atom is identical and every Y atom is identical, but X and Y aren't the same as each other. In the middle, compounds are always whole-number ratios like 1 : 1 or 1 : 2, never something like 1 : 1.37, because you can't have a fraction of an atom. On the right, two XY molecules and one #ce("Y2") molecule turn into two #ce("XY2") molecules. There are 2 X atoms and 4 Y atoms on both sides, so nothing was made or destroyed (this is just the law of conservation of matter from Chapter 1).

#fig("figures/dalton.svg", [Dalton's atomic theory with two made-up elements, X and Y. Atoms of one element are identical, compounds have whole-number ratios, and reactions only rearrange atoms], width: 95%) <fig2-dalton>

=== The Law of Definite Proportions

- *Law of definite proportions* (also called the law of constant composition) - a pure compound always contains the same elements in the same proportions by mass, no matter how big the sample is or where it came from

This was found by Joseph Proust, and Dalton's theory explains it really nicely. If every molecule of a compound has the same atoms in the same ratio, then a big pile of those molecules has to have that same ratio by mass too.

*Ex.* A colorless gas is analyzed and one sample has 3.06 g of carbon and 4.08 g of oxygen. A second sample of the gas has 10.2 g of carbon and 13.6 g of oxygen. Are these the same compound?

*Solution*

+ Find the ratio of oxygen to carbon in each sample:
  $ "sample 1:" quad (4.08 "g O") / (3.06 "g C") = 1.33 quad quad "sample 2:" quad (13.6 "g O") / (10.2 "g C") = 1.33 $
+ The ratios match, so #ans[yes, they're the same compound]

As shown in @fig2-definite, sample 2 is a lot bigger than sample 1, but the red (oxygen) part of each bar is the same fraction of the bar. The size of the sample doesn't matter, only the ratio. (This gas is actually carbon monoxide, CO.)

#fig("figures/definite.svg", [Two samples of the same compound. The second sample is over three times bigger, but the ratio of oxygen to carbon is 1.33 in both], width: 85%) <fig2-definite>

=== The Law of Multiple Proportions

- *Law of multiple proportions* - when two elements form more than one compound, the masses of one element that combine with a fixed mass of the other are in a ratio of small whole numbers

This one sounds confusing, so let's do it with an example. Nitrogen and oxygen form a bunch of different compounds, including #ce("N2O"), NO and #ce("NO2"). If we take 1.00 g of nitrogen in each one and ask how much oxygen goes with it, we get 0.571 g, 1.14 g and 2.28 g. Those numbers look random until you divide them all by the smallest one:

$ 0.571 : 1.14 : 2.28 quad = quad 1 : 2 : 4 $

Notice in @fig2-multiple that each bar is exactly double the one before it. That only makes sense if oxygen comes in whole chunks (atoms). Going from #ce("N2O") to NO, each nitrogen atom goes from having half an oxygen to a whole oxygen, and going to #ce("NO2") it gets two.

#fig("figures/multiple.svg", [Three oxides of nitrogen. With 1.00 g of nitrogen in each one, the mass of oxygen goes 1 : 2 : 4, which is a small whole-number ratio], width: 95%) <fig2-multiple>

*Ex.* Carbon forms two oxides. In one, 1.000 g of carbon combines with 1.333 g of oxygen. In the other, 1.000 g of carbon combines with 2.666 g of oxygen. Do these follow the law of multiple proportions?

*Solution*

+ The mass of carbon is the same (1.000 g) in both, so just compare the oxygen:
  $ (2.666 "g O") / (1.333 "g O") = 2.000 $
+ That's a small whole number, so #ans[yes, it's a 2 : 1 ratio]. These are CO and #ce("CO2"), where #ce("CO2") has twice as much oxygen per carbon

== Evolution of Atomic Theory

Dalton thought atoms were solid little balls that couldn't be broken apart. Then over about 30 years, a few experiments showed that atoms actually have even smaller pieces inside them. The order everything happened in is laid out in @fig2-timeline.

#fig("figures/timeline.svg", [How the model of the atom changed from Dalton to Chadwick], width: 95%) <fig2-timeline>

=== Thomson and the Electron

J. J. Thomson worked with *cathode ray tubes*, which are glass tubes with almost all the air pumped out and a metal piece (electrode) at each end. When you put a high voltage across the electrodes, a glowing beam shoots from the negative electrode (the cathode) toward the other end.

The big question was what the beam is made of. In @fig2-cathode, Thomson put two charged plates around the beam. The beam bent toward the *positive* plate, and opposite charges attract, so the beam has to be made of negatively charged particles. He also bent the beam with magnets, and these particles were the same no matter what metal the cathode was made of. That meant they had to be inside every atom.

#fig("figures/cathode.svg", [Thomson's cathode ray tube. The beam bends toward the positive plate, so it's made of negative particles], width: 95%) <fig2-cathode>

- *Electron* - a tiny, negatively charged particle found in all atoms. Thomson called them "corpuscles", but the name electron stuck

By measuring how much the beam bent, Thomson found the *charge-to-mass ratio* of the electron:

$ e / m = 1.759 times 10^11 "C/kg" $

(C is the coulomb, the SI unit of charge.) This number is HUGE, which means electrons have a lot of charge for how little mass they have. It also turned out to be about 1800 times bigger than the same ratio for a hydrogen ion, so the electron had to be way lighter than a hydrogen atom.

=== Millikan and the Charge of the Electron

Thomson knew the ratio of charge to mass, but not either one by itself. Robert Millikan found the charge with his *oil drop experiment*, set up in @fig2-millikan.

+ Spray tiny drops of oil into a chamber. Some fall through a hole into the space between two metal plates
+ Hit the drops with X-rays, which knock electrons around and give the drops an electric charge
+ Change the voltage on the plates until a drop just hangs in the air without moving
+ When the drop is still, the electric force pulling it up exactly cancels gravity pulling it down. Since he could measure the drop's weight, he could work out its charge

#fig("figures/millikan.svg", [Millikan's oil drop experiment. A drop that hangs still has the electric force up equal to gravity down], width: 88%) <fig2-millikan>

What Millikan noticed was that every drop had a charge that was a whole-number multiple of one tiny number. As shown in @fig2-drops, all the charges land exactly on the lines for 1e, 2e, 3e and so on, and never in between. That smallest step is the charge of one electron:

$ e = 1.602 times 10^(-19) "C" $

So the electron's charge is −1.602 × 10#super[−19] C (it's negative). A drop with a charge of 4.81 × 10#super[−19] C just has 3 extra electrons on it.

#fig("figures/drops.svg", [Charges measured on different oil drops. Each one is a whole number times e, which shows that charge comes in packets the size of one electron. These drops are illustrative], width: 85%) <fig2-drops>

*Ex.* Use Millikan's charge and Thomson's charge-to-mass ratio to find the mass of an electron.

*Solution*

Dividing the charge by the charge-to-mass ratio leaves just the mass:

$ 1.602 times 10^(-19) #x("C") times (1 "kg") / (1.759 times 10^11 #x("C")) = #ans[$9.107 times 10^(-31)$ kg] $

That's incredibly small. You'd need about 10#super[30] electrons to get to a single kilogram!

=== Rutherford and the Nucleus

Since atoms are neutral overall but have negative electrons in them, there has to be positive charge somewhere too. Thomson guessed that an atom is a ball of positive charge with the electrons stuck in it, like raisins in a pudding. This is called the *plum pudding model*.

Ernest Rutherford tested this with the *gold foil experiment* (actually done by his students, Hans Geiger and Ernest Marsden). The setup is shown in @fig2-goldfoil.

+ A radioactive source shoots out *alpha particles*, which are small, heavy and positively charged
+ The alpha particles hit a sheet of gold foil that's only a few hundred atoms thick
+ A screen all the way around the foil flashes wherever an alpha particle lands, so you can see where each one went

#fig("figures/goldfoil.svg", [The gold foil experiment. Most alpha particles go straight through the foil, but some get deflected and a few bounce almost straight back], width: 88%) <fig2-goldfoil>

If the plum pudding model were right, the positive charge would be spread thin through the whole atom, so nothing would be strong enough to push a heavy alpha particle off course. Every alpha should go straight through, like on the left side of @fig2-models. And almost all of them did. But a tiny fraction got deflected at big angles, and a few bounced almost straight back. Rutherford said it was "as if you fired a 15-inch shell at a piece of tissue paper and it came back and hit you."

#fig("figures/models.svg", [What the plum pudding model predicts compared to what Rutherford actually saw. A tiny, dense, positive nucleus explains the rare big deflections], width: 95%) <fig2-models>

The only way to explain this is shown on the right of @fig2-models:

- *Nucleus* - a tiny, dense center of the atom that holds all of its positive charge and almost all of its mass
- Most of the atom is empty space where the electrons are. That's why most alpha particles go right through without touching anything
- An alpha particle only bounces back when it happens to head almost straight at a nucleus, which is rare because the nucleus is so small

=== Protons and Neutrons

- *Proton* - a positively charged particle in the nucleus. Its charge is exactly the same size as an electron's, just positive (+1.602 × 10#super[−19] C)
- *Neutron* - a particle in the nucleus with no charge and about the same mass as a proton. James Chadwick discovered it in 1932

Neutrons were found last because they have no charge, so they don't bend in electric fields and are hard to detect. But scientists knew something was missing, because atoms were heavier than their protons alone could explain. Helium has 2 protons, but it has about 4 times the mass of hydrogen, which only has 1. The 2 neutrons in helium make up the difference.

== Atomic Structure and Symbolism

An atom has a tiny nucleus made of protons and neutrons, with electrons moving around it. As shown in @fig2-atom, the nucleus is about 10#super[−15] m across, but the whole atom is about 10#super[−10] m across. That's 100,000 times bigger! If the nucleus were the size of a blueberry, the atom would be about a kilometer across. So the nucleus has almost all the mass, but the electrons take up almost all of the space.

#fig("figures/atom.svg", [The structure of an atom. The protons and neutrons are packed into a tiny nucleus, and the electrons spread out over a space about 100,000 times wider], width: 90%) <fig2-atom>

=== Subatomic Particles

The masses of these particles are SO small that grams are really annoying to use. Instead we use the *atomic mass unit*:

- *Atomic mass unit (amu)* - 1/12 of the mass of one carbon-12 atom. 1 amu = 1.6605 × 10#super[−24] g. It's also called a dalton (Da) or a unified atomic mass unit (u)

The three particles are compared in @tab2-particles. Protons and neutrons are both about 1 amu, and the electron is about 1800 times lighter. That's why we pretty much ignore electrons when we add up the mass of an atom.

#figure(
  table(
    columns: 5,
    align: (left, center, center, center, center),
    [*Particle*], [*Where it is*], [*Charge*], [*Mass (amu)*], [*Mass (g)*],
    [electron], [outside the nucleus], [−1], [0.00055], [9.109 × 10#super[−28]],
    [proton], [nucleus], [+1], [1.00727], [1.6726 × 10#super[−24]],
    [neutron], [nucleus], [0], [1.00866], [1.6749 × 10#super[−24]],
  ),
  caption: [The three subatomic particles. A charge of 1 here means 1.602 × 10#super[−19] C],
) <tab2-particles>

*Ex.* What is the mass of an electron in amu?

*Solution*

Start with the mass in kilograms that we found from Thomson and Millikan, then convert to grams and then to amu:

$ #xq($9.109 times 10^(-31)$, "kg") times (1000 #x("g")) / (1 #x("kg")) times (1 "amu") / (1.6605 times 10^(-24) #x("g")) = #ans[$5.486 times 10^(-4)$ amu] $

That's the 0.00055 amu in @tab2-particles. It's less than a thousandth of a proton!

=== Atomic Number and Mass Number

- *Atomic number (Z)* - the number of protons in the nucleus. This is what decides which element an atom is. Every carbon atom has 6 protons, and anything with 6 protons is carbon
- *Mass number (A)* - the total number of protons and neutrons in the nucleus
- *Number of neutrons* - mass number minus atomic number

$ A = Z + "number of neutrons" quad quad "neutrons" = A - Z $

A neutral atom has the same number of electrons as protons, so the charges cancel. When the numbers don't match, it's an ion:

- *Ion* - an atom (or group of atoms) with an overall charge, because it gained or lost electrons
- *Cation* - a positive ion. It LOST electrons, so it has more protons than electrons
- *Anion* - a negative ion. It GAINED electrons, so it has more electrons than protons

$ "charge" = "protons" - "electrons" $

A trick I use for remembering which is which: ca#strong[t]ion has a "t" in it that looks like a plus sign. And the protons NEVER change when an ion forms, only the electrons. If the protons changed, it would be a different element.

All of this gets packed into one symbol. In @fig2-symbol, the mass number goes on the top left, the atomic number on the bottom left and the charge on the top right. So #nuc[27][13][Al][3+] has 13 protons, 27 − 13 = 14 neutrons and 13 − 3 = 10 electrons. The atomic number is sometimes left off, since the symbol Al already tells you it's 13.

#fig("figures/symbol.svg", [How to read the symbol for an atom or ion. This one is an aluminum ion with 13 protons, 14 neutrons and 10 electrons], width: 80%) <fig2-symbol>

*Ex.* How many protons, neutrons and electrons are in #nuc[81][35][Br][−]?

*Solution*

+ Protons = atomic number = #ans[35]
+ Neutrons = A − Z = 81 − 35 = #ans[46]
+ The charge is −1, so it has one more electron than protons: 35 + 1 = #ans[36 electrons]

*Ex.* An ion has 16 protons, 18 neutrons and 18 electrons. Write its symbol.

*Solution*

+ 16 protons means the element is sulfur (S)
+ Mass number = 16 + 18 = 34
+ Charge = 16 − 18 = −2
+ So it's #ans[#nuc[34][16][S][2−]]

=== Isotopes

- *Isotopes* - atoms of the same element (same number of protons) with different numbers of neutrons, so they have different masses

This is where Dalton was wrong. Not every atom of an element has the same mass! Isotopes are usually named with the mass number after the element, like carbon-12 and carbon-14, or #nuc[12][][C] and #nuc[14][][C].

Hydrogen is the only element whose isotopes get their own names. In @fig2-hisotopes, every one of them has 1 proton and 1 electron, which is why they're all hydrogen. They only differ in neutrons. Almost all hydrogen is protium, with no neutrons at all.

#fig("figures/hisotopes.svg", [The three isotopes of hydrogen. They all have 1 proton, but 0, 1 or 2 neutrons. The percents are how common each one is in nature], width: 88%) <fig2-hisotopes>

Isotopes of an element act basically the same in chemical reactions, because chemistry is all about the electrons, and isotopes have the same number of electrons. The only big difference is mass (and some isotopes, like tritium and carbon-14, are radioactive).

=== Average Atomic Mass

Because most elements are a mix of isotopes, the mass on the periodic table is an average. But it's NOT a normal average where you add them up and divide by how many there are. It's a *weighted average*, where each isotope counts according to how common it is.

$ "average atomic mass" = sum ("fractional abundance" times "isotope mass") $

The fractional abundance is just the percent divided by 100 (so 75.76% becomes 0.7576).

*Ex.* Chlorine is 75.76% #nuc[35][][Cl] (34.969 amu) and 24.24% #nuc[37][][Cl] (36.966 amu). What is its average atomic mass?

*Solution*

$ (0.7576)(34.969 "amu") + (0.2424)(36.966 "amu") = 26.493 + 8.960 = #ans[35.45 amu] $

That matches the 35.45 on the periodic table. Notice the answer is a lot closer to 35 than 37. That's because about three quarters of chlorine atoms are chlorine-35. The way I picture it is in @fig2-weighted. If you put the isotopes on a seesaw with the heavier "weight" for the more common one, the average is where it balances. It's NOT 36, which is right in the middle.

#fig("figures/weighted.svg", [The average atomic mass of chlorine is the balance point of its isotopes, weighted by how common each one is. Chlorine-35 is three times as common, so the average is pulled toward 35], width: 85%) <fig2-weighted>

*Ex.* Boron is 19.9% #nuc[10][][B] (10.0129 amu) and 80.1% #nuc[11][][B] (11.0093 amu). What is the average atomic mass of boron?

*Solution*

$ (0.199)(10.0129 "amu") + (0.801)(11.0093 "amu") = 1.99 + 8.82 = #ans[10.8 amu] $

The periodic table says 10.81, which is the same thing with one more digit.

You can also go backwards and use the average to find the abundances. Since all the fractions have to add up to 1, call one of them $x$ and the other one $1 - x$.

*Ex.* Copper has two isotopes: #nuc[63][][Cu] (62.9296 amu) and #nuc[65][][Cu] (64.9278 amu). Its average atomic mass is 63.546 amu. What percent of copper is copper-63?

*Solution*

+ Let $x$ be the fraction that is copper-63, so the fraction of copper-65 is $1 - x$:
  $ 62.9296 x + 64.9278 (1 - x) = 63.546 $
+ Multiply out and collect the $x$ terms:
  $ 64.9278 - 1.9982 x = 63.546 quad arrow.r.long quad x = (64.9278 - 63.546) / 1.9982 = 0.6915 $
+ So copper is #ans[69.15% copper-63] (and 30.85% copper-65)
+ Quick check: the average (63.546) is closer to 63 than to 65, so there should be more copper-63. And there is!

=== Mass Spectrometry

The masses and percents of isotopes are measured with a *mass spectrometer*. The steps are in @fig2-massspec:

+ Turn the sample into a gas and knock electrons off to make positive ions
+ Speed the ions up with an electric field
+ Send them through a magnet, which bends their path. Lighter ions bend more and heavier ions bend less, so they get separated by mass
+ A detector counts how many ions of each mass come through

#fig("figures/massspec.svg", [A mass spectrometer. The magnet bends lighter ions more than heavier ions, so each mass lands in a different spot], width: 92%) <fig2-massspec>

The output is a *mass spectrum*, which is a graph of how much of each mass there is. The one for magnesium is in @fig2-mgspec. There are three peaks, one for each isotope, and magnesium-24 is by far the tallest. The weighted average works out to 24.31 amu, so the dashed line sits right next to the magnesium-24 peak.

#fig("figures/mgspec.svg", [The mass spectrum of magnesium. Each bar is one isotope, and the average atomic mass (24.31 amu) is pulled toward magnesium-24, the most common one], width: 75%) <fig2-mgspec>

== Chemical Formulas

- *Molecular formula* - shows the actual number of each kind of atom in one molecule, using subscripts (#ce("H2O") has 2 H and 1 O). A subscript of 1 isn't written
- *Structural formula* - shows which atoms are bonded to which, with lines for the bonds
- *Ball-and-stick model* - a 3D model where atoms are balls and bonds are sticks
- *Space-filling model* - a 3D model where the atoms are drawn at their real relative sizes, squished together like they really are in the molecule

These are all different ways of showing the same molecule, and @fig2-reps lines them up for water and methane. The molecular formula tells you the least (just what's in it). The structural formula adds what's connected to what. The models show the actual 3D shape, which turns out to matter a LOT (water is bent, not a straight line, and methane is a 3D pyramid shape called a tetrahedron).

#fig("figures/reps.svg", [Four ways to show the same molecule. Each one shows a bit more about how the atoms are arranged in space], width: 95%) <fig2-reps>

=== Elements That Come as Molecules

Some elements don't exist as single atoms. They come as molecules of 2 or more of the same atom:

- *Diatomic molecule* - a molecule made of exactly 2 atoms

There are 7 elements that are diatomic as elements: #ce("H2"), #ce("N2"), #ce("O2"), #ce("F2"), #ce("Cl2"), #ce("Br2") and #ce("I2"). *MEMORIZE THEM!!!* You'll need them every time you write an equation with one of these elements in it. As shown in @fig2-diatomic, they make a "7" shape on the periodic table that starts at nitrogen (element 7), plus hydrogen up in the corner. Phosphorus and sulfur form bigger molecules, #ce("P4") and #ce("S8").

#fig("figures/diatomic.svg", [The seven diatomic elements (blue) and the two elements that form bigger molecules (orange)], width: 92%) <fig2-diatomic>

So if a question says "oxygen gas", it means #ce("O2"), not O. And the subscript matters: #ce("O2") is the oxygen we breathe, but #ce("O3") is ozone, which is a completely different substance.

=== Empirical Formulas

- *Empirical formula* - the simplest whole-number ratio of the atoms in a compound

To get the empirical formula from a molecular formula, divide all the subscripts by the biggest number that goes into all of them. In @fig2-empirical, formaldehyde (#ce("CH2O")), acetic acid (#ce("C2H4O2")) and glucose (#ce("C6H12O6")) are three totally different compounds, but they all reduce to the same 1 : 2 : 1 ratio, so they have the same empirical formula, #ce("CH2O").

#fig("figures/empirical.svg", [Three different compounds with the same empirical formula, #ce("CH2O"). Dividing each molecular formula by the right number gives the same ratio], width: 88%) <fig2-empirical>

*Ex.* What are the empirical formulas of hydrogen peroxide (#ce("H2O2")), octane (#ce("C8H18")), benzene (#ce("C6H6")) and water (#ce("H2O"))?

*Solution*

+ #ce("H2O2"): divide by 2 to get #ans[HO]
+ #ce("C8H18"): divide by 2 to get #ans[#ce("C4H9")]
+ #ce("C6H6"): divide by 6 to get #ans[CH]
+ #ce("H2O"): nothing divides into 2 and 1, so it's already #ans[#ce("H2O")]

A lot of the time, the molecular formula is just the empirical formula times a whole number. We will use this in Chapter 3 to figure out molecular formulas from lab data.

=== Isomers

- *Isomers* - compounds with the same molecular formula but different arrangements of atoms

This is why molecular formulas don't tell the whole story. In @fig2-isomers, ethanol and dimethyl ether both have the formula #ce("C2H6O"), with 2 carbons, 6 hydrogens and 1 oxygen. But in ethanol the oxygen is on the end with an H attached to it, and in dimethyl ether it's in the middle between the two carbons. That one change makes ethanol a liquid that boils at 78 °C and dimethyl ether a gas that boils at −24 °C. Same atoms, completely different substances!

#fig("figures/isomers.svg", [Ethanol and dimethyl ether are isomers. They have the same formula, #ce("C2H6O"), but the atoms are connected differently, so their properties are different], width: 92%) <fig2-isomers>

== The Periodic Table

By the 1860s, about 60 elements were known, and chemists were trying to find patterns in them. Dmitri Mendeleev in Russia and Lothar Meyer in Germany both lined up the elements in order of atomic mass and noticed that similar properties kept repeating at regular intervals.

Mendeleev gets most of the credit because he was bold about it. When an element didn't fit where it was supposed to go, he left a *gap* in his table and predicted that an element nobody had found yet would fill it. He even predicted what its properties would be. One gap was below silicon, and he called the missing element "eka-silicon". When germanium was discovered 15 years later, it matched his predictions really well, as you can see in @tab2-eka.

#figure(
  table(
    columns: 3,
    align: (left, center, center),
    [*Property*], [*Eka-silicon (predicted, 1871)*], [*Germanium (found, 1886)*],
    [atomic mass], [72], [72.63],
    [density], [5.5 g/#ce("cm^3")], [5.32 g/#ce("cm^3")],
    [formula of its oxide], [#ce("EsO2")], [#ce("GeO2")],
    [formula of its chloride], [#ce("EsCl4")], [#ce("GeCl4")],
    [boiling point of the chloride], [a little under 100 °C], [87 °C],
    [density of the chloride], [1.9 g/mL], [1.88 g/mL],
  ),
  caption: [Mendeleev's predictions for eka-silicon compared to the real germanium. The germanium values are modern ones],
) <tab2-eka>

- *Periodic law* - the properties of the elements are periodic functions of their atomic numbers

Today the table is in order of *atomic number*, not atomic mass. Mendeleev used mass because protons hadn't been discovered yet, and a few pairs of elements end up flipped if you go by mass (tellurium is heavier than iodine, but it comes first).

=== Reading the Periodic Table

Each element gets its own box, like the one for carbon in @fig2-elembox. The atomic number is on top, then the symbol, then the name and the average atomic mass. Some tables leave the name off or put the numbers in different spots, but the atomic number is always the whole number and the mass is always the one with decimals.

#fig("figures/elembox.svg", [The box for carbon on the periodic table], width: 70%) <fig2-elembox>

The table itself is set up in rows and columns:

- *Period* - a horizontal row. There are 7
- *Group* (or family) - a vertical column. There are 18, numbered 1 to 18 from left to right. Elements in the same group have similar chemical properties
- *Main-group elements* (or representative elements) - groups 1, 2 and 13 to 18
- *Transition metals* - groups 3 to 12, the block in the middle
- *Inner transition metals* - the two rows that are usually pulled out and put at the bottom of the table. The top row is the *lanthanides* and the bottom row is the *actinides*. They really belong in periods 6 and 7 (where the stars are), but the table would be way too wide if we left them in

Some groups have names that come up all the time, and they're colored in @fig2-ptregions:

- *Group 1* - alkali metals (Li, Na, K, ...). Hydrogen is in group 1, but it's NOT an alkali metal
- *Group 2* - alkaline earth metals (Be, Mg, Ca, ...)
- *Group 15* - pnictogens (N, P, As, ...)
- *Group 16* - chalcogens (O, S, Se, ...)
- *Group 17* - halogens (F, Cl, Br, I, ...)
- *Group 18* - noble gases (He, Ne, Ar, ...). They barely react with anything

#fig("figures/ptregions.svg", [The periodic table by groups and periods, with the named families colored in], width: 95%) <fig2-ptregions>

Remember from Chapter 1 that metals are on the left of the staircase line and nonmetals are on the right. That's going to matter a lot in the next section, because whether an element is a metal or a nonmetal decides what kind of compound it makes.

== Ionic and Molecular Compounds

There are two main ways atoms hold together in compounds. They can transfer electrons and make ions that stick together (ionic compounds), or they can share electrons (molecular compounds).

=== Forming Ions

Atoms gain or lose electrons to end up with the same number of electrons as the nearest noble gas. Noble gases are super stable (that's why they don't react), so other atoms "want" that same electron count.

- *Metals* LOSE electrons and form *cations*
- *Nonmetals* GAIN electrons and form *anions*

Let's look at sodium and chlorine in @fig2-ions. Sodium has 11 electrons, which is one more than neon (10). It loses that extra electron to become #ce("Na^+"). Chlorine has 17 electrons, which is one less than argon (18), so it gains one to become #ce("Cl^-"). Notice that the nucleus (11+ and 17+) doesn't change at all. Only the electrons move.

#fig("figures/ions.svg", [Sodium loses an electron to match neon, and chlorine gains an electron to match argon. The red electron is the one that gets lost or gained. The electrons are drawn in rings just to count them (the real arrangement comes in Chapter 6)], width: 92%) <fig2-ions>

This means you can predict the charge of most main-group ions just from their group, as shown in @fig2-charges:

- *Group 1* - lose 1 electron, so +1 (#ce("Na^+"), #ce("K^+"))
- *Group 2* - lose 2 electrons, so +2 (#ce("Mg^2+"), #ce("Ca^2+"))
- *Group 13* - aluminum loses 3, so #ce("Al^3+")
- *Group 15* - gain 3 electrons, so −3 (#ce("N^3-"), #ce("P^3-"))
- *Group 16* - gain 2 electrons, so −2 (#ce("O^2-"), #ce("S^2-"))
- *Group 17* - gain 1 electron, so −1 (#ce("F^-"), #ce("Cl^-"))
- *Group 18* - already stable, so they don't form ions

#fig("figures/charges.svg", [The usual charges of main-group ions. The charge depends on the group. Transition metals can have more than one charge, so you can't just read it off the table], width: 95%) <fig2-charges>

A shortcut for the nonmetals: charge = group number − 18. So oxygen in group 16 is 16 − 18 = −2. For the metals in groups 1 and 2, the charge is just the group number.

Transition metals are the annoying ones. A lot of them can form more than one ion (iron can be #ce("Fe^2+") or #ce("Fe^3+")), so you have to figure out the charge from the compound, which we will do in the nomenclature section.

=== Polyatomic Ions

- *Polyatomic ion* - a group of atoms that are bonded together and have an overall charge. The whole group acts like one ion

The most common ones are in @tab2-polyatomic. These have to be *MEMORIZED!!!* There's no way around it. A few patterns make it easier though:

- Most of them are *oxyanions*, which are negative ions with oxygen in them
- If an element makes two oxyanions, the one with more oxygen ends in *-ate* and the one with less oxygen ends in *-ite* (nitrate #ce("NO3^-") and nitrite #ce("NO2^-"), sulfate #ce("SO4^2-") and sulfite #ce("SO3^2-")). The charge stays the same, only the number of oxygens changes
- Sticking an H on the front adds +1 to the charge and the name gets "hydrogen" in front (carbonate #ce("CO3^2-") becomes hydrogen carbonate #ce("HCO3^-"))
- Ammonium (#ce("NH4^+")) and hydronium (#ce("H3O^+")) are the only common positive ones

#figure(
  table(
    columns: 4,
    align: (left, left, left, left),
    [*Name*], [*Formula*], [*Name*], [*Formula*],
    [ammonium], [#ce("NH4^+")], [nitrate], [#ce("NO3^-")],
    [hydronium], [#ce("H3O^+")], [nitrite], [#ce("NO2^-")],
    [hydroxide], [#ce("OH^-")], [sulfate], [#ce("SO4^2-")],
    [peroxide], [#ce("O2^2-")], [hydrogen sulfate], [#ce("HSO4^-")],
    [cyanide], [#ce("CN^-")], [sulfite], [#ce("SO3^2-")],
    [acetate], [#ce("CH3COO^-") or #ce("C2H3O2^-")], [phosphate], [#ce("PO4^3-")],
    [carbonate], [#ce("CO3^2-")], [hydrogen phosphate], [#ce("HPO4^2-")],
    [hydrogen carbonate (bicarbonate)], [#ce("HCO3^-")], [dihydrogen phosphate], [#ce("H2PO4^-")],
    [permanganate], [#ce("MnO4^-")], [perchlorate], [#ce("ClO4^-")],
    [chromate], [#ce("CrO4^2-")], [chlorate], [#ce("ClO3^-")],
    [dichromate], [#ce("Cr2O7^2-")], [chlorite], [#ce("ClO2^-")],
    [oxalate], [#ce("C2O4^2-")], [hypochlorite], [#ce("ClO^-")],
  ),
  caption: [Common polyatomic ions. *MEMORIZE* these!!!],
) <tab2-polyatomic>

=== Formulas of Ionic Compounds

- *Ionic compound* - a compound made of cations and anions held together by the attraction between opposite charges (*ionic bonds*). Usually a metal with a nonmetal

The rule for writing the formula is that the compound has to be *neutral overall*. The total positive charge has to cancel the total negative charge. These are the steps I use:

+ Write the cation first and the anion second
+ Find how many of each ion you need so the charges add up to zero (the lowest common multiple of the two charges helps here)
+ Write those numbers as subscripts. If you need more than one of a polyatomic ion, put it in parentheses

In @fig2-chargebal, aluminum is #ce("Al^3+") and oxide is #ce("O^2-"). The smallest number both 3 and 2 go into is 6, so we need 2 aluminum ions (+6) and 3 oxide ions (−6), which gives #ce("Al2O3"). For calcium phosphate, 3 calcium ions (+6) cancel 2 phosphate ions (−6), so it's #ce("Ca3(PO4)2"). The parentheses are important here. #ce("Ca3PO42") would mean 42 oxygens, which is nonsense.

#fig("figures/chargebal.svg", [Balancing the charges to get the formula of an ionic compound. The positive and negative charges have to add up to zero], width: 88%) <fig2-chargebal>

A shortcut is the *criss-cross method*: the number from one ion's charge becomes the subscript on the other ion. For #ce("Al^3+") and #ce("O^2-"), the 3 goes on O and the 2 goes on Al, giving #ce("Al2O3"). Just make sure you reduce at the end. #ce("Mg^2+") and #ce("O^2-") would criss-cross to #ce("Mg2O2"), but the formula is actually MgO.

*Ex.* Write the formula of the ionic compound formed from each pair:

(a) magnesium and nitrogen #h(2em) (b) ammonium and sulfate #h(2em) (c) iron(III) and oxide

*Solution*

+ #ce("Mg^2+") and #ce("N^3-"): the lowest common multiple of 2 and 3 is 6, so 3 Mg (+6) and 2 N (−6). #ans[#ce("Mg3N2")]
+ #ce("NH4^+") and #ce("SO4^2-"): we need 2 ammonium ions to cancel one sulfate. #ans[#ce("(NH4)2SO4")]
+ #ce("Fe^3+") and #ce("O^2-"): same idea as aluminum oxide. #ans[#ce("Fe2O3")]

=== Ionic Compounds Don't Have Molecules

This is a really important point. An ionic compound isn't made of separate molecules. It's a huge 3D grid of ions called a *crystal lattice*, where every ion is surrounded by ions of the opposite charge. In @fig2-nacl, there's no single "NaCl molecule" you can point to. Each #ce("Na^+") is touching several #ce("Cl^-") ions and the other way around.

#fig("figures/nacl.svg", [A slice of a sodium chloride crystal. The ions alternate in a grid, so NaCl only tells you the ratio of the ions (1 : 1)], width: 88%) <fig2-nacl>

So the formula of an ionic compound is always an empirical formula. It only gives the simplest ratio of the ions.

- *Formula unit* - the smallest whole-number ratio of ions in an ionic compound (one formula unit of NaCl is 1 #ce("Na^+") and 1 #ce("Cl^-")). We say formula unit instead of molecule for ionic compounds

=== Molecular Compounds

- *Molecular compound* (or covalent compound) - a compound made of separate, neutral molecules, where the atoms are held together by sharing electrons (*covalent bonds*). Usually made of only nonmetals

Water, carbon dioxide, ammonia and sugar are all molecular. For these, the formula IS the molecular formula, so #ce("C6H12O6") really is what one glucose molecule has in it (unlike ionic formulas, where we always reduce).

The two types of compounds act really differently, which is summarized in @tab2-ionicmol.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    [], [*Ionic*], [*Molecular*],
    [usually made of], [a metal + a nonmetal], [only nonmetals],
    [electrons are], [transferred (makes ions)], [shared],
    [smallest unit], [formula unit], [molecule],
    [state at room temp], [solid], [solid, liquid or gas],
    [melting point], [high (NaCl melts at 801 °C)], [usually low (ice melts at 0 °C)],
    [conducts electricity], [when melted or dissolved], [usually not],
  ),
  caption: [Ionic compounds compared to molecular compounds],
  placement: top,
) <tab2-ionicmol>

Ionic compounds conduct electricity when they're melted or dissolved in water because the ions can move around and carry charge. As a solid, the ions are locked in place, so they don't conduct.

#block(breakable: false)[
*Ex.* Predict whether each compound is ionic or molecular: KI, #ce("NH3"), #ce("CO2"), #ce("NH4NO3"), #ce("FeCl3")

*Solution*

+ KI: K is a metal and I is a nonmetal, so #ans[ionic]
+ #ce("NH3"): N and H are both nonmetals, so #ans[molecular]
+ #ce("CO2"): C and O are both nonmetals, so #ans[molecular]
+ #ce("NH4NO3"): every element in it is a nonmetal, BUT it's made of the ions #ce("NH4^+") and #ce("NO3^-"), so it's #ans[ionic]. This is the tricky one. If you see ammonium, it's ionic!
+ #ce("FeCl3"): Fe is a metal and Cl is a nonmetal, so #ans[ionic]
]

== Chemical Nomenclature

- *Nomenclature* - the system of rules for naming compounds, so that every compound has one name and every name points to one compound

The first step is always figuring out what type of compound it is, because each type has its own rules. I follow the flowchart in @fig2-naming. Does it have a metal (or ammonium) in it? Then it's ionic. If not, it's molecular, unless it starts with H and is dissolved in water, in which case it's an acid.

#fig("figures/naming.svg", [How to decide which naming rules to use], width: 95%) <fig2-naming>

=== Naming Ionic Compounds

The name is just the cation's name followed by the anion's name.

- *Monatomic cation* - just the name of the element (#ce("Na^+") is sodium, #ce("Ca^2+") is calcium)
- *Monatomic anion* - the root of the element's name with *-ide* on the end (#ce("Cl^-") is chloride, #ce("O^2-") is oxide, #ce("N^3-") is nitride, #ce("S^2-") is sulfide)
- *Polyatomic ion* - use its name from @tab2-polyatomic

Some examples:

- NaCl - sodium chloride
- #ce("CaF2") - calcium fluoride. NOT "calcium difluoride"! Ionic names never use prefixes, since the charges already tell you how many of each ion there are
- #ce("Al2O3") - aluminum oxide
- #ce("K2CO3") - potassium carbonate
- #ce("(NH4)2SO4") - ammonium sulfate
- #ce("Mg(OH)2") - magnesium hydroxide

=== Metals with More Than One Charge

When the metal can have more than one charge (mostly the transition metals), the name has to say which one it is. We put the charge in Roman numerals in parentheses right after the metal. This is called the *Stock system*. So #ce("FeCl2") is iron(II) chloride and #ce("FeCl3") is iron(III) chloride. Without the numeral, "iron chloride" could mean either one.

The tricky part is that the formula doesn't show the charge. You have to work it out backwards from the anion, since the total charge has to be zero.

*Ex.* Name #ce("FeCl3"), CuO, #ce("Cu2O") and #ce("PbO2").

*Solution*

+ #ce("FeCl3"): 3 chlorides are 3 × (−1) = −3, so the iron has to be +3. #ans[iron(III) chloride]
+ CuO: 1 oxide is −2, so the copper is +2. #ans[copper(II) oxide]
+ #ce("Cu2O"): 1 oxide is −2, split between 2 coppers, so each is +1. #ans[copper(I) oxide]
+ #ce("PbO2"): 2 oxides are −4, so the lead is +4. #ans[lead(IV) oxide]

There's also an older system you'll still see on bottles and in older books. It uses the Latin name of the metal with *-ous* for the lower charge and *-ic* for the higher charge. Both systems are in @tab2-variable. Mercury(I) is weird because it comes as a pair, #ce("Hg2^2+"), so mercury(I) chloride is #ce("Hg2Cl2"), not HgCl.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    [*Ion*], [*Stock name*], [*Older name*],
    [#ce("Cr^2+")], [chromium(II)], [chromous],
    [#ce("Cr^3+")], [chromium(III)], [chromic],
    [#ce("Fe^2+")], [iron(II)], [ferrous],
    [#ce("Fe^3+")], [iron(III)], [ferric],
    [#ce("Cu^+")], [copper(I)], [cuprous],
    [#ce("Cu^2+")], [copper(II)], [cupric],
    [#ce("Sn^2+")], [tin(II)], [stannous],
    [#ce("Sn^4+")], [tin(IV)], [stannic],
    [#ce("Hg2^2+")], [mercury(I)], [mercurous],
    [#ce("Hg^2+")], [mercury(II)], [mercuric],
  ),
  caption: [Metal ions with more than one possible charge, named both ways],
) <tab2-variable>

You don't need a Roman numeral for metals that only ever have one charge, like the group 1 and group 2 metals, aluminum, zinc (#ce("Zn^2+")) and silver (#ce("Ag^+")). So it's just "zinc chloride", not "zinc(II) chloride".

=== Hydrates

- *Hydrate* - an ionic compound with water molecules built into its crystal. The water is written after a dot in the formula
- *Anhydrous* - the compound with the water removed

The number of waters gets a Greek prefix (from @tab2-prefixes) in front of the word "hydrate". So #ce("CuSO4·5H2O") is copper(II) sulfate pentahydrate. As shown in @fig2-hydrate, the hydrate is bright blue, but if you heat it the water leaves and you're left with white anhydrous #ce("CuSO4"). Other ones you might see are #ce("MgSO4·7H2O"), magnesium sulfate heptahydrate (Epsom salt), and #ce("CaSO4·2H2O"), calcium sulfate dihydrate (gypsum).

#fig("figures/hydrate.svg", [Heating copper(II) sulfate pentahydrate drives the water out, which turns the blue crystals into white anhydrous copper(II) sulfate], width: 80%) <fig2-hydrate>

=== Naming Molecular Compounds

Molecular compounds don't have charges to tell you how many of each atom there are, so the name has to say it directly with Greek prefixes. *MEMORIZE* the prefixes in @tab2-prefixes!!!

#figure(
  table(
    columns: 4,
    align: (center, left, center, left),
    [*Number*], [*Prefix*], [*Number*], [*Prefix*],
    [1], [mono-], [6], [hexa-],
    [2], [di-], [7], [hepta-],
    [3], [tri-], [8], [octa-],
    [4], [tetra-], [9], [nona-],
    [5], [penta-], [10], [deca-],
  ),
  caption: [Greek prefixes for naming molecular compounds and hydrates],
) <tab2-prefixes>

The rules for binary molecular compounds (two elements):

+ Name the first element normally, with a prefix for how many there are
+ Name the second element with *-ide* on the end, with a prefix
+ Don't use *mono-* on the first element (CO is carbon monoxide, not monocarbon monoxide)
+ If the prefix ends in a or o and the element starts with a vowel, drop the a or o (monoxide, not monooxide, and pentoxide, not pentaoxide)

Some examples:

- CO - carbon monoxide
- #ce("CO2") - carbon dioxide
- #ce("N2O4") - dinitrogen tetroxide
- #ce("PCl5") - phosphorus pentachloride
- #ce("SF6") - sulfur hexafluoride
- #ce("P4O10") - tetraphosphorus decoxide
- #ce("N2O") - dinitrogen monoxide (also called nitrous oxide, or laughing gas)

A few molecular compounds have common names that everybody just uses, like water (#ce("H2O")), ammonia (#ce("NH3")) and methane (#ce("CH4")). Nobody calls water "dihydrogen monoxide" unless they're making a joke.

Don't mix the two systems up! Prefixes are ONLY for molecular compounds. #ce("CaCl2") is calcium chloride (ionic, no prefixes), but #ce("SCl2") is sulfur dichloride (molecular, prefixes).

=== Naming Acids

- *Acid* - for now, a compound that makes #ce("H^+") ions when it dissolves in water. Its formula usually starts with H. We will go a lot deeper into acids in Chapter 4 and Chapter 14

Acids are named based on the anion that's left after you take the H off.

*Binary acids* (H plus a nonmetal, with no oxygen): use *hydro-* + the root + *-ic acid*. So HCl dissolved in water is hydrochloric acid. The "(aq)" matters here, because pure HCl gas is just called hydrogen chloride. It's only an acid when it's dissolved.

*Oxyacids* (H plus an oxyanion): there's no hydro-. The ending of the acid comes from the ending of the anion:

- *-ate* anion becomes an *-ic* acid (sulfate → sulfuric acid, nitrate → nitric acid)
- *-ite* anion becomes an *-ous* acid (sulfite → sulfurous acid, nitrite → nitrous acid)

The way I remember it is "I *ate* something #strong[ic]ky", and the *-ite* one is the other one. Some common acids are listed in @tab2-acids.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    [*Formula*], [*Anion*], [*Acid name*],
    [#ce("HF(aq)")], [fluoride, #ce("F^-")], [hydrofluoric acid],
    [#ce("HCl(aq)")], [chloride, #ce("Cl^-")], [hydrochloric acid],
    [#ce("HBr(aq)")], [bromide, #ce("Br^-")], [hydrobromic acid],
    [#ce("HI(aq)")], [iodide, #ce("I^-")], [hydroiodic acid],
    [#ce("H2S(aq)")], [sulfide, #ce("S^2-")], [hydrosulfuric acid],
    [#ce("HNO3")], [nitrate, #ce("NO3^-")], [nitric acid],
    [#ce("HNO2")], [nitrite, #ce("NO2^-")], [nitrous acid],
    [#ce("H2SO4")], [sulfate, #ce("SO4^2-")], [sulfuric acid],
    [#ce("H2SO3")], [sulfite, #ce("SO3^2-")], [sulfurous acid],
    [#ce("H3PO4")], [phosphate, #ce("PO4^3-")], [phosphoric acid],
    [#ce("H2CO3")], [carbonate, #ce("CO3^2-")], [carbonic acid],
    [#ce("CH3COOH")], [acetate, #ce("CH3COO^-")], [acetic acid],
  ),
  caption: [Common binary acids and oxyacids and the anions they come from],
) <tab2-acids>

Notice that the number of H's in the acid is just whatever it takes to cancel the anion's charge. Sulfate is −2, so sulfuric acid has 2 H's (#ce("H2SO4")). Phosphate is −3, so phosphoric acid has 3.

Some elements make a whole series of oxyanions with different numbers of oxygens. Chlorine has four of them, and they're lined up in @fig2-oxyanions. The two in the middle follow the normal -ate/-ite rule (chlorate and chlorite). The one with one MORE oxygen than chlorate gets *per-* on the front (perchlorate), and the one with one LESS oxygen than chlorite gets *hypo-* (hypochlorite). The acids keep the per- and hypo- and just switch the ending. Bromine and iodine work the same way (bromate, periodate, ...).

#fig("figures/oxyanions.svg", [The four oxyanions of chlorine and their acids. Going up the list adds one oxygen each time, but the charge stays −1], width: 90%) <fig2-oxyanions>

*Ex.* Name each compound: #ce("SnF2"), #ce("N2O3"), #ce("HBr(aq)"), #ce("HClO"), #ce("Ca(NO2)2"), #ce("Hg2Cl2")

*Solution*

+ #ce("SnF2"): tin is a metal with more than one charge. 2 fluorides are −2, so tin is +2. #ans[tin(II) fluoride]
+ #ce("N2O3"): only nonmetals, so use prefixes. #ans[dinitrogen trioxide]
+ #ce("HBr(aq)"): a binary acid. #ans[hydrobromic acid]
+ #ce("HClO"): the anion is #ce("ClO^-"), hypochlorite, so the -ite becomes -ous. #ans[hypochlorous acid]
+ #ce("Ca(NO2)2"): calcium only forms #ce("Ca^2+"), and #ce("NO2^-") is nitrite. #ans[calcium nitrite]
+ #ce("Hg2Cl2"): 2 chlorides are −2, shared by the #ce("Hg2^2+") pair, so each mercury is +1. #ans[mercury(I) chloride]

*Ex.* Write the formula for each one: sodium hydrogen carbonate, iron(II) sulfate, sulfur trioxide, perchloric acid

*Solution*

+ #ce("Na^+") and #ce("HCO3^-") cancel 1 to 1. #ans[#ce("NaHCO3")] (this is baking soda)
+ #ce("Fe^2+") and #ce("SO4^2-") cancel 1 to 1. #ans[#ce("FeSO4")]
+ Molecular, and tri- means 3 oxygens. #ans[#ce("SO3")]
+ Per-...-ic means it comes from perchlorate, #ce("ClO4^-"), which needs one H. #ans[#ce("HClO4")]

#heading(level: 2, numbering: none)[Chapter 2 Summary] <summary2>

The calculations from this chapter:

- *Neutrons* - neutrons = A − Z (mass number minus atomic number)
- *Charge of an ion* - charge = protons − electrons
- *Average atomic mass* - add up (fractional abundance × isotope mass) for every isotope
- *Abundance from the average* - call one fraction $x$ and the other $1 - x$, then solve
- *Ionic formulas* - pick the number of each ion so the charges add up to zero, then reduce

The things to *MEMORIZE!!!*

- *Dalton's atomic theory* - atoms are the building blocks, compounds are whole-number ratios, and reactions rearrange atoms (@fig2-dalton)
- *Who found what* - Thomson the electron, Millikan its charge, Rutherford the nucleus, Chadwick the neutron (@fig2-timeline)
- *Subatomic particles* - proton +1 and about 1 amu, neutron 0 and about 1 amu, electron −1 and about 0 amu (@tab2-particles)
- *Diatomic elements* - #ce("H2"), #ce("N2"), #ce("O2"), #ce("F2"), #ce("Cl2"), #ce("Br2"), #ce("I2") (@fig2-diatomic)
- *Group names* - alkali metals, alkaline earth metals, pnictogens, chalcogens, halogens, noble gases (@fig2-ptregions)
- *Ion charges* - group 1 is +1, group 2 is +2, Al is +3, then −3, −2, −1 for groups 15, 16 and 17 (@fig2-charges)
- *Polyatomic ions* - all of @tab2-polyatomic
- *Ionic vs. molecular* - metal (or ammonium) means ionic and no prefixes. Only nonmetals means molecular and prefixes (@tab2-prefixes)
- *Roman numerals* - only for metals with more than one charge (@tab2-variable)
- *Acids* - -ide becomes hydro-...-ic acid, -ate becomes -ic acid, -ite becomes -ous acid (@tab2-acids)
