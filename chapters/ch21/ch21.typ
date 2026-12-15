#import "/template.typ": *

#show: chapter.with(21)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]
// A nuclide with its mass number on top and its atomic number (or charge) on the bottom, like ²³⁸₉₂U.
#let nuc(a, z, s) = $attach(upright(#s), tl: #a, bl: #z)$
#let al = nuc("4", "2", "He")
#let el = nuc("0", "−1", "e")
#let po = nuc("0", "+1", "e")
#let ne = nuc("1", "0", "n")
#let pr = nuc("1", "1", "H")
#let ga = nuc("0", "0", "γ")
#let half = $t_(1\/2)$

= Nuclear Chemistry

Every chapter so far has been about *electrons*. Bonds, redox, acids and bases all come down to electrons moving around, and the nucleus just sits in the middle and never changes. A carbon atom stays a carbon atom no matter what reaction it's in. This chapter is the exception. *Nuclear chemistry* is about reactions that change the nucleus itself, so one element actually turns into a different element.

The plan for the chapter is in six steps. First we look at what holds a nucleus together and why some nuclei are stable and others aren't. Then we learn how to write and balance nuclear equations. Then we go through the different ways unstable nuclei break down, and how fast they do it (half-lives, which is first-order kinetics from Chapter 12 again). After that we get to the big energy stuff: making new elements, fission and fusion. Last, we look at how radioactive isotopes get used in medicine and everyday life, and what radiation does to the body.

== Nuclear Structure and Stability

A nucleus is made of *protons* and *neutrons*, and together they're called *nucleons*. Two numbers describe it (Chapter 2):

- *Atomic number (Z)* - the number of protons, which decides what element it is
- *Mass number (A)* - the number of protons plus neutrons, so the number of neutrons is $N = A - Z$

A specific nucleus with a specific A and Z is called a *nuclide*. We write it with A on the top left and Z on the bottom left, like #nuc("14", "6", "C") for carbon-14 (6 protons, 8 neutrons). We can also just write C-14 or carbon-14, since the symbol already tells us Z.

The nucleus is *tiny*. It's about $10^(-15)$ m across, while the whole atom is about $10^(-10)$ m across, so the atom is about 100,000 times wider than its nucleus. But almost all the mass is in the nucleus, which makes nuclear matter crazy dense: about $1.8 times 10^14$ g/cm#super[3]. For comparison, water is 1 g/cm#super[3] and iridium, the densest element, is 22.6 g/cm#super[3]. If you squished the whole Earth down to nuclear density, it would only be about 200 m across.

*Ex.* A neutron star is basically a giant nucleus. One has a mass of 2.4 solar masses (1 solar mass = $1.99 times 10^30$ kg) and a diameter of 26 km. How does its density compare to a uranium-235 nucleus, which has a mass of 235 amu and a diameter of about 15 fm (1 fm = $10^(-15)$ m)? Use 1 amu = $1.661 times 10^(-27)$ kg.

*Solution*

+ Mass of the star:
  $ 2.4 #x("solar masses") times (1.99 times 10^30 "kg")/(1 #x("solar mass")) = 4.78 times 10^30 "kg" $
+ Volume of the star. The radius is half the diameter, so r = 13 km = $1.3 times 10^4$ m:
  $ V = 4/3 pi r^3 = 4/3 pi (1.3 times 10^4 "m")^3 = 9.20 times 10^12 "m"^3 $
+ Density of the star:
  $ rho = (4.78 times 10^30 "kg")/(9.20 times 10^12 "m"^3) = 5.2 times 10^17 "kg/m"^3 $
+ Mass of the U-235 nucleus:
  $ 235 #x("amu") times (1.661 times 10^(-27) "kg")/(1 #x("amu")) = 3.90 times 10^(-25) "kg" $
+ Volume of the nucleus, with $r = 7.5 times 10^(-15)$ m:
  $ V = 4/3 pi (7.5 times 10^(-15) "m")^3 = 1.77 times 10^(-42) "m"^3 $
+ Density of the nucleus:
  $ rho = (3.90 times 10^(-25) "kg")/(1.77 times 10^(-42) "m"^3) = 2.2 times 10^17 "kg/m"^3 $

#align(center)[#ans[the neutron star is about 2.4 times denser than the U-235 nucleus]]

Both numbers are in the $10^17$ range, which is exactly why a neutron star counts as "nuclear matter". A teaspoon of it would weigh about a billion tons.

==== The Strong Nuclear Force

Here's the weird part. A nucleus has a bunch of protons packed right next to each other, and they're all positive. Like charges repel, and at $10^(-15)$ m that repulsion is huge. So why doesn't every nucleus just fly apart?

Something stronger holds it together: the *strong nuclear force*. It's one of the four fundamental forces (the others are gravity, electromagnetism and the weak nuclear force). It pulls nucleons together, protons and neutrons alike, and it's way stronger than the electrostatic repulsion. The catch is that it only works over really short distances, around $10^(-15)$ m, so basically only between nucleons that are touching. Past that, it drops to almost nothing. Keep that in mind, because it's the reason big nuclei get unstable.

=== Nuclear Binding Energy

If you add up the masses of the protons, neutrons and electrons in an atom, you get *more* than the atom actually weighs. Take helium-4. It has 2 protons, 2 neutrons and 2 electrons:

$ 2(1.00728 "amu") + 2(1.00866 "amu") + 2(0.00055 "amu") = 4.03298 "amu" $

But a He-4 atom has a measured mass of 4.00260 amu. The difference is the *mass defect*:

$ "mass defect" = 4.03298 "amu" - 4.00260 "amu" = 0.03038 "amu" $

So where did the mass go? When the nucleons came together, some of the mass got turned into energy and released. Einstein's equation tells us how much:

$ E = m c^2 $

where c is the speed of light, $2.998 times 10^8$ m/s. Since $c^2$ is enormous, a tiny bit of mass is a *lot* of energy. This energy is the *nuclear binding energy*: the energy released when a nucleus forms from its protons and neutrons, which is also the energy it would take to rip the nucleus back apart into separate nucleons. Bigger binding energy means a more tightly held nucleus.

Nuclear energies are usually given in *mega-electron volts*, MeV:

$ 1 "eV" = 1.602 times 10^(-19) "J" #h(2em) 1 "MeV" = 1.602 times 10^(-13) "J" $

*Ex.* Find the binding energy of helium-4, per mole and per nucleus, using the mass defect of 0.03038 amu.

*Solution*

