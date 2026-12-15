#import "/template.typ": *

#show: chapter.with(6)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
// Electron configurations from plain strings: "[Ne] 3s2 3p4".
#let ec(s) = s.split(" ").map(t => {
  let m = t.match(regex("^(\d+[spdf])(\d+)$"))
  if m == none { [#t] } else { [#m.captures.at(0)#super(m.captures.at(1))] }
}).join(h(0.3em))

= Electronic Structure and Periodic Properties of Elements

Chapter 2 gave us the nucleus with its protons and neutrons, and electrons "somewhere around it." This chapter is about that "somewhere." Where the electrons are and how much energy they have decides almost everything about how an atom behaves: what ions it makes, how big it is, how badly it wants to react, and why the periodic table has the shape it does.

The story starts with light, because light is how we figured all of this out. Atoms give off and absorb light at very specific colors, and those colors are like fingerprints of where the electrons are. So we'll learn about light first, then use it to build up the modern picture of the atom one step at a time.

== Electromagnetic Energy

Light is one kind of *electromagnetic radiation*: energy that travels through space as a wave made of electric and magnetic fields. Visible light, X-rays, microwaves and radio are all the same thing. The only difference between them is the size of the wave.

- *Wavelength (λ)* - the distance between two matching points on a wave, like crest to crest. It's a length, so it's measured in m or nm
- *Frequency (ν)* - how many waves pass a point each second. It's measured in hertz (Hz), and 1 Hz = 1 #ce("s^-1")
- *Amplitude* - the height of the wave from the middle line. For light, a bigger amplitude means brighter light
- *Speed of light (c)* - every electromagnetic wave moves at the same speed in a vacuum, $c = 2.998 times 10^8$ m/s

All of these are labeled in @fig6-wave. Since every kind of light moves at the same speed, a long wave has to pass by less often (low frequency), and a short wave passes by more often (high frequency). That gives us the first equation of this chapter:

$ c = lambda nu $

Wavelength and frequency are *inversely* related. If one goes up, the other goes down, because their product is always $c$.

#fig("figures/wave.svg", [Two waves moving at the same speed. The red one has a long wavelength and a low frequency, and the violet one has a short wavelength and a high frequency], width: 88%) <fig6-wave>

=== The Electromagnetic Spectrum

The whole range of electromagnetic radiation is called the *electromagnetic spectrum*. As shown in @fig6-spectrum, it goes from gamma rays (wavelengths smaller than a nucleus) all the way to radio waves (wavelengths longer than a building). The part our eyes can see is a tiny slice in the middle, from about 400 nm (violet) to 700 nm (red).

#fig("figures/spectrum.svg", [The electromagnetic spectrum on a log scale. Visible light is only the narrow band from about 400 to 700 nm, shown blown up underneath], width: 95%) <fig6-spectrum>

An easy way to remember the order is that shorter waves carry more energy. That's why UV light gives you a sunburn and X-rays can go through your body, but radio waves pass through you all day and nothing happens.

*Ex.* Sodium vapor streetlights glow yellow-orange at a wavelength of 589 nm. What's the frequency of this light?

*Solution*

+ The speed of light is in meters, so first change nm to m:
  $ 589 #x("nm") times (1 "m") / (10^9 #x("nm")) = 5.89 times 10^(-7) "m" $