+ A mass defect of 0.03038 amu per atom is 0.03038 g per mole of atoms (same number, just like molar mass in Chapter 3). E = mc² needs kilograms, and 1 J = 1 kg·m#super[2]/s#super[2]:
  $ (0.03038 #x("g"))/("mol") times (1 "kg")/(1000 #x("g")) times (2.998 times 10^8 "m/s")^2 = 2.731 times 10^12 "J/mol" $
+ Per nucleus, divide by Avogadro's number:
  $ (2.731 times 10^12 "J")/(#x("mol")) times (1 #x("mol"))/(6.022 times 10^23 "nuclei") = 4.535 times 10^(-12) "J per nucleus" $
+ Change to MeV:
  $ 4.535 times 10^(-12) #x("J") times (1 "MeV")/(1.602 times 10^(-13) #x("J")) = 28.31 "MeV" $

#align(center)[#ans[$2.731 times 10^12$ J/mol, or 28.3 MeV per nucleus]]

That's insane compared to chemistry. Breaking a mole of strong chemical bonds takes a few hundred kJ. Making a mole of helium nuclei releases $2.7 times 10^9$ kJ, about ten million times more. The mass change in a chemical reaction is in the nanogram range and nobody can measure it. Here it's 30 milligrams per mole.

There's a shortcut once you've done this a few times. Doing the same conversion for 1 amu gives *1 amu = 931.5 MeV*. So for helium-4, $0.03038 times 931.5 = 28.30$ MeV, which matches (the last digit is just rounding).

=== Nuclear Stability

Out of the thousands of nuclides that we know about, only about 250 are *stable*. The rest are *radioactive*: they break down on their own and give off particles or energy (radiation). A radioactive isotope is called a *radioisotope*.

So what makes a nucleus stable? The big thing is the *neutron-to-proton ratio* (n:p). Neutrons add strong force "glue" without adding any repulsion, so they're what holds the protons together. If you plot the number of neutrons against the number of protons for every stable nuclide, they all fall in a narrow strip called the *band of stability*, like in @fig21-band.

#fig("figures/band.svg", [The band of stability. Every stable nuclide sits inside the blue band, with its n:p ratio in parentheses for three examples. Light nuclei follow the N = Z line, but heavier ones need more and more extra neutrons. Past Z = 83 (orange) nothing is stable. Nuclides off the band decay in the direction of the arrows, which moves them back toward it], width: 82%) <fig21-band>

As shown in @fig21-band, the band starts right on the N = Z line and then curves up above it:

- *Light nuclei* - n:p is about 1. Nitrogen-14 has 7 protons and 7 neutrons
- *Medium nuclei* - need a few extra neutrons. Iron-56 has 26 protons and 30 neutrons (n:p = 1.15)
- *Heavy nuclei* - need a lot of extra neutrons. Lead-207 has 82 protons and 125 neutrons (n:p = 1.52)

This is the short-range thing from before. In a big nucleus, every proton repels *every other proton* in the whole nucleus, but the strong force only pulls on its neighbors. So as the nucleus gets bigger, the repulsion grows faster than the glue, and you need more and more neutrons to keep it together. Eventually even that isn't enough. *Every nuclide with Z greater than 83 (bismuth) is radioactive.*

Nuclides that are off the band decay in a way that moves them back toward it. We'll see exactly how in @sec21-decay-types, but the arrows in @fig21-band already show the idea: too many neutrons (above the band), too many protons (below the band), or just too big (past Z = 83).

==== Even and Odd Numbers

There's one more pattern. Nucleons pair up, a little like electrons pair up in orbitals, and paired is more stable. You can see it really clearly in @tab21-even-odd: most stable nuclides have an even number of protons *and* an even number of neutrons, and almost none have odd numbers of both.

#figure(
  table(
    columns: 3,
    align: (center, center, center),
    [*Number of protons*], [*Number of neutrons*], [*Stable nuclides*],
    [even], [even], [157],
    [even], [odd], [53],
    [odd], [even], [50],
    [odd], [odd], [5],
  ),
  caption: [How many stable nuclides have even or odd numbers of protons and neutrons. Even-even is by far the most common, and odd-odd almost never happens],
) <tab21-even-odd>

On top of that, nuclei with certain "*magic numbers*" of protons or neutrons are extra stable: *2, 8, 20, 28, 50, 82 and 126*. These are like filled shells for the nucleus, the same way a noble gas has a filled electron shell. A nucleus that's magic for both protons *and* neutrons is called *doubly magic*, and those are super stable. Examples are #nuc("4", "2", "He"), #nuc("16", "8", "O"), #nuc("40", "20", "Ca") and #nuc("208", "82", "Pb").

==== Binding Energy per Nucleon

The total binding energy obviously gets bigger as you add nucleons, so it's not a fair way to compare a small nucleus to a big one. Instead we divide by the number of nucleons:

$ "binding energy per nucleon" = "binding energy" / A $

The bigger this number, the more tightly each nucleon is held, so the *more stable* the nucleus. For helium-4 it's $28.3 \/ 4 = 7.07$ MeV per nucleon.

*Ex.* Iron-56 has an atomic mass of 55.9349 amu. Find its binding energy per nucleon and compare it to helium-4.

*Solution*

+ Iron-56 has 26 protons, 30 neutrons and 26 electrons:
  $ 26(1.00728) + 30(1.00866) + 26(0.00055) = 56.4634 "amu" $
+ Mass defect:
  $ 56.4634 "amu" - 55.9349 "amu" = 0.5285 "amu" $
+ Binding energy, using the shortcut:
  $ 0.5285 #x("amu") times (931.5 "MeV")/(1 #x("amu")) = 492.3 "MeV" $
+ Divide by the 56 nucleons:
  $ (492.3 "MeV")/(56 "nucleons") = 8.791 "MeV per nucleon" $

#align(center)[#ans[8.79 MeV per nucleon, about 24% more than helium-4 (7.07 MeV per nucleon)]]

If you do this for a bunch of nuclides and plot it, you get the curve in @fig21-binding, and it's one of the most important graphs in this whole chapter.

#fig("figures/binding.svg", [Binding energy per nucleon vs. mass number. It rises fast for light nuclei, peaks around iron-56, and then slowly drops for heavy nuclei. Any change that moves a nucleus toward the peak releases energy, so light nuclei release energy by fusing and heavy ones release energy by splitting], width: 86%) <fig21-binding>

As shown in @fig21-binding, the curve goes up quickly, tops out around mass number 56, and then slowly goes back down. Iron-56 (and nickel-62, which is basically tied with it) are the most stable nuclei there are. Everything wants to get closer to that peak, and that gives two ways to get energy out of a nucleus:

- *Fusion* - smash two light nuclei together into a heavier one. This moves *up the left side* of the curve
- *Fission* - split a heavy nucleus into two medium ones. This moves *up the right side* of the curve

Both release energy because the products are held more tightly than what you started with. Notice that helium-4 sticks out above its neighbors. It's doubly magic, which is why it's so stable and why it's the alpha particle that heavy nuclei spit out. We come back to fission and fusion in @sec21-energy.

== Nuclear Equations

A *nuclear reaction* is any change to the nucleus: its atomic number, its mass number, or its energy. A *nuclear equation* shows it, and we write every particle with its mass number and its charge (or atomic number) so we can check that it balances.

=== Types of Particles in Nuclear Reactions

Six particles show up over and over in nuclear reactions. They're all in @tab21-particles.

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, center, center, center, left),
    [*Name*], [*Symbol*], [*Mass number*], [*Charge*], [*What it is*],
    [alpha particle], [#al or α], [4], [+2], [a helium nucleus (2 protons, 2 neutrons)],
    [beta particle], [#el or β#super[−]], [0], [−1], [a high-energy electron that comes out of the nucleus],
    [positron], [#po or β#super[+]], [0], [+1], [same mass as an electron but positive (antimatter)],
    [proton], [#pr or p], [1], [+1], [a hydrogen nucleus],
    [neutron], [#ne or n], [1], [0], [about the mass of a proton, no charge],
    [gamma ray], [#ga or γ], [0], [0], [very high-energy light (a photon), no mass at all],
  ),
  caption: [The common particles in nuclear reactions. The top number is the mass number and the bottom number is the charge, so the same balancing rule works for every one of them],
) <tab21-particles>

A few things to notice in @tab21-particles:

- For the electron and positron, the bottom number is the *charge* (−1 and +1), not an atomic number, since they aren't elements. Their mass number is 0 because they're so light compared to a nucleon
- The proton is written #pr because a proton *is* a hydrogen nucleus
- A gamma ray has 0 on top *and* bottom. It doesn't change the mass number or the charge at all, it just carries energy away

==== Positrons and Antimatter

A positron is *antimatter*, the opposite of an electron. When a positron runs into an electron, they *annihilate* each other. Both particles disappear completely, and all of their mass turns into energy as two gamma rays (E = mc² again):

$ #el + #po -> 2 #ga $

This is actually how PET scans work, which comes up in 21.3.

Gamma rays are the same kind of thing as visible light or X-rays, just with a way higher energy. Electrons in an atom jump between energy levels that are a few eV apart (Chapter 6). The energy levels in a nucleus are *millions* of times farther apart, so the light a nucleus gives off is millions of times more energetic.

=== Balancing Nuclear Reactions

In a chemical reaction we balance *atoms*. In a nuclear reaction the atoms themselves change, so we can't do that. Instead we balance the *nucleons* and the *charge*. Two rules:

+ *The mass numbers (top numbers) add up to the same total on both sides*
+ *The charges (bottom numbers) add up to the same total on both sides*

That's it. And since every particle has both numbers, if we know everything in the equation except one thing, we can solve for its A and Z, and then Z tells us which element it is from the periodic table.

For example, in 1919 Ernest Rutherford shot alpha particles at nitrogen-14 and got a proton and something else out. Tops: 14 + 4 = 18, so the other product has A = 17. Bottoms: 7 + 2 = 9, so it has Z = 8, which is oxygen:

$ #nuc("14", "7", "N") + #al -> #nuc("17", "8", "O") + #pr $

*Ex.* An alpha particle hits a magnesium-25 nucleus and knocks out a proton. What other nuclide is made?

*Solution*

+ Write it with the unknown as #nuc("A", "Z", "X"):
  $ #nuc("25", "12", "Mg") + #al -> #pr + #nuc("A", "Z", "X") $
+ Mass numbers: $25 + 4 = 1 + A$, so A = 28
+ Charges: $12 + 2 = 1 + Z$, so Z = 13, which is aluminum

#align(center)[#ans[#nuc("28", "13", "Al")]]

*Ex.* Iodine-125 grabs one of its own electrons into the nucleus, and nothing else with mass comes out. What's the new nucleus?

*Solution*

$ #nuc("125", "53", "I") + #el -> #nuc("A", "Z", "X") $

Tops: 125 + 0 = A, so A = 125. Bottoms: 53 + (−1) = Z, so Z = 52, which is tellurium.

#align(center)[#ans[#nuc("125", "52", "Te")]]

*Ex.* When a neutron hits uranium-235, one of the ways it splits gives barium-141, three neutrons and one more nucleus. What is it?

*Solution*

$ #nuc("235", "92", "U") + #ne -> #nuc("141", "56", "Ba") + #nuc("A", "Z", "X") + 3 #ne $

Tops: $235 + 1 = 141 + A + 3$, so A = 92. Don't forget the 3 in front of the neutrons counts as 3 × 1 = 3. Bottoms: $92 + 0 = 56 + Z + 0$, so Z = 36, which is krypton.

#align(center)[#ans[#nuc("92", "36", "Kr")]]

This is the classic fission reaction that we'll come back to in 21.4.

==== Some Famous Nuclear Equations

A lot of nuclear chemistry history is just a list of equations like these. They're all balanced, so they're good practice to check:

- *1898, polonium decay* - the Curies isolated polonium, the first unstable element anyone pulled out of nature: #h(0.3em) $#nuc("212", "84", "Po") -> #nuc("208", "82", "Pb") + #al$
- *1919, the first man-made nuclide* - Rutherford's reaction from above: #h(0.3em) $#nuc("14", "7", "N") + #al -> #nuc("17", "8", "O") + #pr$
- *1932, discovery of the neutron* - James Chadwick found it coming out of this reaction: #h(0.3em) $#nuc("9", "4", "Be") + #al -> #nuc("12", "6", "C") + #ne$
- *1937, the first man-made element* - technetium, made by hitting molybdenum with deuterium (#nuc("2", "1", "H")): #h(0.3em) $#nuc("97", "42", "Mo") + #nuc("2", "1", "H") -> #nuc("97", "43", "Tc") + 2 #ne$
- *1942, the first controlled chain reaction* - at the University of Chicago: #h(0.3em) $#nuc("235", "92", "U") + #ne -> #nuc("87", "35", "Br") + #nuc("146", "57", "La") + 3 #ne$

== Radioactive Decay

Back in @fig21-band we saw that unstable nuclei break down to get closer to the band of stability. That breakdown is *radioactive decay*. The nucleus that decays is the *parent*, and the nucleus it turns into is the *daughter*. For example, uranium-238 (parent) spits out an alpha particle and becomes thorium-234 (daughter):

$ #nuc("238", "92", "U") -> #nuc("234", "90", "Th") + #al $

Decay happens *spontaneously*. Nothing has to hit the nucleus. It just happens on its own (and, like Chapter 16 said, "spontaneous" says nothing about how fast).

=== Types of Radioactive Decay <sec21-decay-types>

Rutherford figured out the first three kinds of radiation by sending them between two charged plates. Alpha rays bent a little toward the negative plate, so they're positive and heavy. Beta rays bent a lot toward the positive plate, so they're negative and light. Gamma rays didn't bend at all, so they have no charge. Today we know five main types of decay. They're all in @tab21-decay, and the "when" column is where @fig21-band comes in.

#figure(
  table(
    columns: (auto, auto, auto, auto, 1fr),
    align: (left, center, center, center, left),
    [*Type*], [*Particle*], [*Change in A*], [*Change in Z*], [*When it happens*],
    [alpha (α) decay], [#al emitted], [−4], [−2], [heavy nuclei (Z > 83)],
    [beta (β#super[−]) decay], [#el emitted], [0], [+1], [too many neutrons (above the band)],
    [positron (β#super[+]) emission], [#po emitted], [0], [−1], [too many protons (below the band)],
    [electron capture], [#el absorbed], [0], [−1], [too many protons (below the band)],
    [gamma (γ) emission], [#ga emitted], [0], [0], [excited nucleus calming down],
  ),
  caption: [The five main types of radioactive decay and how each one changes the mass number and atomic number of the nucleus],
) <tab21-decay>

Let's go through each one.

*Alpha decay.* The nucleus throws out an alpha particle (2 protons and 2 neutrons), so A drops by 4 and Z drops by 2. This mostly happens to really heavy nuclei, because it's the fastest way to lose a lot of mass and a lot of protons at once:

$ #nuc("210", "84", "Po") -> #nuc("206", "82", "Pb") + #al $

*Beta decay.* There are no electrons sitting in a nucleus, so where does the beta particle come from? A *neutron turns into a proton and an electron*, and the electron gets shot out. One less neutron and one more proton means A stays the same and Z goes up by 1:

$ #ne -> #pr + #el $

$ #nuc("131", "53", "I") -> #nuc("131", "54", "Xe") + #el $

That's exactly what a nucleus with too many neutrons needs. It moves it down and to the right in @fig21-band, back toward the band.

*Positron emission.* This is the opposite. A *proton turns into a neutron and a positron*, and the positron gets shot out. A stays the same and Z goes down by 1, which is what a nucleus with too many protons needs:

$ #nuc("15", "8", "O") -> #nuc("15", "7", "N") + #po $

*Electron capture.* Another fix for too many protons. The nucleus pulls in one of its *own* inner-shell electrons (usually from the 1s orbital), and that electron combines with a proton to make a neutron. Same result as positron emission: A stays the same and Z goes down by 1:

$ #nuc("40", "19", "K") + #el -> #nuc("40", "18", "Ar") $

When an electron gets pulled out of the 1s orbital, it leaves a hole, and an electron from a higher shell drops down to fill it. That drop gives off an X-ray, so electron capture usually comes with X-rays.

*Gamma emission.* After a decay, the daughter nucleus is often left in an *excited state* (higher energy than normal), which we mark with a star. It calms down by giving off a gamma ray. Nothing about A or Z changes, the nucleus just loses energy, so gamma rays usually come along with other kinds of decay:

$ #nuc("60", "28", "Ni")^* -> #nuc("60", "28", "Ni") + #ga $

*Ex.* Predict the most likely type of decay for each nuclide and write its nuclear equation.

+ Carbon-14
+ Sodium-20
+ Thorium-232

*Solution*

+ Carbon-14 has 6 protons and 8 neutrons. Stable carbon (C-12) is 6 and 6, so this one has too many neutrons. It's above the band, so it does #ans[β#super[−] decay]: #h(0.3em) $#nuc("14", "6", "C") -> #nuc("14", "7", "N") + #el$
+ Sodium-20 has 11 protons and only 9 neutrons. Stable sodium (Na-23) has 12 neutrons, so this one has too many protons. It's below the band, so it does #ans[β#super[+] emission] (electron capture is the other option): #h(0.3em) $#nuc("20", "11", "Na") -> #nuc("20", "10", "Ne") + #po$
+ Thorium-232 has Z = 90, which is past 83, so it's too heavy. It does #ans[α decay]: #h(0.3em) $#nuc("232", "90", "Th") -> #nuc("228", "88", "Ra") + #al$

A quick way to tell neutron-rich from proton-rich: compare the mass number with the atomic mass on the periodic table. Carbon's atomic mass is 12.01, and carbon-14 is heavier than that, so it has extra neutrons. Sodium's is 22.99, and sodium-20 is lighter, so it's short on neutrons.

==== PET Scans

Positron emission is actually used in hospitals, in *positron emission tomography* (PET) scans. Doctors make fluorine-18 by hitting oxygen-18 with protons, then attach it to glucose to make a drug called fludeoxyglucose. Tissues that use a lot of glucose, like active parts of the brain or a lot of tumors, soak up more of it. Fluorine-18 then gives off positrons:

$ #nuc("18", "9", "F") -> #nuc("18", "8", "O") + #po $

Each positron goes almost nowhere before it hits an electron and they annihilate into two gamma rays that fly off in opposite directions. The scanner is a ring of detectors that catches both gamma rays at the same time and draws a line between them. Thousands of those lines build up a 3D picture of where the glucose went.

=== Radioactive Decay Series

Sometimes one decay isn't enough. The daughter is still unstable, so it decays too, and so does the next one, until finally the chain reaches a stable nucleus. That chain is a *radioactive decay series*. The heavy elements that occur in nature (uranium, thorium) all decay through series like this that end at a stable isotope of lead.

@fig21-series shows the uranium-238 series. It takes *14 steps* to get from U-238 to stable lead-206: 8 alpha decays and 6 beta decays.

#fig("figures/series.svg", [The uranium-238 decay series. Each orange arrow is an alpha decay, which moves the nucleus down 4 in mass and left 2 in atomic number. Each blue arrow is a beta decay, which keeps the mass the same and moves it right 1. After 8 alphas and 6 betas it ends at stable lead-206 (green)], width: 80%) <fig21-series>

In @fig21-series, alpha decays go down and to the left and beta decays go straight to the right. You can see why the betas have to happen. Every alpha takes away 2 protons *and* 2 neutrons, but a heavy nucleus needs way more neutrons than protons (remember Pb-207's n:p of 1.52). So after a few alphas the nucleus has too many neutrons for its size, and a beta decay or two fixes that. Radon-222, in the middle of this series, matters a lot later, in 21.6.

*Ex.* The thorium-232 series ends at lead-208. How many alpha and beta decays does it take?

*Solution*

+ Only alpha decays change the mass number, each by 4. The mass goes from 232 to 208, a drop of 24, so there are $24 \/ 4 = 6$ alpha decays
+ Six alphas lower Z by $6 times 2 = 12$, from 90 down to 78. But lead is Z = 82, so the betas have to bring it back up by 4. Each beta raises Z by 1, so there are 4 beta decays

#align(center)[#ans[6 α decays and 4 β decays]]

You can check it all in one equation. Tops: $232 = 208 + 6(4) + 4(0)$. Bottoms: $90 = 82 + 6(2) + 4(-1)$. Both work.

=== Radioactive Half-Lives

Radioactive decay is a *first-order* process, exactly like the first-order reactions in Chapter 12. The rate depends only on how many radioactive nuclei are there:

$ "decay rate" = lambda N $

where N is the number of radioactive nuclei and $lambda$ is the *decay constant*. It's the same thing as the rate constant k from Chapter 12, nuclear chemists just call it $lambda$. So all the first-order equations from Chapter 12 carry over:

$ N_t = N_0 e^(-lambda t) #h(3em) lambda = (ln 2)/#half = 0.693/#half #h(3em) t = -1/lambda ln N_t / N_0 $

The *half-life* (#half) is the time it takes for half of the radioactive nuclei to decay. Since it's first order, the half-life is always the same no matter how much you start with. After one half-life, 50% is left. After two, half of that, so 25%. Then 12.5%, then 6.25%, like in @fig21-halflife.

#fig("figures/halflife.svg", [The decay of cobalt-60, which has a half-life of 5.27 years. Every 5.27 years, half of whatever is left decays, so the amount goes 100% → 50% → 25% → 12.5% → 6.25%], width: 80%) <fig21-halflife>

So another way to write the amount left is

$ N_t / N_0 = (1/2)^(t \/ #half) $

which is handy when the time is a nice number of half-lives. In @fig21-halflife, after 3 half-lives (15.81 years), $(1\/2)^3 = 1\/8 = 12.5%$ is left.

Half-lives are all over the place. Bismuth-209 was thought to be stable until 2003, because its half-life is $1.9 times 10^19$ years, a billion times the age of the universe. Radon-222's is 3.82 days, and some man-made elements last only milliseconds. @tab21-medical has a few isotopes that hospitals use.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, left, center, left),
    [*Isotope*], [*Decay type*], [*Half-life*], [*Used for*],
    [fluorine-18], [β#super[+]], [110 minutes], [PET scans],
    [cobalt-60], [β#super[−] and γ], [5.27 years], [cancer treatment],
    [technetium-99m], [γ], [6.01 hours], [scans of the brain, lungs, heart and bones],
    [iodine-131], [β#super[−]], [8.02 days], [thyroid scans and treatment],
    [thallium-201], [electron capture], [73 hours], [heart and artery scans, cardiac stress tests],
  ),
  caption: [Half-lives of some radioisotopes used in medicine. The "m" in technetium-99m means _metastable_, an excited nucleus that gets rid of its extra energy as a gamma ray],
) <tab21-medical>

*Ex.* Cobalt-60 has a half-life of 5.27 years.

+ What is its decay constant?
+ What fraction of a sample is left after 15.0 years?
+ How long does it take until only 2.0% is left?

*Solution*

+ Decay constant from the half-life:
  $ lambda = 0.693/(5.27 "y") = 0.1315 "y"^(-1) $
  So about #ans[0.132 y#super[−1]], or 13.2% of the cobalt-60 decays each year (at first).
+ Fraction left after 15.0 years:
  $ N_t / N_0 = e^(-lambda t) = e^(-(0.1315 #x("y")^(-1))(15.0 #x("y"))) = e^(-1.973) = 0.139 $
  So #ans[0.139], or 13.9% of the cobalt-60 is left. Check with half-lives: 15.0 years is $15.0 \/ 5.27 = 2.85$ half-lives, and $(1\/2)^2.85 = 0.139$. Same answer.
+ Time until $N_t \/ N_0 = 0.020$:
  $ t = -1/lambda ln N_t / N_0 = -1/(0.1315 "y"^(-1)) ln 0.020 = (3.912)/(0.1315 "y"^(-1)) = 29.7 "y" $
  So it takes #ans[29.7 years]. That's a bit over 5.6 half-lives, which makes sense since 5 half-lives leaves 3.1% and 6 leave 1.6%.

Keep the extra digits in $lambda$ until the end. If you round it to 0.132 first, you get 0.138 and 29.6 years instead.

*Ex.* Radon-222 has a half-life of 3.823 days. How long does it take for a 0.750 g sample to decay down to 0.100 g?

*Solution*

+ $ lambda = 0.693/(3.823 "d") = 0.1813 "d"^(-1) $
+ $ t = -1/lambda ln N_t / N_0 = -1/(0.1813 "d"^(-1)) ln (0.100 #x("g"))/(0.750 #x("g")) = (2.015)/(0.1813 "d"^(-1)) = 11.1 "d" $

#align(center)[#ans[11.1 days]]

Notice we could use grams for $N_t \/ N_0$. Mass is proportional to the number of nuclei, so the ratio is the same either way.

=== Radiometric Dating

Since every radioisotope decays at its own fixed rate, it works like a clock. If we know how much of an isotope something started with and how much is left now, we can figure out how long it's been. This is *radiometric dating*.

==== Radioactive Dating Using Carbon-14

Carbon-14 is made all the time in the upper atmosphere, when neutrons from cosmic rays hit nitrogen:

$ #nuc("14", "7", "N") + #ne -> #nuc("14", "6", "C") + #pr $

The C-14 turns into #ce("CO2"), plants take it in by photosynthesis, and animals eat the plants. So *every living thing has the same ratio of C-14 to C-12 as the atmosphere*, because it keeps taking in new carbon the whole time it's alive. Once it dies, it stops taking in carbon, and the C-14 it already has starts to beta decay with a half-life of 5730 years:

$ #nuc("14", "6", "C") -> #nuc("14", "7", "N") + #el $

So the less C-14 activity a dead sample has compared to a living one, the longer ago it died. *Activity* is just the decay rate, how many nuclei decay per minute, and it's proportional to N. That means we can put activities right into $N_t \/ N_0$.

This works for things up to about 50,000 years old. After that (around 9 half-lives), there's too little C-14 left to measure. It also assumes the atmosphere's C-14 ratio has always been the same, which isn't quite true. Burning fossil fuels, which have no C-14 left at all, has changed it, and so did nuclear bomb tests. So scientists correct the dates using things with a known age, like tree rings.

*Ex.* Carbon from the Dead Sea Scrolls has an activity of 10.8 decays per minute per gram of carbon. Living material has 13.6. How old are the scrolls?

*Solution*

+ $ lambda = 0.693/(5730 "y") = 1.210 times 10^(-4) "y"^(-1) $
+ $ t = -1/lambda ln N_t / N_0 = -1/(1.210 times 10^(-4) "y"^(-1)) ln 10.8/13.6 = (0.2305)/(1.210 times 10^(-4) "y"^(-1)) = 1.91 times 10^3 "y" $

#align(center)[#ans[about 1910 years old]]

That matches what historians say: the scrolls were made from plants that died between about 100 BC and AD 50.

*Ex.* A sample from King Tutankhamen's tomb has a C-14 activity of 9.07 decays per minute per gram of carbon. How old is it?

*Solution*

$ t = -1/(1.210 times 10^(-4) "y"^(-1)) ln 9.07/13.6 = (0.4051)/(1.210 times 10^(-4) "y"^(-1)) = 3.35 times 10^3 "y" $

#align(center)[#ans[about 3350 years old]]

That puts it around 1300 BC, and King Tut died around 1323 BC.

==== Radioactive Dating Using Nuclides Other than Carbon-14

For things way older than 50,000 years, like rocks, we need isotopes with way longer half-lives. The common ones are in @tab21-dating.

#figure(
  table(
    columns: 3,
    align: (left, left, center),
    [*Parent*], [*Stable daughter*], [*Half-life (years)*],
    [uranium-238], [lead-206], [$4.5 times 10^9$],
    [potassium-40], [argon-40], [$1.25 times 10^9$],
    [rubidium-87], [strontium-87], [$4.9 times 10^10$],
  ),
  caption: [Isotopes used to date rocks. All three half-lives are in the billions of years, so they work on samples as old as the Earth],
) <tab21-dating>

The idea is that when a rock first forms from melted material, it has the parent but none of the daughter. Every daughter atom in it now must have come from a parent atom that decayed. So

$ "parent at the start" = "parent now" + "daughter now" $

and that's our $N_0$. This is how we know the Earth is about 4.5 billion years old. The oldest bits of Earth ever found are zircon crystals from the Jack Hills in Australia, which uranium-lead dating puts at almost 4.4 billion years.

*Ex.* An igneous rock has $9.58 times 10^(-5)$ g of U-238 and $2.51 times 10^(-5)$ g of Pb-206. How old is it?

*Solution*

+ Uranium now, in moles:
  $ 9.58 times 10^(-5) #x("g U-238") times (1 "mol")/(238 #x("g U-238")) = 4.03 times 10^(-7) "mol U-238" $
+ Lead now, in moles. Each Pb-206 came from one U-238 that decayed:
  $ 2.51 times 10^(-5) #x("g Pb-206") times (1 "mol")/(206 #x("g Pb-206")) = 1.22 times 10^(-7) "mol" $
+ Uranium at the start:
  $ N_0 = 4.03 times 10^(-7) + 1.22 times 10^(-7) = 5.25 times 10^(-7) "mol" $
+ $ lambda = 0.693/(4.5 times 10^9 "y") = 1.54 times 10^(-10) "y"^(-1) $
+ $ t = -1/lambda ln N_t / N_0 = -1/(1.54 times 10^(-10) "y"^(-1)) ln (4.03 times 10^(-7))/(5.25 times 10^(-7)) = (0.264)/(1.54 times 10^(-10) "y"^(-1)) = 1.7 times 10^9 "y" $

#align(center)[#ans[about 1.7 billion years old]]

We had to change grams to moles here because the parent and daughter have different masses. Counting nuclei is what matters, not grams.

*Ex.* A rock has $6.14 times 10^(-4)$ g of Rb-87 and $3.51 times 10^(-5)$ g of Sr-87, and all of the Sr-87 came from Rb-87 decay. How old is it?

*Solution*

Both have a mass of 87, so this time grams work just like moles. The rubidium at the start was $6.14 times 10^(-4) + 0.351 times 10^(-4) = 6.49 times 10^(-4)$ g, and $lambda = 0.693 \/ (4.9 times 10^10 "y") = 1.41 times 10^(-11) "y"^(-1)$:

$ t = -1/(1.41 times 10^(-11) "y"^(-1)) ln (6.14 times 10^(-4))/(6.49 times 10^(-4)) = (0.0554)/(1.41 times 10^(-11) "y"^(-1)) = 3.9 times 10^9 "y" $

#align(center)[#ans[about 3.9 billion years old]]

== Transmutation and Nuclear Energy <sec21-energy>

Up to now the nucleus did all the changing on its own. In this section *we* change it, either by building new nuclei or by splitting and fusing them to get energy out.

=== Synthesis of Nuclides

Turning one nuclide into another is called *nuclear transmutation*. Radioactive decay is one kind, but we can also force it by hitting a nucleus with another particle. Rutherford's 1919 reaction from 21.2 was the first time anyone did it on purpose:

$ #nuc("14", "7", "N") + #al -> #nuc("17", "8", "O") + #pr $

The hard part is getting the particle into the nucleus. A positive particle like an alpha or a proton gets pushed away by the positive nucleus, so it has to be going really fast to make it in. That's what *particle accelerators* do: they use electric and magnetic fields to speed charged particles up in a vacuum before smashing them into a target. The biggest one is the Large Hadron Collider at CERN, a 27 km ring that got particles going almost the speed of light and found the Higgs boson in 2012. Neutrons are easier, since they have no charge and don't get pushed away at all. They usually come from a nuclear reactor or from other decays.

Every element past uranium (Z = 92) is called a *transuranium element*, and the ones we have were basically all made this way. The first was neptunium in 1940, made by hitting uranium-238 with neutrons. The U-239 it makes beta decays into neptunium, and that beta decays into plutonium:

$ #nuc("238", "92", "U") + #ne -> #nuc("239", "92", "U") -> #nuc("239", "93", "Np") + #el $

$ #nuc("239", "93", "Np") -> #nuc("239", "94", "Pu") + #el $

Today nuclear reactors make plutonium all the time as a side product. Most of the uranium in reactor fuel is U-238, and when it soaks up some of the loose neutrons, this exact chain happens. @tab21-transuranium shows how some of the heavier elements were first made. The trend is that the heavier the element, the bigger the thing you have to smash in.

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, center, left),
    [*Element*], [*Z*], [*Reaction*],
    [americium], [95], [$#nuc("239", "94", "Pu") + #al -> #nuc("240", "95", "Am") + #pr + 2 #ne$],
    [curium], [96], [$#nuc("239", "94", "Pu") + #al -> #nuc("242", "96", "Cm") + #ne$],
    [californium], [98], [$#nuc("242", "96", "Cm") + #al -> #nuc("245", "98", "Cf") + #ne$],
    [einsteinium], [99], [$#nuc("238", "92", "U") + 15 #ne -> #nuc("253", "99", "Es") + 7 #el$],
    [mendelevium], [101], [$#nuc("253", "99", "Es") + #al -> #nuc("256", "101", "Md") + #ne$],
    [nobelium], [102], [$#nuc("246", "96", "Cm") + #nuc("12", "6", "C") -> #nuc("254", "102", "No") + 4 #ne$],
    [rutherfordium], [104], [$#nuc("249", "98", "Cf") + #nuc("12", "6", "C") -> #nuc("257", "104", "Rf") + 4 #ne$],
    [seaborgium], [106], [$#nuc("249", "98", "Cf") + #nuc("18", "8", "O") -> #nuc("263", "106", "Sg") + 4 #ne$],
    [meitnerium], [109], [$#nuc("209", "83", "Bi") + #nuc("58", "26", "Fe") -> #nuc("266", "109", "Mt") + #ne$],
  ),
  caption: [How some transuranium elements were first made. Einsteinium showed up in the debris of the first hydrogen bomb test, where U-238 grabbed 15 neutrons at once and then beta decayed 7 times],
) <tab21-transuranium>

=== Nuclear Fission

Remember from @fig21-binding that heavy nuclei are on the right side of the binding energy curve, so they're held a bit *less* tightly than medium nuclei. If a heavy nucleus splits into two medium ones, the pieces are more stable, and the difference comes out as energy. Splitting a heavy nucleus into smaller ones is *nuclear fission*. It was discovered in 1938 and 1939 by Otto Hahn, Fritz Strassmann and Lise Meitner, who found barium in uranium that had been hit with neutrons and figured out that the uranium nucleus had split.

Fission is usually started by a neutron. When uranium-235 absorbs one, it becomes uranium-236, which is so unstable that it splits almost instantly. One of the ways it splits is the one from 21.2:

$ #nuc("235", "92", "U") + #ne -> #nuc("141", "56", "Ba") + #nuc("92", "36", "Kr") + 3 #ne $

But there are lots of ways it can split. Here are a few more:

$ #nuc("235", "92", "U") + #ne -> #nuc("90", "38", "Sr") + #nuc("144", "54", "Xe") + 2 #ne $
$ #nuc("235", "92", "U") + #ne -> #nuc("87", "35", "Br") + #nuc("146", "57", "La") + 3 #ne $
$ #nuc("235", "92", "U") + #ne -> #nuc("97", "37", "Rb") + #nuc("137", "55", "Cs") + 2 #ne $

The pieces almost never come out the same size. Usually one is around mass 90 to 100 and the other is around mass 135 to 145. Since heavy nuclei need more neutrons per proton than medium ones (@fig21-band), the pieces end up with too many neutrons, so a few neutrons fly off right away and the pieces themselves keep beta decaying for a while after. That's a big part of why spent fuel is so radioactive.

*Ex.* How much energy does one fission of U-235 into barium-141, krypton-92 and 3 neutrons release, per nucleus and per mole? The masses are U-235 = 235.04393 amu, n = 1.00866 amu, Ba-141 = 140.91441 amu, Kr-92 = 91.92616 amu.

*Solution*

+ Mass before:
  $ 235.04393 + 1.00866 = 236.05259 "amu" $
+ Mass after:
  $ 140.91441 + 91.92616 + 3(1.00866) = 235.86655 "amu" $
+ Mass lost:
  $ 236.05259 - 235.86655 = 0.18604 "amu" $
+ Per nucleus:
  $ 0.18604 #x("amu") times (931.5 "MeV")/(1 #x("amu")) = 173.3 "MeV" $
+ Per mole, that's 0.18604 g lost:
  $ (0.18604 #x("g"))/("mol") times (1 #x("kg"))/(1000 #x("g")) times (2.998 times 10^8 "m/s")^2 times (1 "kJ")/(1000 "J") = 1.672 times 10^10 "kJ/mol" $

#align(center)[#ans[173 MeV per fission, or $1.67 times 10^10$ kJ per mole of U-235]]

That number is even bigger once the fission products decay too. The usual figure is about $1.8 times 10^10$ kJ per mole, and the products end up about 0.2 g lighter than the reactants per mole. To compare, burning coal gives about $3 times 10^4$ kJ per kg. Using our number:

$ (1.67 times 10^10 "kJ")/(#x("mol")) times (1 #x("mol"))/(235 #x("g")) times (1000 #x("g"))/(1 "kg") = 7.1 times 10^10 "kJ/kg" $

So a kilogram of U-235 gives about 2.4 million times as much energy as a kilogram of coal.

==== Chain Reactions and Critical Mass

The big thing about fission is that *one neutron goes in, but two or three come out*. If each of those neutrons hits another U-235 nucleus, those fissions make even more neutrons, and so on. That's a *chain reaction*, shown in @fig21-chain.

#fig("figures/chain.svg", [A fission chain reaction. One neutron splits a U-235 nucleus, which releases 3 neutrons. Each of those can split another U-235, so the number of fissions grows 1 → 3 → 9 → 27, as long as enough neutrons hit more uranium instead of escaping], width: 92%) <fig21-chain>

In @fig21-chain every neutron hits another nucleus, so the number of fissions triples every generation. In real life a lot of neutrons just escape out of the sample or get absorbed by something else. Whether the chain keeps going depends on how much fissile material there is and how it's packed together:

- *Subcritical mass* - too many neutrons escape, so the chain dies out
- *Critical mass* - the smallest amount that keeps the chain going at a steady rate, with on average exactly one neutron per fission causing another fission
- *Supercritical mass* - more than one neutron per fission causes another fission, so the rate keeps going up

A material that can keep a chain reaction going, like U-235 or Pu-239, is called *fissile*. The critical mass depends on its purity, temperature and shape (a sphere loses the fewest neutrons out of its surface). An atomic bomb works by slamming subcritical pieces together really fast into one supercritical mass. The Hiroshima bomb shot one piece of U-235 into another, and the Nagasaki bomb squeezed a sphere of plutonium with explosives until it went supercritical.

==== Fission Reactors

A nuclear power plant uses a *controlled* chain reaction, kept right at critical so it makes a steady amount of heat. That heat boils water, the steam spins a turbine, and the turbine turns a generator, just like a coal plant except for where the heat comes from. Every fission reactor has five main parts, and OpenStax goes through them one at a time: the fuel, a moderator, a coolant, control rods, and a shield and containment system.

=== Nuclear Fuels

Natural uranium is only about *0.7% U-235*. The other 99.3% is U-238, which doesn't fission with slow neutrons. That's too little U-235 to keep a chain going in most reactors, so the uranium gets *enriched* to about 3 to 5% U-235. One way is to turn it into gaseous #ce("UF6") and push it through porous barriers. The lighter #super[235]#ce("UF6") molecules move a little faster (Graham's law from Chapter 9), so they get through a little more often. Modern plants spin the gas in centrifuges instead.

The fuel is made into small pellets of #ce("UO2"), and a reactor holds up to about 10 million of them. Each pellet makes about as much energy as a ton of coal or 150 gallons of oil. Even so, only about 0.1% of the fuel's mass actually turns into energy, and the spent fuel stays dangerously radioactive for thousands of years.

=== Nuclear Moderators

The neutrons that come out of fission are really fast, and fast neutrons mostly bounce off U-235 instead of being absorbed. A *moderator* slows them down so they can cause fission. It works by having the neutrons bump into light nuclei, which take some of their energy each time (like a cue ball hitting another ball). Early reactors used graphite (carbon). Reactors in the US use regular water or heavy water, #ce("D2O"), where D is deuterium. Other countries also use carbon dioxide, beryllium or graphite.

=== Reactor Coolants

The *coolant* carries the heat from the core to the boiler and turbine. Most plants have *two separate loops*. The water in the first loop goes through the core and picks up radioactivity, and it only heats up the water in the second loop through the walls of a heat exchanger, so the radioactive water never reaches the turbine. US plants use water. Other coolants are molten sodium, lead, a lead-bismuth mix and molten salts.

=== Control Rods

*Control rods* control how fast the chain reaction goes. They're made of something that soaks up neutrons, like boron, cadmium or hafnium. For example, boron-10 absorbs a neutron and breaks into lithium and an alpha particle:

$ #nuc("10", "5", "B") + #ne -> #nuc("7", "3", "Li") + #al $

Pushing the rods deeper into the core absorbs more neutrons and slows the reaction down. Pulling them out speeds it up. Dropping them all the way in stops the chain reaction completely, which is how a reactor gets shut down.

=== Shield and Containment System

A running reactor gives off a lot of radiation, so it has three layers of shielding: a steel vessel 3 to 20 cm thick around the core, 1 to 3 m of dense concrete around that to absorb gamma rays and neutrons, and a lighter shield to protect the workers from gamma rays and X-rays. Around all of that is a *containment* building, usually a steel or concrete dome, built to keep radioactive material in if something goes wrong.

==== Nuclear Accidents

Each of the three big accidents came down to the cooling failing:

- *Three Mile Island (Pennsylvania, 1979)* - a cooling failure overheated the core and part of it melted. The zirconium around the fuel pellets reacted with steam, #ce("Zr(s) + 2 H2O(g) -> ZrO2(s) + 2 H2(g)"), and some radioactive krypton and xenon gas had to be let out. The containment building kept almost all of the heavy radioactive material in
- *Chernobyl (Ukraine, 1986)* - during an unauthorized test with the safety systems turned off, the chain reaction ran out of control. This reactor had no containment building, and its graphite moderator caught fire and spread radioactive material over much of Europe. Over 200 workers and firefighters got acute radiation sickness and at least 32 died soon after. Estimates are that about 4000 more people will eventually die of cancers from it
- *Fukushima Daiichi (Japan, 2011)* - a magnitude 9.0 earthquake shut the reactors down, but then a tsunami flooded the backup generators that ran the coolant pumps. The cores overheated, the zirconium-steam reaction made hydrogen, and the hydrogen exploded. About 200,000 people were evacuated

=== Nuclear Fusion and Fusion Reactors

Fission moves heavy nuclei up the right side of @fig21-binding. *Nuclear fusion* goes up the left side: two light nuclei join into a heavier one, and the lost mass comes out as energy. This is what powers the sun. Its overall reaction turns four hydrogen nuclei into helium:

$ 4 #nuc("1", "1", "H") -> #nuc("4", "2", "He") + 2 #po $

That releases about 26.7 MeV for each helium nucleus made (counting the two positrons annihilating with electrons).

The fusion reaction that looks most doable on Earth is deuterium plus tritium (#nuc("2", "1", "H") and #nuc("3", "1", "H"), the two heavy isotopes of hydrogen):

$ #nuc("2", "1", "H") + #nuc("3", "1", "H") -> #nuc("4", "2", "He") + #ne $

*Ex.* How much energy does the deuterium-tritium reaction release, per reaction and per mole of helium? The masses are H-2 = 2.01410 amu, H-3 = 3.01605 amu, He-4 = 4.00260 amu, n = 1.00866 amu.

*Solution*

+ Mass lost:
  $ (2.01410 + 3.01605) - (4.00260 + 1.00866) = 5.03015 - 5.01126 = 0.01889 "amu" $
+ Per reaction:
  $ 0.01889 #x("amu") times (931.5 "MeV")/(1 #x("amu")) = 17.60 "MeV" $
+ Per mole, 0.01889 g is lost:
  $ (0.01889 #x("g"))/("mol") times (1 #x("kg"))/(1000 #x("g")) times (2.998 times 10^8 "m/s")^2 times (1 "kJ")/(1000 "J") = 1.698 times 10^9 "kJ/mol" $

#align(center)[#ans[17.6 MeV per reaction, or $1.70 times 10^9$ kJ per mole of helium]]

Per mole that's 10 times less than fission, but the fuel is way lighter. A mole of D-T fuel is only about 5 g, while a mole of U-235 is 235 g. So *per gram*, fusion gives about $1.70 times 10^9 \/ 5.03 = 3.4 times 10^8$ kJ/g vs. $1.67 times 10^10 \/ 236 = 7.1 times 10^7$ kJ/g for fission, almost 5 times more. Plus deuterium comes from seawater, and the product is helium, not radioactive waste.

So why don't we have fusion power plants? Because getting two positive nuclei close enough to fuse takes a *huge* amount of energy. The nuclei have to be moving so fast that the temperature has to be over about 15,000,000 K. At that temperature every atom has lost its electrons, and the result is a *plasma*, a gas of bare nuclei and electrons. No container can hold something that hot. A hydrogen bomb gets around this by using a fission bomb to heat the fuel for a split second. A reactor has to hold the plasma for much longer, and there are two main ways people are trying:

- *Magnetic confinement* - a donut-shaped magnetic field (a *tokamak*) holds the plasma so it never touches the walls. ITER, a huge international one being built in France, is the biggest
- *Inertial confinement* - lasers blast a tiny pellet of fuel from every side at once so it gets crushed and heated in an instant. In December 2022 the National Ignition Facility in California got more fusion energy out of the pellet (3.15 MJ) than its lasers put into it (2.05 MJ), the first time that ever happened

Nobody has a fusion reactor that makes more electricity than the whole plant uses yet, but it's getting closer.

== Uses of Radioisotopes

Radioactive isotopes have the same chemistry as the stable isotopes of the same element. A molecule doesn't care if its carbon is C-12 or C-14. The difference is that a radioactive atom *announces where it is* every time it decays. That's what almost every use comes down to: either we follow the radiation to see where something went, or we use the radiation's energy to do something, like kill cells.

==== Radioactive Tracers

A *radioactive tracer* (or *radioactive label*) is a radioisotope put into a molecule so we can follow that molecule through a reaction, a plant or a body. Detectors outside can see the radiation, so we don't have to cut anything open to know where the tracer went.

Tracers are how a lot of chemistry got figured out. For example, feeding a plant #ce("CO2") made with C-14 showed every step of how photosynthesis turns carbon dioxide into sugar, because chemists could check which molecules picked up the C-14 and in what order. Tracers can also find leaks in underground pipes, measure how fast water flows, and show how fertilizer gets taken up by crops.

==== Radioisotopes in Medical Imaging

A doctor can give a patient a tracer that collects in one organ, then use a camera that detects gamma rays to see a picture of that organ. This is *nuclear medicine*. The isotope has to give off radiation that gets out of the body (so gamma rays, not alpha particles), and its half-life has to be long enough to do the scan but short enough that it doesn't stick around. Some common ones were in @tab21-medical.

The most used one by far is *technetium-99m*, in about 80% of imaging scans. The "m" means *metastable*: it's an excited nucleus that just gives off a gamma ray and drops to regular Tc-99. Its half-life is 6.01 hours, and it doesn't give off any alpha or beta particles to damage tissue. Hospitals make it on site with a *technetium generator*, which holds molybdenum-99 (half-life 66 hours) stuck on alumina as #ce("MoO4^2-"). The Mo-99 beta decays:

$ #nuc("99", "42", "Mo") -> #nuc("99m", "43", "Tc") + #el $

The pertechnetate ion #ce("TcO4^-") that forms isn't held as tightly, so a salt water solution can wash it out of the generator whenever it's needed. Depending on what it's bonded to, Tc-99m can go to the heart, bones, brain, lungs, liver or kidneys.

*Ex.* A patient gets a dose of Tc-99m ($#half = 6.01$ h). What percent of it is still radioactive 24.0 hours later?

*Solution*

24.0 hours is $24.0 \/ 6.01 = 3.99$ half-lives, so:

$ "fraction left" = (1/2)^(3.99) = 0.0628 $

#align(center)[#ans[6.28% is left after one day]]

So after a day almost all of it has decayed, which is exactly what you want from an imaging isotope. Others go to specific places too: thallium-201 acts like potassium, so it collects in healthy heart muscle and shows parts that aren't getting enough blood. Iodine-131 goes to the thyroid, since the thyroid uses iodine to make its hormones. Sodium-24 shows how blood flows and finds blocked blood vessels. PET scans (21.3) use positron emitters like fluorine-18.

==== Radiation Therapy

Radiation kills cells, and it's especially good at killing cells that are dividing fast, which is exactly what cancer cells do. *Radiation therapy* aims radiation at a tumor to kill it while hurting as little healthy tissue as possible. There are two ways:

- *External beam* - a machine aims gamma rays, X-rays or protons at the tumor from outside. Cobalt-60 was used for this a lot, since it gives off strong gamma rays. It's made by hitting stable cobalt-59 with neutrons, and it beta decays to nickel-60:
  $ #nuc("59", "27", "Co") + #ne -> #nuc("60", "27", "Co") $
  $ #nuc("60", "27", "Co") -> #nuc("60", "28", "Ni") + #el + 2 #ga $
  Newer machines often use a linear accelerator instead
- *Brachytherapy* (internal) - a small radioactive source is put right inside or next to the tumor, like iodine-125 seeds for prostate cancer. Iodine-131 can be swallowed to treat thyroid cancer, since the thyroid soaks it up on its own

The beam is usually aimed from several angles so the tumor gets the full dose but the healthy tissue around it only gets part of it each time.

==== Other Uses of Radioisotopes

Radioisotopes show up in a lot of places outside of medicine:

- *Food irradiation* - gamma rays from Co-60 or Cs-137 kill bacteria and insects in food so it lasts longer. The food doesn't become radioactive, because gamma rays don't change the nuclei in it
- *Sterilizing medical equipment* - same idea, it kills germs on things like syringes after they're sealed in their packages
- *Pest control* - male insects are sterilized with radiation and released, so the females they mate with don't lay eggs that hatch. This got rid of screwworm flies in the US
- *Smoke detectors* - most home smoke detectors have a tiny amount of americium-241 (half-life 432 years). Its alpha particles ionize the air between two plates so a small current flows:
  $ #nuc("241", "95", "Am") -> #nuc("237", "93", "Np") + #al $
  Smoke particles soak up the ions, the current drops, and the alarm goes off
- *Dating* - the C-14, U-238, K-40 and Rb-87 dating methods from 21.3

== Biological Effects of Radiation

The same energy that makes radioisotopes useful also makes them dangerous. This section is about how radiation hurts living things, how we measure it, and how much is too much.

=== Ionizing and Nonionizing Radiation

Radiation is split into two kinds by how much energy it carries:

- *Nonionizing radiation* - low-energy radiation like radio waves, microwaves, infrared and visible light. It can make atoms and molecules vibrate (heat them up) or excite electrons, but it can't knock electrons off completely
- *Ionizing radiation* - high-energy radiation that *can* knock electrons off atoms and molecules, turning them into ions. This includes alpha, beta and gamma radiation, neutrons, X-rays and high-energy UV

Only ionizing radiation does the kind of damage this section is about.

==== Biological Effects of Exposure to Radiation

Ionizing radiation can hurt a cell in two ways. *Direct damage* is when the radiation hits something important, like DNA, and breaks its bonds. *Indirect damage* is when it hits something else first, usually water since cells are mostly water. Radiation knocks an electron off a water molecule, and the #ce("H2O^+") that forms falls apart into a hydroxyl radical, #ce("*OH"). That radical is super reactive and attacks the molecules around it, including DNA. Most radiation damage actually happens the indirect way.

The cells that get hurt the most are the ones that *divide fast*, like bone marrow, skin, the lining of the stomach and intestines, and the cells of a fetus. Cells that don't divide much, like muscle and nerve cells, are more resistant. Damage is also split by who it affects:

- *Somatic damage* - damage to the body of the person who got exposed, like burns, radiation sickness and cancer
- *Genetic damage* - damage to egg or sperm cells, which can get passed on to that person's children

How much damage a radiation source does depends on how far it gets into the body (penetrating power) and how much damage it does along the way (ionizing power). These two go in *opposite* directions. Alpha particles are big and heavy and slam into everything they pass, so they ionize a lot but get stopped really fast. Gamma rays have no mass or charge, so they barely interact, which lets them go a long way but ionize much less along the path. This is shown in @fig21-penetration.

#fig("figures/penetration.svg", [How far each kind of radiation gets. Alpha particles are stopped by a sheet of paper (or the outer layer of dead skin), beta particles by a few millimeters of aluminum, and gamma rays need several centimeters of lead or a lot of concrete. Neutrons, not shown, are best stopped by water or concrete], width: 88%) <fig21-penetration>

As shown in @fig21-penetration, an alpha source *outside* the body is not very dangerous, since the alpha particles can't get past the skin. But *inside* the body (breathed in or swallowed), alpha emitters are the most dangerous kind, because every bit of their energy goes right into the tissue around them. Alpha particles do about 20 times as much damage per distance traveled as gamma rays. Gamma rays are the opposite: dangerous from the outside, since they go right through.

==== Radon Exposure

The biggest source of natural radiation for most people is *radon-222*, a radioactive noble gas. It's part of the uranium-238 series (@fig21-series), so it's made all the time in rocks and soil that have uranium in them. Since it's a gas, it seeps out of the ground and into basements, where it can build up. Radon-222 is an alpha emitter with a half-life of 3.82 days:

$ #nuc("222", "86", "Rn") -> #nuc("218", "84", "Po") + #al $

Breathing it in is the problem. Some of it decays in the lungs, and its products, like polonium-218, are solid alpha emitters that stick to the lung tissue and keep decaying there. Radon is the second leading cause of lung cancer in the US after smoking. Testing a home is cheap, and the EPA's average for US homes is about 1.25 pCi per liter of air. If a home is much higher, better ventilation in the basement can fix it.

=== Measuring Radiation Exposure

Radiation can't be seen, felt or smelled, so we need instruments to measure it. All of them use the fact that radiation ionizes things:

- *Geiger counter* - a tube of gas with a voltage across it. Radiation coming in ionizes the gas, which lets a pulse of current flow, and the counter clicks or counts once for each pulse
- *Scintillation counter* - a material that gives off a flash of light when radiation hits it, and a light sensor counts the flashes
- *Dosimeter* - a badge that people who work around radiation wear to track how much they've gotten over time

==== Units of Radiation Measurement

There are three different things we might want to measure, and each has an SI unit and an older unit, as summarized in @tab21-units:

- *Activity* - how many decays happen per second in a sample. The SI unit is the *becquerel* (Bq), 1 decay per second. The older unit is the *curie* (Ci), $3.7 times 10^10$ decays per second, which is about how active 1 g of radium is
- *Absorbed dose* - how much energy gets absorbed per kilogram of tissue. The SI unit is the *gray* (Gy), 1 J/kg. The older unit is the *rad*, 0.01 J/kg, so 1 Gy = 100 rad
- *Biological dose* - how much damage that energy actually does. Since some radiation does more damage per joule than others, the absorbed dose gets multiplied by the *relative biological effectiveness* (RBE): about 10 for alpha particles, about 2 for protons and neutrons, and 1 for beta and gamma radiation. The SI unit is the *sievert* (Sv) and the older unit is the *rem*, with 1 Sv = 100 rem

$ "Sv" = "RBE" times "Gy" #h(3em) "rem" = "RBE" times "rad" $

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, left, left, left),
    [*Measures*], [*SI unit*], [*Older unit*], [*Conversion*],
    [activity], [becquerel (Bq)], [curie (Ci)], [1 Bq = 1 decay/s \ 1 Ci = $3.7 times 10^10$ Bq],
    [absorbed dose], [gray (Gy)], [rad], [1 Gy = 1 J/kg = 100 rad],
    [biological dose], [sievert (Sv)], [rem], [Sv = RBE × Gy \ 1 Sv = 100 rem],
  ),
  caption: [Units of radiation measurement],
) <tab21-units>

*Ex.* What is the activity of 5.00 g of cobalt-60 ($#half = 5.27$ y), in becquerels and curies? The molar mass of Co-60 is 59.93 g/mol.

*Solution*

+ Number of Co-60 atoms:
  $ 5.00 #x("g") times (1 #x("mol"))/(59.93 #x("g")) times (6.022 times 10^23 "atoms")/(1 #x("mol")) = 5.024 times 10^22 "atoms" $
+ The decay constant has to be in s#super[−1] to get decays per second, so change the half-life to seconds first:
  $ 5.27 #x("y") times (3.156 times 10^7 "s")/(1 #x("y")) = 1.663 times 10^8 "s" $
  $ lambda = 0.693/(1.663 times 10^8 "s") = 4.167 times 10^(-9) "s"^(-1) $
+ Activity is the rate of decay, $"rate" = lambda N$:
  $ (4.167 times 10^(-9))/"s" times 5.024 times 10^22 = 2.093 times 10^14 "Bq" $
+ In curies:
  $ 2.093 times 10^14 #x("Bq") times (1 "Ci")/(3.7 times 10^10 #x("Bq")) = 5.66 times 10^3 "Ci" $

#align(center)[#ans[$2.09 times 10^14$ Bq, or $5.66 times 10^3$ Ci]]

That's about 5700 curies from 5 g, which is a really strong source. That's why Co-60 is used for radiation therapy and food irradiation.

*Ex.* A lab worker accidentally gets an absorbed dose of 1.5 mGy from an alpha source. What is the biological dose in mSv and in rem?

*Solution*

For alpha particles RBE = 10:

$ 1.5 "mGy" times 10 = 15 "mSv" $

$ 15 #x("mSv") times (1 #x("Sv"))/(1000 #x("mSv")) times (100 "rem")/(1 #x("Sv")) = 1.5 "rem" $

#align(center)[#ans[15 mSv, or 1.5 rem]]

=== Effects of Long-term Radiation Exposure on the Human Body

Everyone gets some radiation all the time. The average person in the US gets about *620 mrem* a year. About half of that, around 310 mrem, is natural *background radiation* from radon, cosmic rays, the ground, and radioactive isotopes already in our bodies like K-40 and C-14. Most of the other half is from medical scans and X-rays. To compare, the limit for people who work with radiation is 5000 mrem (5 rem) a year, and the recommended limit for the public from sources other than background and medicine is 100 mrem a year.

Small doses spread out over a long time don't cause any symptoms, but they slightly raise the chance of cancer later. Big doses all at once cause *acute radiation sickness*, and the higher the dose, the worse it gets, as shown in @tab21-shortterm.

#figure(
  table(
    columns: (auto, 1fr),
    align: (center, left),
    [*Dose (rem)*], [*Effect*],
    [5–10], [changes in blood chemistry],
    [50], [nausea],
    [55], [fatigue],
    [70], [vomiting],
    [75], [hair loss],
    [90], [diarrhea],
    [100], [hemorrhage (bleeding)],
    [400], [possible death within 2 months],
    [1000], [destruction of the intestinal lining, internal bleeding, death within 1 to 2 weeks],
    [2000], [damage to the central nervous system, loss of consciousness, death within hours or days],
  ),
  caption: [Effects of a short-term, whole-body radiation dose],
) <tab21-shortterm>

The doses in @tab21-shortterm are huge compared to normal life. A chest X-ray is around 10 mrem, so getting to 50 rem would take about 5000 of them at once.

==== Protecting Yourself from Radiation

There are three ways to cut down how much radiation you get:

- *Time* - the less time spent near a source, the smaller the dose
- *Distance* - the intensity drops with the square of the distance, so moving twice as far away cuts the dose to a quarter
- *Shielding* - putting something between you and the source, chosen for the kind of radiation from @fig21-penetration: nothing much for alpha (as long as it stays outside the body), plastic or aluminum for beta, lead or thick concrete for gamma, and water or concrete for neutrons

#heading(level: 2, numbering: none)[Chapter 21 Summary] <summary21>

*Equations*

- Nuclide notation: $#nuc("A", "Z", "X")$, where A = mass number (protons + neutrons) and Z = atomic number (protons)
- $E = m c^2$, with 1 amu = 931.5 MeV and 1 MeV = $1.602 times 10^(-13)$ J
- Mass defect = (mass of the protons, neutrons and electrons apart) − (mass of the atom)
- Binding energy per nucleon = binding energy / A
- First-order decay: $ln (N_t / N_0) = -lambda t$ and $#half = 0.693 / lambda$
- Fraction left after n half-lives: $(1/2)^n$
- Activity $= lambda N$
- Sv = RBE × Gy, rem = RBE × rad

*Things to MEMORIZE!!!*

- The particles: alpha #al, beta #el, positron #po, neutron #ne, proton #pr, gamma #ga
- In a balanced nuclear equation, *both* the mass numbers and the atomic numbers add up the same on both sides
- What each decay does to A and Z: alpha (A − 4, Z − 2), beta (Z + 1), positron emission and electron capture (Z − 1), gamma (no change)
- Too many neutrons (above the band) → beta decay. Too few neutrons (below the band) → positron emission or electron capture. Z > 83 → usually alpha decay
- Even numbers of protons and neutrons are most stable. Magic numbers: 2, 8, 20, 28, 50, 82 (and 126 for neutrons)
- Iron-56 is near the top of the binding energy curve. Fission (heavy → medium) and fusion (light → heavier) both release energy because they move toward it
- Radioactive decay is first order, so the half-life doesn't depend on how much you start with
- C-14 dating: half-life 5730 y, works up to about 50,000 years. U-238, K-40 and Rb-87 for rocks
- Reactor parts: fuel, moderator, coolant, control rods, shield and containment
- Penetrating power: gamma > beta > alpha. Ionizing power: alpha > beta > gamma
- Activity: Bq and Ci. Absorbed dose: Gy and rad. Biological dose: Sv and rem