+ Rearrange $c = lambda nu$ to get $nu = c / lambda$, and the meters cancel:
  $ nu = (2.998 times 10^8 #x("m") \/ "s") / (5.89 times 10^(-7) #x("m")) = #ans[$5.09 times 10^14$ Hz] $

*Ex.* An FM radio station broadcasts at 101.1 MHz. What's the wavelength?

*Solution*

+ Change MHz to Hz. Mega is $10^6$:
  $ 101.1 #x("MHz") times (10^6 "Hz") / (1 #x("MHz")) = 1.011 times 10^8 "Hz" = 1.011 times 10^8 thin "s"^(-1) $
+ $ lambda = c / nu = (2.998 times 10^8 "m" \/ #x("s")) / (1.011 times 10^8 \/ #x("s")) = #ans[2.965 m] $

That's about the height of a basketball hoop, which is why radio antennas are big and the antenna for visible light (your eye's cone cells) is tiny.

=== Blackbody Radiation and Quantization

For a long time, physicists thought of light as only a wave, and that energy could come in any amount at all. Then they ran into a problem they couldn't explain.

- *Blackbody* - an ideal object that absorbs all light that hits it, and gives off light based only on its temperature. A hot stove coil or the Sun is pretty close to one

When you heat something up, it glows. First it's dull red, then orange, then yellow-white. @fig6-blackbody shows why. At every temperature, the object gives off a spread of wavelengths, and as it gets hotter, the peak moves toward shorter wavelengths. A 3000 K object (like an old light bulb filament) peaks out in the infrared and only a little bit of its light is visible. The Sun's surface is about 5800 K, so its peak lands right in the visible range.

#fig("figures/blackbody.svg", [The light given off by a blackbody at four temperatures. The dots mark each peak. Hotter objects give off much more light, and their peak moves toward shorter (bluer) wavelengths], width: 82%) <fig6-blackbody>

The old wave theory predicted that hot objects should give off more and more light at shorter and shorter wavelengths, without any limit (this failure was nicknamed the "ultraviolet catastrophe"). Real objects don't do this, and the curves in @fig6-blackbody come back down on the short side.

In 1900, Max Planck fixed it with a strange idea. He said energy can only be given off or absorbed in tiny chunks, and the size of one chunk depends on the frequency:

$ E = h nu $

- *Planck's constant (h)* - $h = 6.626 times 10^(-34)$ J·s
- *Quantum* - the smallest chunk of energy that can be absorbed or given off at a certain frequency (plural: quanta)
- *Quantized* - only allowed to have certain values, with nothing in between

To understand this better, let's use a concrete example: a staircase versus a ramp. On a ramp you can stand at any height. On a staircase you can only stand on a step, never between two steps. Planck said energy works like a staircase. This idea that energy is quantized is the start of *quantum theory*, and it's the theme of this whole chapter.

=== The Photoelectric Effect

The second big problem was the *photoelectric effect*: when light shines on a metal, it can knock electrons out of it. The weird part is which light works. As shown in @fig6-photoelectric, red light doesn't knock out any electrons, even if it's super bright. Violet light kicks electrons out right away, even if it's dim.

- *Threshold frequency (ν#sub[0])* - the lowest frequency of light that can knock an electron out of a certain metal. Below it, nothing comes out, no matter how bright the light is

#fig("figures/photoelectric.svg", [The photoelectric effect. Left: only light above the threshold frequency knocks electrons out of the metal. Right: above the threshold, the electron's kinetic energy goes up in a straight line with a slope equal to Planck's constant], width: 95%) <fig6-photoelectric>

In 1905, Einstein explained this by saying light itself comes in particles called *photons*, and each photon carries $E = h nu$. One photon hits one electron. If that photon doesn't have enough energy to rip the electron loose, it doesn't matter how many photons you throw at it (brighter light just means more photons, each one still too weak). Once the photon has enough energy, whatever is left over becomes the electron's kinetic energy:

$ "KE"_"electron" = h nu - h nu_0 = h (nu - nu_0) $

That's the straight line in the right half of @fig6-photoelectric. So light acts like a wave in some experiments and like a stream of particles in others. This is called *wave-particle duality*, and it turns out to be true for electrons too (more on that in Section 6.3).

*Ex.* What's the energy of one photon of the 589 nm streetlight from earlier? What's the energy of a whole mole of them?

*Solution*

+ We already found $nu = 5.09 times 10^14 thin "s"^(-1)$. Plug it into $E = h nu$, and the seconds cancel:
  $ E = (6.626 times 10^(-34) "J" dot #x("s")) times (5.09 times 10^14 thin #x("s")^(-1)) = #ans[$3.37 times 10^(-19)$ J] $
+ For a mole, multiply by Avogadro's number:
  $ (3.37 times 10^(-19) #x("J")) / (1 #x("photon")) times (6.022 times 10^23 #x("photon")) / (1 "mol") times (1 "kJ") / (10^3 #x("J")) = #ans[203 kJ/mol] $

That's in the same range as the energy of a chemical bond, which is why visible and UV light can make chemical reactions happen (like your skin making vitamin D, or a photo fading in the sun).

*Ex.* A metal has a threshold frequency of $5.00 times 10^14$ Hz. Light with a wavelength of 400. nm shines on it. Will electrons come out, and if so, what's their kinetic energy?

*Solution*

+ Find the frequency of the light:
  $ nu = c / lambda = (2.998 times 10^8 #x("m") \/ "s") / (4.00 times 10^(-7) #x("m")) = 7.495 times 10^14 thin "s"^(-1) $
+ $7.495 times 10^14$ is bigger than the threshold ($5.00 times 10^14$), so yes, electrons come out
+ $ "KE" = h(nu - nu_0) = (6.626 times 10^(-34) "J" dot #x("s"))(2.495 times 10^14 thin #x("s")^(-1)) = #ans[$1.65 times 10^(-19)$ J] $

This is the black dot on the graph in @fig6-photoelectric. Red light at 700 nm would have $nu = 4.28 times 10^14$ Hz, which is below the threshold, so it wouldn't knock out anything.

=== Line Spectra

The last piece of the puzzle is what happens when you run electricity through a gas, like in a neon sign. The gas glows, but if you split that light with a prism, you don't get a full rainbow. You only get a few sharp, bright lines.

- *Continuous spectrum* - every wavelength in a range, with no gaps (like white light from the Sun or a light bulb)
- *Line spectrum* - only a few specific wavelengths, with dark gaps in between. Each element has its own pattern, so it works like a fingerprint

The difference is shown in @fig6-linespectra. Hydrogen only gives off visible light at 410, 434, 486 and 656 nm. This is how we know what stars are made of. Astronomers just split their light and match up the lines!

#fig("figures/line-spectra.svg", [A continuous spectrum (top) next to the visible line spectrum of hydrogen (bottom). Hydrogen gives off only four visible wavelengths], width: 90%) <fig6-linespectra>

In the 1880s, Johann Balmer and Johannes Rydberg found that hydrogen's lines all fit one formula:

$ 1 / lambda = R_infinity (1 / n_1^2 - 1 / n_2^2) $

Here $R_infinity = 1.097 times 10^7$ #ce("m^-1") (the Rydberg constant) and $n_1$ and $n_2$ are whole numbers with $n_2 > n_1$. Nobody knew *why* it worked, or why only whole numbers fit. That's what the Bohr model explained.

== The Bohr Model

In 1913, Niels Bohr put the quantum idea inside the atom. His model of hydrogen had a single electron going around the nucleus in a circle, like a planet around the Sun, but with one big rule: the electron can only be in certain orbits, each with a certain energy. It can't be anywhere in between.

- *Ground state* - the lowest energy state an atom can be in ($n = 1$ for hydrogen)
- *Excited state* - any state with more energy than the ground state ($n = 2, 3, 4, ...$)
- *Principal quantum number (n)* - the whole number that labels each allowed orbit and its energy

The energy of each orbit is

$ E_n = - (k Z^2) / n^2 quad quad k = 2.179 times 10^(-18) "J" $

Z is the nuclear charge, which is 1 for hydrogen. The energy is negative because the electron is stuck to the nucleus. Zero energy means the electron is completely pulled away ($n = infinity$), so a bound electron has *less* energy than a free one. The lower (more negative) the energy, the tighter the electron is held.

=== Absorbing and Emitting Light

An electron can jump between orbits, but only if it gains or loses exactly the energy difference between them. That energy comes in or goes out as one photon:

$ Delta E = E_"final" - E_"initial" = k (1 / n_"initial"^2 - 1 / n_"final"^2) $

As shown in @fig6-bohr, when the electron *absorbs* a photon with exactly the right energy, it jumps up to a higher orbit. When it falls back down, it *emits* a photon with that same energy. Since only certain jumps are possible, only certain photon energies (and so only certain wavelengths) come out. That's exactly why hydrogen has a line spectrum and not a rainbow!

#fig("figures/bohr.svg", [The Bohr model of hydrogen. The electron goes up an orbit when it absorbs a photon and comes back down when it gives one off. The 2 to 3 jump matches hydrogen's red 656 nm line. Orbit sizes aren't to scale], width: 92%) <fig6-bohr>

*Ex.* What's the wavelength of light given off when an electron in a hydrogen atom drops from $n = 3$ to $n = 2$?

*Solution*

+ Find the energy of the jump:
  $ Delta E = 2.179 times 10^(-18) "J" (1 / 2^2 - 1 / 3^2) = 2.179 times 10^(-18) "J" (0.13889) = 3.026 times 10^(-19) "J" $
+ This is the energy of the photon that comes out. Combine $E = h nu$ and $c = lambda nu$ to get $lambda = h c \/ E$:
  $ lambda = ((6.626 times 10^(-34) #x("J") dot #x("s"))(2.998 times 10^8 "m" \/ #x("s"))) / (3.026 times 10^(-19) #x("J")) = 6.565 times 10^(-7) "m" $
+ Change to nm:
  $ 6.565 times 10^(-7) #x("m") times (10^9 "nm") / (1 #x("m")) = #ans[656 nm] $

That's the red line in hydrogen's spectrum from @fig6-linespectra. Bohr's model predicted it exactly, which is a big reason people took it seriously.

=== Spectral Series

Every possible downward jump makes one line, and the jumps are grouped by where they land. The energy levels and the jumps are drawn in @fig6-hlevels. The levels get closer and closer together as $n$ goes up, because $1 \/ n^2$ shrinks fast.

#fig("figures/h-levels.svg", [Energy levels of the hydrogen atom and the jumps that make its spectral series. Arrows that land on n = 2 are visible light, drawn in their actual colors. The levels are spaced by 1/n here instead of to scale, so the top ones don't run together], width: 88%) <fig6-hlevels>

Jumps that land on $n = 1$ are the biggest drops, so they give off UV light. Jumps that land on $n = 2$ happen to be in the visible range, and those are the four lines we can see. Everything that lands on $n = 3$ or higher is infrared. These groups are listed in @tab6-series.

#figure(
  table(
    columns: 4,
    align: (left, center, left, left),
    [*Series*], [*Lands on*], [*Type of light*], [*Example line*],
    [Lyman], [$n = 1$], [ultraviolet], [2 → 1, 122 nm],
    [Balmer], [$n = 2$], [visible], [3 → 2, 656 nm (red)],
    [Paschen], [$n = 3$], [infrared], [4 → 3, 1875 nm],
    [Brackett], [$n = 4$], [infrared], [5 → 4, 4051 nm],
  ),
  caption: [The spectral series of hydrogen. Each series is every jump that ends on the same level],
) <tab6-series>

If you look back at the Rydberg formula, $n_1$ is the level the electron lands on and $n_2$ is where it started. $R_infinity$ is really just $k \/ h c$. The formula that people found by fitting data turned out to come straight from Bohr's energy levels.

*Ex.* How much energy does it take to remove the electron from a hydrogen atom in its ground state? Give the answer in kJ/mol.

*Solution*

+ Removing the electron means going from $n = 1$ to $n = infinity$, and $1 \/ infinity^2 = 0$:
  $ Delta E = k (1 / 1^2 - 0) = 2.179 times 10^(-18) "J per atom" $
+ $ (2.179 times 10^(-18) #x("J")) / (1 "atom") times (6.022 times 10^23 "atom") / (1 "mol") times (1 "kJ") / (10^3 #x("J")) = #ans[1312 kJ/mol] $

Hold on to this number. It's hydrogen's *ionization energy*, and it'll show up again in Section 6.5.

=== Where the Bohr Model Breaks

The Bohr model works perfectly for hydrogen and for any ion with just one electron (like #ce("He^+") or #ce("Li^2+"), which is why there's a $Z^2$ in the formula). But it falls apart as soon as there are two electrons, because it doesn't account for electrons pushing on each other. It also says the electron moves in a neat circle with an exact path, and that turns out to be wrong. What we keep from Bohr is the big idea: *the energy of an electron in an atom is quantized*.

== Development of Quantum Theory

The fix for the Bohr model came from flipping the question around. If light (a wave) can act like a particle, can a particle like an electron act like a wave?

=== Electrons as Waves

In 1924, Louis de Broglie said yes. Any moving object has a wavelength:

$ lambda = h / (m v) $

where $m$ is the mass and $v$ is the speed. For anything big, the wavelength is way too small to ever notice. For something as light as an electron, the wavelength is about the size of an atom, so the wave behavior really matters. This was later proven when beams of electrons were shown to make the same kind of interference patterns that light does.

*Ex.* Compare the de Broglie wavelength of an electron ($9.109 times 10^(-31)$ kg) moving at $1.00 times 10^6$ m/s with a 0.145 kg baseball thrown at 40.0 m/s.

*Solution*

+ A joule is a kg·m#super[2]/s#super[2], so J·s is kg·m#super[2]/s. Dividing that by kg·m/s leaves just meters
+ Electron:
  $ lambda = (6.626 times 10^(-34)) / ((9.109 times 10^(-31))(1.00 times 10^6)) = #ans[$7.27 times 10^(-10)$ m] = 727 "pm" $
+ Baseball:
  $ lambda = (6.626 times 10^(-34)) / ((0.145)(40.0)) = #ans[$1.14 times 10^(-34)$ m] $

The electron's wavelength is a few times the size of an atom. The baseball's is about $10^(-19)$ times the size of a *proton*, so we'll never see a baseball act like a wave.

Thinking of the electron as a wave also explains Bohr's allowed orbits. To understand this better, let's use a concrete example: a guitar string. As shown on the left of @fig6-standing, a string that's pinned down at both ends can only vibrate in certain ways, with a whole number of half-waves fitting between the ends. These are called *standing waves*, and the points that don't move at all are called *nodes*.

#fig("figures/standing.svg", [Left: a string pinned at both ends can only hold whole numbers of half-waves. Right: an electron wave around a nucleus has to line up with itself, so only certain sizes (and energies) are allowed], width: 95%) <fig6-standing>

An electron wave wrapped around a nucleus has the same kind of rule. It has to connect back up with itself after one trip around. If it fits a whole number of wavelengths, it lines up. If it doesn't, it cancels itself out. Only certain wavelengths fit, so only certain energies are allowed. So quantization is just what happens to a wave that's trapped in a small space!

=== The Heisenberg Uncertainty Principle

If an electron is a wave, it doesn't have one exact spot, so asking "exactly where is it, and exactly how fast is it going?" doesn't really make sense. Werner Heisenberg put this into an equation in 1927:

$ Delta x dot Delta p >= h / (4 pi) $

- *Heisenberg uncertainty principle* - you can't know both the exact position ($x$) and the exact momentum ($p = m v$) of a particle at the same time. The more exactly you pin down one, the less exactly you can know the other

This is the final nail in the Bohr model's coffin. An electron can't be moving in a neat circle with an exact path, because that would mean knowing exactly where it is and how fast it's moving at every moment. So instead of orbits, we can only talk about *where the electron is likely to be*.

=== The Schrödinger Equation and Orbitals

In 1926, Erwin Schrödinger wrote an equation that treats the electron as a 3D wave. Solving it gives a set of *wavefunctions* (ψ, the Greek letter psi), and each one has its own energy.

- *Wavefunction (ψ)* - a math function that describes the electron wave. ψ by itself doesn't have a physical meaning
- *ψ#super[2]* - the probability density. It tells you how likely you are to find the electron at a certain spot
- *Orbital* - a wavefunction of an electron in an atom, or the 3D region where that electron is likely to be found. This is the quantum version of Bohr's orbit

An orbital isn't a path the electron follows. It's more like a cloud that shows where the electron probably is. The cloud is thick where ψ#super[2] is big and thin where ψ#super[2] is small.

@fig6-radial shows this for the s orbitals of hydrogen. The graphs show how likely the electron is to be at each distance from the nucleus, and the pictures on the right are slices through the cloud. The 1s orbital is small and tight. The 2s and 3s orbitals are much bigger, and they have spherical *nodes*, which are shells where the probability drops all the way to zero (the white rings).

#fig("figures/radial.svg", [The 1s, 2s and 3s orbitals of hydrogen. The graphs show how likely the electron is to be found at each distance from the nucleus, and the slices show the electron cloud. Each bigger s orbital adds one more spherical node], width: 92%) <fig6-radial>

A pattern you can see in @fig6-radial: an orbital with a principal quantum number of $n$ has $n - 1$ nodes in total. 1s has none, 2s has one and 3s has two.

=== Quantum Numbers

Each orbital has an address made of *quantum numbers*. There are four of them, and they're laid out in @tab6-qn. The first three come out of the Schrödinger equation and describe the orbital. The fourth one describes the electron in it.

#figure(
  table(
    columns: (auto, auto, auto, 1fr),
    align: (left, center, left, left),
    [*Name*], [*Symbol*], [*Allowed values*], [*What it tells you*],
    [principal], [$n$], [1, 2, 3, ...], [the shell. Bigger $n$ means bigger orbital, farther from the nucleus, higher energy],
    [angular momentum (secondary)], [$l$], [0 up to $n - 1$], [the subshell and its shape: $l = 0, 1, 2, 3$ is s, p, d, f],
    [magnetic], [$m_l$], [$-l$ up to $+l$], [which orbital in the subshell (how it's pointed in space)],
    [spin], [$m_s$], [$+1/2$ or $-1/2$], [which way the electron spins],
  ),
  caption: [The four quantum numbers. Each one is only allowed certain values, and the allowed values depend on the number above it],
) <tab6-qn>

- *Shell* - all the orbitals with the same $n$
- *Subshell* - all the orbitals in a shell with the same $l$ (the 2p subshell, the 3d subshell, ...)

The letters s, p, d and f come from old names for lines in spectra (sharp, principal, diffuse, fundamental), so don't try to find a deeper meaning in them. *MEMORIZE THEM!!!* $l = 0$ is s, $l = 1$ is p, $l = 2$ is d and $l = 3$ is f.

The rules stack on top of each other like this. Pick $n$. That decides which values of $l$ are allowed. Then each $l$ decides which values of $m_l$ are allowed, and the number of $m_l$ values is the number of orbitals in that subshell. So an s subshell always has 1 orbital, p has 3, d has 5 and f has 7. Everything adds up in @tab6-shells.

#figure(
  table(
    columns: 6,
    align: center,
    [*n*], [*l values*], [*Subshells*], [*Orbitals in each*], [*Total orbitals (n#super[2])*], [*Max e#super[−] (2n#super[2])*],
    [1], [0], [1s], [1], [1], [2],
    [2], [0, 1], [2s, 2p], [1, 3], [4], [8],
    [3], [0, 1, 2], [3s, 3p, 3d], [1, 3, 5], [9], [18],
    [4], [0, 1, 2, 3], [4s, 4p, 4d, 4f], [1, 3, 5, 7], [16], [32],
  ),
  caption: [The subshells and orbitals in the first four shells. Each orbital holds up to 2 electrons],
) <tab6-shells>

*Ex.* Which of these sets of quantum numbers $(n, l, m_l, m_s)$ are allowed? (a) $(2, 2, 0, +1/2)$ (b) $(3, 1, -1, +1/2)$ (c) $(4, 3, -4, -1/2)$ (d) $(1, 0, 0, -1/2)$

*Solution*

+ (a) $l$ can only go up to $n - 1 = 1$, so $l = 2$ is #ans[not allowed]. There's no 2d subshell!
+ (b) $l = 1$ is fine for $n = 3$, and $m_l = -1$ is between $-1$ and $+1$. #ans[Allowed], it's a 3p electron
+ (c) $l = 3$ is fine for $n = 4$, but $m_l$ can only go from $-3$ to $+3$, so #ans[not allowed]
+ (d) #ans[Allowed]. It's a 1s electron, the one in a hydrogen atom's ground state

*Ex.* How many orbitals are in the 4d subshell, and what are their $m_l$ values?

*Solution*

+ d means $l = 2$, so $m_l$ can be $-2, -1, 0, +1, +2$
+ That's #ans[5 orbitals], which can hold 10 electrons in total

=== Shapes of the Orbitals

The shape of an orbital depends on $l$, and the sketches in @fig6-orbitals show the usual ones. These are the surfaces that hold most (like 90%) of the electron cloud.

- *s orbitals* ($l = 0$) - spheres. There's one per shell
- *p orbitals* ($l = 1$) - two lobes on opposite sides of the nucleus, with a node through the nucleus between them. There are three, one along each axis, named p#sub[x], p#sub[y] and p#sub[z]
- *d orbitals* ($l = 2$) - mostly four-leaf clovers. There are five. Four of them have their lobes in a plane, and d#sub[z²] is two lobes along z with a ring (a donut) around the middle
- *f orbitals* ($l = 3$) - seven of them, with even more complicated shapes. You won't need to draw these

#fig("figures/orbitals.svg", [The shapes of the s, p and d orbitals. The colors show the sign (phase) of the wavefunction in each lobe, which matters later when orbitals overlap to make bonds], width: 92%) <fig6-orbitals>

The two colors in @fig6-orbitals aren't positive and negative charges! They're the sign of ψ, like the crest and the trough of a wave. They don't matter yet, but they will in Chapter 8 when we combine orbitals to make bonds.

=== Electron Spin

The fourth quantum number came from an experiment instead of the Schrödinger equation. In the Stern-Gerlach experiment, a beam of silver atoms was shot through an uneven magnet. As shown in @fig6-sterngerlach, the beam split into exactly two spots, not one smear. So electrons act like tiny magnets that can point only two ways.

#fig("figures/stern-gerlach.svg", [The Stern-Gerlach experiment. A magnet splits a beam of atoms into exactly two beams, one for each electron spin], width: 88%) <fig6-sterngerlach>

- *Spin quantum number ($m_s$)* - $+1/2$ ("spin up", drawn ↑) or $-1/2$ ("spin down", drawn ↓)

The electron isn't really spinning like a top (it doesn't have a size to spin with), but it acts like a spinning charge would, so the name stuck.

=== The Pauli Exclusion Principle

- *Pauli exclusion principle* - no two electrons in the same atom can have the same set of all four quantum numbers

What this means in practice is that each orbital can hold *at most two electrons*, and if there are two, they have to have opposite spins. Two electrons in the same orbital already share $n$, $l$ and $m_l$, so the only thing left to make them different is $m_s$, and there are only two choices. This is where the "2" in "$2n^2$ electrons per shell" in @tab6-shells comes from.

== Electronic Structure of Atoms (Electron Configurations)

Now we can put electrons into atoms. The *electron configuration* of an atom lists which orbitals its electrons are in.

To understand this better, let's use a concrete example: sulfur, which has 16 electrons.

#align(center)[#ec("1s2 2s2 2p6 3s2 3p4")]

The big number is the shell ($n$), the letter is the subshell ($l$), and the little superscript is how many electrons are in that subshell. The superscripts add up to the total number of electrons (2 + 2 + 6 + 2 + 4 = 16).

=== Orbital Energies and the Aufbau Principle

- *Aufbau principle* - electrons fill the lowest-energy orbitals first, and then go up one at a time ("Aufbau" is German for "building up")

In hydrogen, all the orbitals in a shell have the same energy. Once there's more than one electron, that's not true anymore. The electrons push on each other, and the subshells in a shell split apart, with $s < p < d < f$. The splitting gets big enough that the shells start to overlap, as shown in @fig6-energyboxes. The famous one is that *4s is lower than 3d*, so 4s fills first.

#fig("figures/energy-boxes.svg", [Approximate orbital energies in an atom with many electrons. Each box is one orbital. Subshells in the same shell split apart, and 4s ends up below 3d], width: 70%) <fig6-energyboxes>

You don't have to memorize the order, because the diagonal rule in @fig6-diagonal gives it to you. Write the subshells in rows by shell, then follow the arrows from top right to bottom left.

#fig("figures/diagonal.svg", [The diagonal rule for the order that subshells fill. Write the subshells in rows by shell and follow each arrow from its top right to its bottom left], width: 88%) <fig6-diagonal>

Even better, the periodic table *is* the filling order. Each block of the table matches the kind of subshell being filled, as shown in @fig6-ptableblocks. So to write a configuration, just read across the table from H until you reach your element.

- *s block* - groups 1 and 2 (plus He). The last electron goes into an ns subshell
- *p block* - groups 13 to 18. The last electron goes into np
- *d block* - groups 3 to 12, the transition metals. The last electron goes into (n − 1)d, one shell behind the row number
- *f block* - the lanthanides and actinides. The last electron goes into (n − 2)f

#fig("figures/ptable-blocks.svg", [The periodic table split into s, p, d and f blocks. Reading across a row tells you which subshell is filling, so the table works as a map of the filling order], width: 95%) <fig6-ptableblocks>

The d block being one row behind is why the 3d metals (Sc to Zn) are in period 4. The table is basically telling you that 4s fills before 3d.

=== Hund's Rule and Orbital Diagrams

An *orbital diagram* draws each orbital as a box and each electron as an arrow (up or down for its spin). When a subshell has more than one orbital, there's one more rule for how to fill it.

- *Hund's rule* - in a subshell, electrons go into separate orbitals one at a time with the same spin, before any of them pair up

The reason is that electrons repel each other. Two electrons in the same orbital are squeezed into the same space, which costs energy. If there's an empty orbital with the same energy available, it's cheaper for the electron to go there. It's like people getting on a bus: everyone takes their own empty row before anyone sits next to a stranger.

Notice in @fig6-hund how carbon's two 2p electrons are in separate boxes, and nitrogen's three 2p electrons are each in their own box, all pointing up. Oxygen has to pair one up because it has four 2p electrons and only three boxes. The last diagram is wrong because it pairs nitrogen's electrons when there's still an empty box.

#fig("figures/hund.svg", [Orbital diagrams for carbon, nitrogen and oxygen. Hund's rule puts one electron in each 2p orbital before any of them pair up, so the last diagram for nitrogen is wrong], width: 95%) <fig6-hund>

- *Unpaired electrons* - electrons alone in their orbital. Atoms with unpaired electrons are attracted to a magnet (*paramagnetic*). Atoms with every electron paired are slightly pushed away (*diamagnetic*)

All of period 2 is laid out in @tab6-period2.

#figure(
  table(
    columns: 4,
    align: (left, center, left, center),
    [*Element*], [*Electrons*], [*Electron configuration*], [*Unpaired electrons*],
    [H], [1], [#ec("1s1")], [1],
    [He], [2], [#ec("1s2")], [0],
    [Li], [3], [#ec("1s2 2s1")], [1],
    [Be], [4], [#ec("1s2 2s2")], [0],
    [B], [5], [#ec("1s2 2s2 2p1")], [1],
    [C], [6], [#ec("1s2 2s2 2p2")], [2],
    [N], [7], [#ec("1s2 2s2 2p3")], [3],
    [O], [8], [#ec("1s2 2s2 2p4")], [2],
    [F], [9], [#ec("1s2 2s2 2p5")], [1],
    [Ne], [10], [#ec("1s2 2s2 2p6")], [0],
  ),
  caption: [Electron configurations of the first 10 elements. The number of unpaired electrons comes from Hund's rule],
) <tab6-period2>

=== Core and Valence Electrons

Writing out every orbital gets long fast, so we use a shortcut.

- *Core electrons* - the inner electrons, in the same arrangement as the noble gas before the element
- *Valence electrons* - the outermost electrons, the ones that do the reacting. For main group elements, these are the electrons in the highest ns and np subshells
- *Noble gas shorthand* - write the noble gas before the element in brackets for the core, then just write the rest. Na is #ec("[Ne] 3s1") instead of #ec("1s2 2s2 2p6 3s1")

@fig6-corevalence shows this for sodium and chlorine. Both have a neon core of 10 electrons. Sodium has 1 valence electron and chlorine has 7, which lines up with their group numbers (1 and 17). This is the whole reason elements in the same group act alike. They have the same number of valence electrons in the same kind of subshell!

#fig("figures/core-valence.svg", [Sodium and chlorine drawn as shells. Both have the same 10 core electrons as neon (gray). Sodium has 1 valence electron and chlorine has 7 (orange)], width: 82%) <fig6-corevalence>

*Ex.* Write the full electron configuration and the noble gas shorthand for sulfur. How many valence and unpaired electrons does it have?

*Solution*

+ S has 16 electrons. Follow the table across: #ec("1s2 2s2 2p6 3s2 3p4")
+ The noble gas before S is Ne (10 electrons), so the shorthand is #ans[#ec("[Ne] 3s2 3p4")]
+ The valence electrons are everything in shell 3: 2 + 4 = #ans[6 valence electrons] (S is in group 16)
+ For the 3p#super[4], the first three go one per box and the fourth pairs up, just like oxygen in @fig6-hund. That leaves #ans[2 unpaired electrons]

*Ex.* Write the electron configuration of iron (Fe, 26 electrons), and then of the #ce("Fe^3+") ion.

*Solution*

+ The noble gas before Fe is Ar (18). After that, 4s fills (2), then 3d gets the last 6: #ans[#ec("[Ar] 4s2 3d6")]
+ When a transition metal makes a cation, it loses the *4s electrons first*, even though 4s filled first. #ce("Fe^3+") loses 2 electrons from 4s and 1 from 3d: #ans[#ec("[Ar] 3d5")]
+ The 3d#super[5] has one electron in each of the 5 boxes, so #ce("Fe^3+") has 5 unpaired electrons

(Why does 4s go first both ways? Once the 3d orbitals have electrons in them, 4s is actually a bit higher in energy than 3d. It's just easier to fill 4s when the atom is being built up. So "last in, first out" doesn't work here. 4s is first in AND first out.)

*Ex.* Write the configuration of the bromide ion, #ce("Br^-").

*Solution*

+ Br has 35 electrons, so #ce("Br^-") has 36
+ #ec("[Ar] 4s2 3d10 4p6"), which is the same as #ans[#ec("[Kr]")]. Bromide has the same configuration as the noble gas krypton

=== Exceptions to the Filling Order

A few transition metals don't follow the diagonal rule. The two you need to know are chromium and copper, shown in @fig6-exceptions.

#fig("figures/exceptions.svg", [Chromium and copper move one 4s electron into 3d, which gives a half-full (Cr) or full (Cu) d subshell], width: 90%) <fig6-exceptions>

- *Cr* - expected #ec("[Ar] 4s2 3d4"), but it's actually #ec("[Ar] 4s1 3d5")
- *Cu* - expected #ec("[Ar] 4s2 3d9"), but it's actually #ec("[Ar] 4s1 3d10")

4s and 3d are so close in energy that moving one electron over doesn't cost much. In return, chromium gets 6 unpaired electrons that don't have to share a box, and copper gets a completely full d subshell. Both of those are extra stable. The same thing happens below them in the table (Mo, Ag and Au).

== Periodic Variations in Element Properties

Now that we know where the electrons are, we can explain the trends on the periodic table. Almost every trend comes down to one question: *how strongly does the nucleus pull on the outer electrons?*

=== Shielding and Effective Nuclear Charge

An outer electron doesn't feel the full charge of the nucleus, because the inner electrons are in the way. They repel the outer electron, which cancels out part of the nucleus's pull.

- *Shielding* - inner (core) electrons blocking outer electrons from the full nuclear charge
- *Effective nuclear charge ($Z_"eff"$)* - the charge an outer electron actually feels. $Z_"eff" = Z - S$, where Z is the number of protons and S is the amount of shielding

To understand this better, let's use a concrete example: sodium's valence electron. As shown in @fig6-shielding, sodium's nucleus has +11, but the 10 core electrons sit between it and the 3s electron. If they shielded perfectly, the 3s electron would only feel about +1. (The real number is a bit higher, around +2.5, because the 3s electron spends a little of its time close to the nucleus, inside the core.)

#fig("figures/shielding.svg", [Shielding in sodium. The 10 core electrons block most of the +11 nuclear charge, so the 3s electron feels a much weaker effective charge], width: 85%) <fig6-shielding>

*Going across a period*, each new element adds one proton and one electron, but the new electron goes in the *same shell*. Electrons in the same shell are bad at shielding each other, so $Z_"eff"$ goes up across a period. *Going down a group*, $Z_"eff"$ on the valence electrons stays about the same, but they're in a bigger shell that's farther from the nucleus.

=== Atomic Radius

An atom doesn't have a hard edge (the electron cloud just fades out), so we measure its size from bonds.

- *Covalent radius* - half the distance between the nuclei of two identical atoms bonded together. For example, the Cl–Cl distance in #ce("Cl2") is 198 pm, so the radius of Cl is 99 pm

The two trends in @fig6-radiusgrid:

- *Down a group, radius gets bigger.* Each row adds a whole new shell, and the valence electrons are farther out
- *Across a period (left to right), radius gets smaller.* The electrons are in the same shell, but $Z_"eff"$ goes up, so the nucleus pulls them in tighter

#fig("figures/radius-grid.svg", [Covalent radii (in pm) of the main group elements in periods 1 to 4, with each circle drawn to scale. Atoms get bigger going down a group and smaller going across a period], width: 85%) <fig6-radiusgrid>

That second one feels backwards at first, because the atoms on the right have *more* electrons. But the extra electrons all go in the same shell, and the extra protons pull that shell in harder. This is why fluorine (71 pm) is about half the size of lithium (134 pm).

Plotted against atomic number in @fig6-radiuschart, the trend makes a sawtooth. The radius jumps way up at every alkali metal (a new shell starts) and then slides down across the period. In the middle of period 4, the transition metals barely change in size, because their new electrons go into an inner 3d subshell that shields the outer 4s electrons pretty well.

#fig("figures/radius-chart.svg", [Covalent radius against atomic number for H to Kr. Each alkali metal (orange) starts a new shell, so the radius jumps up and then shrinks across the period toward the noble gas (purple)], width: 90%) <fig6-radiuschart>

*Ex.* Put these in order from smallest to largest radius: Ca, Mg, S.

*Solution*

+ Mg and S are both in period 3. S is farther right, so it's smaller: S < Mg
+ Ca is right below Mg in group 2, so it's bigger: Mg < Ca
+ #ans[S < Mg < Ca] (102 pm, 130 pm, 174 pm)

=== Ionic Radius

Ions are a different size than the atoms they came from. Both changes are shown in @fig6-ions.

- *Cations are smaller than their atoms.* When Na loses its 3s electron, it loses its whole outer shell. What's left (#ce("Na^+")) is just the neon core, with 11 protons pulling on only 10 electrons
- *Anions are bigger than their atoms.* When Cl gains an electron, there are now 18 electrons and still only 17 protons. The extra electron repulsion pushes the cloud out

#fig("figures/ions.svg", [Sodium shrinks when it loses an electron, and chlorine grows when it gains one. All four circles are drawn to scale], width: 85%) <fig6-ions>

- *Isoelectronic* - having the same number of electrons (and the same configuration). #ce("N^3-"), #ce("O^2-"), #ce("F^-"), Ne, #ce("Na^+"), #ce("Mg^2+") and #ce("Al^3+") all have 10 electrons

For an isoelectronic series, the electrons are identical, so the only difference is the number of protons. More protons means a stronger pull on the same 10 electrons, so the ion is smaller. As shown in @fig6-isoelectronic, #ce("N^3-") (7 protons) is almost three times as wide as #ce("Al^3+") (13 protons).

#fig("figures/isoelectronic.svg", [An isoelectronic series. Every ion here has 10 electrons, so more protons pull them in tighter and the ion gets smaller], width: 88%) <fig6-isoelectronic>

*Ex.* Which is bigger, #ce("Na^+") or #ce("Mg^2+")?

*Solution*

+ Both have 10 electrons, so they're isoelectronic
+ Na has 11 protons and Mg has 12, so Mg pulls harder. #ans[#ce("Na^+") is bigger] (98 pm vs. 79 pm)

=== Ionization Energy

- *Ionization energy (IE)* - the energy needed to remove the most loosely held electron from an atom in the gas phase: #ce("X(g) -> X^+(g) + e^-")
- *First ionization energy (IE#sub[1])* - removing the first electron. *Second ionization energy (IE#sub[2])* - removing the next one from the +1 ion, and so on

It always takes energy to pull an electron off (IE is always positive), but some atoms hold on a lot harder than others. The trends are the opposite of the size trend, and for the same reason. A small atom holds its electrons close and tight.

- *Across a period, IE goes up.* $Z_"eff"$ goes up and the atom gets smaller
- *Down a group, IE goes down.* The valence electron is farther away and easier to remove

@fig6-iechart shows the first ionization energies from H to Kr. The noble gases are the peaks (they hold their electrons the tightest of all) and the alkali metals are the valleys. Notice that hydrogen is at 1312 kJ/mol, which is the number we got from the Bohr model in Section 6.2.

#fig("figures/ie-chart.svg", [First ionization energy for H to Kr. Noble gases (purple) are the peaks and alkali metals (orange) are the low points. B and O break the trend by dipping below the element right before them], width: 90%) <fig6-iechart>

There are two dips that break the trend in every period, and both come from electron configurations. They're explained in @fig6-iedips.

- *B is lower than Be.* Boron's outer electron is the first one in 2p, which is higher in energy than 2s and partly shielded by it. So it's easier to remove than one of beryllium's 2s electrons
- *O is lower than N.* Oxygen's fourth 2p electron has to pair up in a box that already has an electron. The two repel each other, so one of them is easier to remove. Nitrogen has a half-full 2p subshell with no pairs at all

#fig("figures/ie-dips.svg", [Why B and O have lower ionization energies than the elements before them. The orange electron is the one that comes off], width: 95%) <fig6-iedips>

=== Successive Ionization Energies

Each electron you remove is harder than the one before, because the ion is getting more and more positive. But it's not a smooth climb. As shown in @fig6-successive, there's a huge jump once you run out of valence electrons and have to start pulling from the core. That's because a core electron is in a lower shell, much closer to the nucleus, and barely shielded at all.

#fig("figures/successive.svg", [The first four ionization energies of Na, Mg and Al. Each jumps way up once all the valence electrons are gone and a core electron has to come off (red)], width: 82%) <fig6-successive>

The exact numbers are in @tab6-succ. Sodium jumps after 1 electron, magnesium after 2 and aluminum after 3, which matches their valence electrons. This is the real reason Na makes #ce("Na^+"), Mg makes #ce("Mg^2+") and Al makes #ce("Al^3+"), and never more than that!

#figure(
  table(
    columns: 5,
    align: center,
    [*Element*], [*IE#sub[1]*], [*IE#sub[2]*], [*IE#sub[3]*], [*IE#sub[4]*],
    [Na], [496], table.cell(fill: warn-soft)[4562], table.cell(fill: warn-soft)[6912], table.cell(fill: warn-soft)[9543],
    [Mg], [738], [1451], table.cell(fill: warn-soft)[7733], table.cell(fill: warn-soft)[10540],
    [Al], [578], [1817], [2745], table.cell(fill: warn-soft)[11577],
  ),
  caption: [Successive ionization energies in kJ/mol. The shaded ones remove a core electron, and each element's big jump comes right after its last valence electron],
  placement: none,
) <tab6-succ>

*Ex.* An element in period 3 has these ionization energies (kJ/mol): IE#sub[1] = 578, IE#sub[2] = 1817, IE#sub[3] = 2745, IE#sub[4] = 11577. Which element is it?

*Solution*

+ Look for the big jump. 2745 to 11577 is about 4 times bigger, and the jumps before it are much smaller
+ The jump comes after the 3rd electron, so the element has 3 valence electrons and is in group 13
+ The group 13 element in period 3 is #ans[aluminum (Al)]

*Ex.* Put Na, P and Cl in order of increasing first ionization energy.

*Solution*

+ All three are in period 3, and IE goes up from left to right
+ #ans[Na < P < Cl] (496, 1012 and 1251 kJ/mol)

=== Electron Affinity

- *Electron affinity (EA)* - the energy change when an atom in the gas phase gains an electron: #ce("X(g) + e^- -> X^-(g)")

Most atoms give off energy when they gain an electron, so most electron affinities are negative. The more negative it is, the more the atom wants that electron. @fig6-ea shows periods 2 and 3.

- *Across a period, EA generally gets more negative.* $Z_"eff"$ goes up, so the atom pulls harder on an incoming electron. The halogens (F and Cl) have the most negative values, because one more electron gives them a full p subshell
- *Down a group, there's no clean trend.* The values don't change much, and Cl is actually more negative than F, because fluorine is so small that the new electron gets crowded by the ones already there

#fig("figures/ea.svg", [Electron affinities for periods 2 and 3 in kJ/mol. The halogens give off the most energy when they gain an electron. The striped bars don't give off energy at all, because the new electron would have to go into a higher subshell or pair up in a half-full one], width: 90%) <fig6-ea>

The exceptions in @fig6-ea come from configurations again, just like the dips in ionization energy. Be and Mg have full s subshells, so a new electron has to go into the higher p subshell. N has a half-full 2p, so a new electron would have to pair up. The noble gases have everything full, so a new electron would have to start a whole new shell. None of those atoms give off energy when they gain an electron.

=== Summary of the Trends

Everything in this section is pulled together in @fig6-trends and @tab6-trends. If you remember just one thing, remember that small atoms hold their electrons tighter. Radius goes one way, and ionization energy and electron affinity go the other.

#fig("figures/trends.svg", [The periodic trends in one picture. Darker squares have bigger values. Atomic radius grows toward the bottom left, while ionization energy grows toward the top right, and so does the size of the electron affinity (it gets more negative)], width: 92%) <fig6-trends>

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    align: (left, left, left),
    [*Property*], [*Across a period (left to right)*], [*Down a group*],
    [atomic radius], [decreases, since $Z_"eff"$ goes up], [increases, since there are more shells],
    [ionization energy], [increases (dips at groups 13 and 16)], [decreases],
    [electron affinity], [more negative, with the halogens most negative], [small changes, no clean trend],
    [ionic radius], [cations smaller than atoms, anions bigger], [increases],
  ),
  caption: [The periodic trends and the reason for each one],
  placement: none,
) <tab6-trends>

#place.flush()

#heading(level: 2, numbering: none)[Chapter 6 Summary] <summary6>

The calculations from this chapter:

- *Wavelength and frequency* - $c = lambda nu$, with $c = 2.998 times 10^8$ m/s
- *Energy of a photon* - $E = h nu = h c \/ lambda$, with $h = 6.626 times 10^(-34)$ J·s
- *Photoelectric effect* - $"KE" = h (nu - nu_0)$
- *Bohr energy levels* - $E_n = -k Z^2 \/ n^2$, with $k = 2.179 times 10^(-18)$ J
- *Energy of a jump* - $Delta E = k (1 \/ n_"initial"^2 - 1 \/ n_"final"^2)$, then $lambda = h c \/ Delta E$
- *de Broglie wavelength* - $lambda = h \/ m v$
- *Units* - change nm to m before using $c$, and multiply by Avogadro's number to go from one photon to a mole

The things to *MEMORIZE!!!*

- *Light* - shorter wavelength means higher frequency and more energy. Visible light is 400 nm (violet) to 700 nm (red)
- *Quantum numbers* - $n$ is the shell, $l$ goes from 0 to $n - 1$ (s, p, d, f), $m_l$ goes from $-l$ to $+l$, and $m_s$ is $+1/2$ or $-1/2$ (@tab6-qn)
- *Orbitals per subshell* - s has 1, p has 3, d has 5 and f has 7. Each one holds 2 electrons
- *Filling rules* - Aufbau (lowest energy first), Pauli (2 per orbital with opposite spins) and Hund (one per box before pairing)
- *Filling order* - read the periodic table across, and remember that 4s fills before 3d (@fig6-ptableblocks)
- *Exceptions* - Cr is #ec("[Ar] 4s1 3d5") and Cu is #ec("[Ar] 4s1 3d10")
- *Transition metal ions* - lose the ns electrons first
- *Trends* - radius grows down and to the left, and ionization energy and electron affinity grow up and to the right (@tab6-trends)
