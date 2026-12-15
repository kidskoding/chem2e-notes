#import "/template.typ": *

#show: chapter.with(1)

// image() resolves paths from the file that calls it, so this must live here, not in the template.
#let fig(path, caption, width: 85%, placement: auto) = figure(image(path, width: width), caption: caption, placement: placement)
#let q(n, s) = [#n #ce(s)]
#let xq(n, s) = [#n #x(s)]

= Essential Ideas

This chapter sets up everything else in the course. We will talk about what chemistry even is, how matter gets sorted into groups, what makes a property physical or chemical, and then a LOT about measuring things. The second half is the math toolkit (units, significant figures and dimensional analysis) that every other chapter uses, so it's worth getting really comfortable with it now!

== Chemistry in Context

- *Chemistry* - the study of the composition, properties and interactions of matter
- *Alchemy* - the early version of chemistry (roughly 300 BCE to 1500s), where people tried to turn cheap metals into gold and find an "elixir of life". They never managed either, but they did invent a lot of the lab equipment and techniques we still use

Chemistry is called the *central science* because it connects to pretty much every other science. Biologists need it to understand what's going on inside cells, geologists need it for rocks and minerals, doctors need it for drugs, and engineers need it to design new materials. As shown in @fig1-central, chemistry sits in the middle and every other field branches off of it.

#fig("figures/central.svg", [Chemistry as the central science. Each field around the outside depends on chemistry to explain what's happening in it], width: 80%) <fig1-central>

=== The Scientific Method

Chemistry is an experimental science, so it's built on a process for testing ideas:

- *Hypothesis* - a tentative explanation of an observation. It's basically an educated guess that you can actually test
- *Law* - a statement that sums up a huge amount of observations. It says *what* happens, usually in a sentence or a math equation (like the law of conservation of matter, which we will see in a bit)
- *Theory* - a well-tested explanation of *why* something happens. A theory explains the observations and the laws
- *Scientific method* - the process of observing, making a hypothesis, testing it with experiments and changing the hypothesis if the results don't match

A law and a theory are NOT the same thing. A law tells you that something always happens, and a theory tells you why it happens. Also, "theory" in science doesn't mean "just a guess" like it does in normal conversation. A scientific theory has been tested over and over again.

The scientific method isn't really a straight line. Notice in @fig1-method how the arrow loops back to the hypothesis whenever the experiment doesn't match the prediction. You keep going around that loop until the results agree, and only then does it become part of the body of knowledge.

#fig("figures/method.svg", [The scientific method. If the experiment doesn't match the prediction, the hypothesis gets changed and tested again. Ideas that hold up over many tests become laws and theories], width: 92%) <fig1-method>

=== The Domains of Chemistry

Chemists look at the same thing in three different ways, called the *domains* of chemistry:

- *Macroscopic domain* - the stuff you can see, touch and measure in the lab (a glass of water, a piece of ice)
- *Microscopic domain* - the stuff that's way too small to see, even with a normal microscope (atoms and molecules). We have to imagine it or draw it
- *Symbolic domain* - the language of chemistry, which includes formulas, equations, graphs and drawings (#ce("H2O"), #ce("2H2 + O2 -> 2H2O"))

Let's use water as a concrete example. In @fig1-domains, each column is one phase of water. The top row is what you'd see (macroscopic), the middle row is what the molecules are doing (microscopic), and the bottom row is how we write it (symbolic). Notice that the molecules are the exact same #ce("H2O") molecules in every column. The only thing that changes is how close together they are and how freely they move.

#fig("figures/domains.svg", [Water in the three domains of chemistry. Ice, liquid water and water vapor look different (macroscopic), but they're made of the same #ce("H2O") molecules (microscopic) and we write them as #ce("H2O") with a different phase label (symbolic)], width: 95%) <fig1-domains>

Good chemists bounce between all three domains all the time. When you see #ce("H2O(l)"), you should be able to picture both the glass of water and the molecules sliding past each other inside it.

== Phases and Classification of Matter

- *Matter* - anything that takes up space and has mass
- *Mass* - the amount of matter in an object
- *Weight* - the force that gravity puts on an object

Mass and weight are NOT the same thing! An astronaut on the Moon weighs about one sixth of what they weigh on Earth, because the Moon's gravity is weaker. Their mass doesn't change at all though, since they're still made of the same amount of stuff.

=== States of Matter

Matter on Earth usually comes in three states (also called phases):

- *Solid* - has a fixed shape and a fixed volume. The particles are packed tightly together and can only vibrate in place
- *Liquid* - has a fixed volume but takes the shape of its container. The particles are still close together, but they can slide past each other
- *Gas* - has no fixed shape or volume, so it expands to fill the whole container. The particles are far apart and move around really fast
- *Plasma* - a gaseous state made of charged particles (ions and electrons). It's rare on Earth (lightning, neon signs, the Sun) but it's actually the most common state in the universe

The easiest way to keep these straight is to look at the particles. Notice in @fig1-states that the solid particles are locked in a neat pattern, the liquid particles are still touching but jumbled up at the bottom of the container, and the gas particles are spread through the whole box and flying around in random directions.

#fig("figures/states.svg", [Particles in a solid, a liquid and a gas. The particles get farther apart and move more freely going from left to right], width: 92%) <fig1-states>

=== Conservation of Matter

- *Law of conservation of matter* - there is no detectable change in the total amount of matter during a chemical reaction or a physical change

Basically, matter doesn't just appear or disappear. When mercury(II) oxide is heated, it breaks down into liquid mercury and oxygen gas:

#rxn("2HgO(s) -> 2Hg(l) + O2(g)")

If we start with 10.00 g of HgO, the mercury and oxygen that come out have to add up to 10.00 g too. As shown in @fig1-hgo, we get 9.26 g of Hg and 0.74 g of #ce("O2"), and 9.26 g + 0.74 g = 10.00 g. The oxygen just floats away as a gas, so if you only weighed the mercury left in the tube it would look like mass got lost. It didn't!

#fig("figures/hgo.svg", [Heating 10.00 g of mercury(II) oxide. The mercury and the oxygen gas that come out still add up to 10.00 g, so matter is conserved], width: 75%) <fig1-hgo>

=== Classifying Matter

Every sample of matter is either a pure substance or a mixture:

- *Pure substance* - has a constant composition. Every sample of it has the same makeup and the same properties (pure water, table salt, gold)
- *Mixture* - two or more types of matter mixed together, where the amount of each one can change from sample to sample. Each part keeps its own properties
- *Heterogeneous mixture* - the composition changes from one spot to another. You can usually see the different parts (oil and vinegar, a chocolate chip cookie)
- *Homogeneous mixture* - the composition is the same all the way through. Also called a *solution* (a sports drink, air, salt water)

Pure substances can be broken up even further:

- *Element* - a pure substance that can't be broken down into simpler substances by chemical changes (gold, oxygen, helium)
- *Compound* - a pure substance that can be broken down into elements by chemical changes, because it's made of two or more elements chemically combined (water, table salt, sugar)

These are the questions I ask to classify something, and they're mapped out in @fig1-classify:

+ Does every sample have the same composition and properties? If yes, it's a pure substance. If no, it's a mixture
+ For a pure substance: can a chemical change break it down into something simpler? If yes, it's a compound. If no, it's an element
+ For a mixture: is it uniform all the way through? If yes, it's homogeneous (a solution). If no, it's heterogeneous

#fig("figures/classify.svg", [How to classify matter. Mixtures can be separated by physical changes, but compounds can only be broken down into elements by chemical changes], width: 95%) <fig1-classify>

The big difference between a compound and a mixture is *how* you separate it. You can separate a mixture with physical changes, like letting salt water evaporate to get the salt back. To break up a compound, you need a chemical change.

A compound also always has the exact same composition by mass. For example, pure sucrose (table sugar) is always 42.1% carbon, 6.5% hydrogen and 51.4% oxygen, no matter where it came from. A mixture of sugar and sand could be any percent sugar you want.

*Ex.* Water is a compound, so it can be broken down by a chemical change. How do we know?

*Solution*

+ Run electricity through water (this is called *electrolysis*). Bubbles of gas form at both metal strips
+ The gases are hydrogen and oxygen, and there's always twice as much hydrogen as oxygen by volume:
  #rxn("2H2O(l) -> 2H2(g) + O2(g)")
+ Since water got broken into two simpler substances, water is #ans[a compound]

@fig1-electrolysis shows this experiment in all three domains. The tube on the left fills with twice as much gas as the tube on the right, which matches the 2 #ce("H2") to 1 #ce("O2") in the equation.

#fig("figures/electrolysis.svg", [Electrolysis of water. Twice as much hydrogen gas collects as oxygen gas, which matches the 2 : 1 ratio in the balanced equation], width: 92%) <fig1-electrolysis>

There are 118 known elements, but most of the matter around us is made of just a few of them. In @fig1-earth, oxygen and silicon alone make up about three quarters of Earth's crust and atmosphere by mass (that's mostly because rocks and sand are made of compounds of silicon and oxygen).

#fig("figures/earth.svg", [The elements in Earth's crust and atmosphere, by percent of mass. Oxygen and silicon together are about 75%], width: 82%) <fig1-earth>

=== Atoms and Molecules

- *Atom* - the smallest particle of an element that still has the properties of that element and can take part in a chemical change
- *Molecule* - two or more atoms joined by chemical bonds. The atoms can be the same element (#ce("O2")) or different elements (#ce("H2O"))
- *Chemical bond* - the attraction that holds atoms together in a molecule

Some elements are single atoms by themselves (helium), and some come as molecules (oxygen is #ce("O2")). Notice in @fig1-particles that both of the boxes on the left are elements, even though one has molecules in it, because every atom in them is the same kind. A compound has molecules made of different kinds of atoms, and a mixture has more than one kind of particle floating around together.

#fig("figures/particles.svg", [Elements, a compound and a mixture drawn as particles. An element has only one kind of atom, a compound has one kind of molecule made of different atoms, and a mixture has more than one kind of particle], width: 95%) <fig1-particles>

== Physical and Chemical Properties

- *Physical property* - a property you can observe or measure without changing what the substance is (color, density, melting point, boiling point, hardness)
- *Physical change* - a change in the state or the properties of matter that doesn't change its chemical composition (melting, boiling, dissolving, cutting)
- *Chemical property* - a property that shows how a substance changes into a different substance (flammability, toxicity, acidity, how it reacts with oxygen)
- *Chemical change* - a change that makes a different substance with a different chemical composition (burning, rusting, cooking an egg)

To check whether a change is physical or chemical, ask whether a new substance was made. In @fig1-physchem, boiling water on the left still leaves you with #ce("H2O") molecules, they're just farther apart. On the right, the water molecules actually break apart and the atoms come back together as #ce("H2") and #ce("O2"), which are completely different substances.

#fig("figures/physchem.svg", [Boiling water is a physical change because it's still #ce("H2O"). Splitting water is a chemical change because the bonds break and new substances form], width: 95%) <fig1-physchem>

Iron rusting is a really common chemical change. Iron reacts with oxygen and water to make rust (a hydrated iron(III) oxide), which is reddish brown and flaky, nothing like the original gray metal.

=== Extensive and Intensive Properties

- *Extensive property* - depends on the amount of matter (mass, volume, heat)
- *Intensive property* - does NOT depend on the amount of matter (temperature, density, color, melting point)

A good way to test this is to imagine pouring two samples together. If the property adds up, it's extensive. If it stays the same, it's intensive.

In @fig1-extint, a cup of milk and a gallon of milk are both at 20 °C. The gallon has way more mass (about 3.9 kg compared to 0.24 kg), so mass is extensive. But the gallon isn't any hotter than the cup, so temperature is intensive.

#fig("figures/extint.svg", [A cup and a gallon of milk at the same temperature. Mass depends on how much milk you have (extensive), but temperature doesn't (intensive)], width: 88%) <fig1-extint>

Heat and temperature are related, but they're NOT the same. Heat is extensive and temperature is intensive. A bathtub of warm water and a cup of warm water can be the same temperature, but the bathtub holds a lot more heat, which is why it takes way longer to cool off.

=== Hazard Diamonds

Chemical properties also tell you how dangerous a substance is. The *NFPA 704 hazard diamond* is the sign you see on chemical containers and buildings to warn people (especially firefighters) about what's inside.

As shown in @fig1-nfpa, each colored square gets a number from 0 to 4, where 0 means no hazard and 4 means extreme hazard:

- *Red (top)* - fire hazard (how easily it catches fire)
- *Blue (left)* - health hazard
- *Yellow (right)* - reactivity (how likely it is to explode or react violently)
- *White (bottom)* - special hazards, like OX for an oxidizer or a crossed out W for something that reacts with water

#fig("figures/nfpa.svg", [The NFPA 704 hazard diamond. Each colored square gets a number from 0 (no hazard) to 4 (extreme)], width: 88%) <fig1-nfpa>

=== Metals, Nonmetals and Metalloids

Elements can be sorted by their properties too:

- *Metals* - shiny, conduct heat and electricity well, and are malleable (they can be hammered into sheets) and ductile (they can be pulled into wires). Almost all of them are solids at room temperature
- *Nonmetals* - dull, poor conductors and brittle when they're solids. A lot of them are gases
- *Metalloids* - have properties in between metals and nonmetals (silicon is shiny like a metal but only a semiconductor, which is why it's in computer chips)

Notice in @fig1-ptable that the metals take up most of the periodic table. The staircase line splits the metals on the left from the nonmetals on the right, and the metalloids sit right along it. Only two elements are liquids at room temperature, mercury (a metal) and bromine (a nonmetal).

#fig("figures/ptable.svg", [The periodic table sorted into metals, metalloids and nonmetals. The symbol color shows the state at room temperature], width: 95%) <fig1-ptable>

== Measurements

Every measurement has three parts:

- *Number* - how big the measurement is (its magnitude)
- *Unit* - what the number is being compared to (grams, meters, seconds)
- *Uncertainty* - how far off the number could be. It's shown by the last digit we write, which is always a little bit estimated

You always NEED the unit. Saying a dose of medicine is "100" is useless, since 100 milligrams and 100 grams are wildly different amounts. As shown in @fig1-measure, if a mass is written as 6.72 g, the 6 and the 7 are certain and the 2 is estimated, so it really means 6.72 ± 0.01 g.

#fig("figures/measure.svg", [The parts of a measurement. The number gives the size, the unit says what it's measured in, and the last digit is where the uncertainty is], width: 88%) <fig1-measure>

=== SI Units

Scientists use the *International System of Units* (SI) so that everybody measures things the same way. There are seven base units, listed in @tab1-si. Every other unit is built from these.

#figure(
  table(
    columns: 3,
    align: (left, left, center),
    [*Property measured*], [*Name of unit*], [*Symbol*],
    [length], [meter], [m],
    [mass], [kilogram], [kg],
    [time], [second], [s],
    [temperature], [kelvin], [K],
    [electric current], [ampere], [A],
    [amount of substance], [mole], [mol],
    [luminous intensity], [candela], [cd],
  ),
  caption: [The seven SI base units],
) <tab1-si>

Units can get way too big or too small for what we're measuring, so we stick a *prefix* in front to make them a better size. Each prefix is a power of 10, as shown in @tab1-prefix. For example, 1 kilometer is 1000 meters, and 1 milligram is 1/1000 of a gram.

#figure(
  table(
    columns: 4,
    align: (left, center, center, left),
    [*Prefix*], [*Symbol*], [*Factor*], [*Example*],
    [femto], [f], [10#super[−15]], [1 femtosecond (fs) = 1 × 10#super[−15] s],
    [pico], [p], [10#super[−12]], [1 picometer (pm) = 1 × 10#super[−12] m],
    [nano], [n], [10#super[−9]], [4 nanograms (ng) = 4 × 10#super[−9] g],
    [micro], [µ], [10#super[−6]], [1 microliter (µL) = 1 × 10#super[−6] L],
    [milli], [m], [10#super[−3]], [2 millimoles (mmol) = 2 × 10#super[−3] mol],
    [centi], [c], [10#super[−2]], [7 centimeters (cm) = 7 × 10#super[−2] m],
    [deci], [d], [10#super[−1]], [1 deciliter (dL) = 1 × 10#super[−1] L],
    [kilo], [k], [10#super[3]], [1 kilometer (km) = 1 × 10#super[3] m],
    [mega], [M], [10#super[6]], [3 megahertz (MHz) = 3 × 10#super[6] Hz],
    [giga], [G], [10#super[9]], [8 gigayears (Gyr) = 8 × 10#super[9] yr],
    [tera], [T], [10#super[12]], [5 terawatts (TW) = 5 × 10#super[12] W],
  ),
  caption: [Common SI prefixes. *MEMORIZE* at least milli, centi, kilo, micro and nano!!!],
) <tab1-prefix>

The base units we use most in chemistry:

- *Length (meter, m)* - a meter is a little longer than a yard (1 m = 39.37 in). The centimeter is used a lot too, and 1 in. = 2.54 cm exactly
- *Mass (kilogram, kg)* - in 2019 the kilogram was redefined using a fundamental constant of nature (Planck's constant), so it doesn't depend on a metal cylinder in France anymore. The gram is 1/1000 of a kilogram
- *Temperature (kelvin, K)* - the kelvin is the same size as a degree Celsius, but 0 K is absolute zero, the coldest anything can get. We will convert between temperature scales at the end of this chapter
- *Time (second, s)* - the second is used for everything from very fast reactions (nanoseconds) to really slow ones (hours or days)

In @fig1-lengths, you can compare the SI units with the ones we use in the US. A meter is a little longer than a yard, and an inch is about two and a half centimeters.

#fig("figures/lengths.svg", [A meter next to a yard, and an inch next to a centimeter], width: 82%) <fig1-lengths>

=== Derived Units: Volume and Density

A *derived unit* is made by multiplying or dividing base units together. Volume and density are the two big ones for now.

- *Volume* - the amount of space something takes up. The SI unit is the cubic meter (#ce("m^3")), but that's huge, so in lab we use liters and milliliters
- *Liter (L)* - the volume of a cube that's 10 cm (1 dm) on each side, so 1 L = 1 #ce("dm^3") = 1000 #ce("cm^3")
- *Milliliter (mL)* - 1/1000 of a liter. Since there are 1000 #ce("cm^3") in a liter, 1 mL = 1 #ce("cm^3") EXACTLY

The mL = #ce("cm^3") one trips a lot of people up, so look at @fig1-liter. The big cube is 1 L, and the tiny orange cube in the corner is 1 #ce("cm^3"). It would take 10 × 10 × 10 = 1000 of the tiny cubes to fill the big one, which is why 1 L = 1000 mL.

#fig("figures/liter.svg", [A liter is a cube 10 cm on each side. It holds 1000 cubes that are 1 cm on each side, and each of those small cubes is 1 mL], width: 85%) <fig1-liter>

- *Density* - the mass of a substance divided by its volume

$ "density" = "mass" / "volume" quad quad d = m / V $

Density is an intensive property, so it's a great way to identify a substance. A tiny gold ring and a huge gold bar have the same density. Solids and liquids are usually given in #ce("g/cm^3") or g/mL, and gases are usually given in g/L because they're so much less dense.

Anything less dense than water floats in it, and anything more dense sinks. In @fig1-density, ice (0.92 #ce("g/cm^3")) is just a little less dense than water, which is why ice cubes float with most of their volume under the surface. Notice that the y-axis goes up by powers of 10, because gases are around a thousand times less dense than solids and liquids.

#fig("figures/density.svg", [Densities of some common substances. The dashed line is water (1.00 #ce("g/cm^3")), so anything below it floats on water and anything above it sinks], width: 85%) <fig1-density>

*Ex.* A cube of lead is 2.00 cm on each side and has a mass of 90.7 g. What is the density of lead?

*Solution*

+ Volume of a cube is side × side × side: $V = (2.00 "cm")^3 = 8.00 #ce("cm^3")$
+ $ d = m / V = (90.7 "g") / (8.00 #ce("cm^3")) = #ans[11.3 #ce("g/cm^3")] $

For something with a weird shape, you can't just measure the sides. Instead, you can drop it into water and see how much the water level rises. This is called *water displacement*, and the rise in volume is the volume of the object.

*Ex.* A piece of iron has a mass of 31.48 g. When it's dropped into a graduated cylinder, the water goes from 25.5 mL to 29.5 mL. What is the density of iron?

*Solution*

+ The volume of the iron is how much the water rose: $V = 29.5 "mL" - 25.5 "mL" = 4.0 "mL"$
+ $ d = m / V = (31.48 "g") / (4.0 "mL") = #ans[7.9 g/mL] $

This setup is drawn in @fig1-displace. The iron pushes 4.0 mL of water out of the way, so the iron itself takes up 4.0 mL.

#fig("figures/displace.svg", [Finding the volume of a piece of iron by water displacement. The water level rises by 4.0 mL, which is the volume of the iron], width: 80%) <fig1-displace>

Let's do one more. A piece of wood with a mass of 1.95 g is held just under the water, and the water level rises by 3.0 mL. Its density is 1.95 g / 3.0 mL = #ans[0.65 g/mL]. That's less than 1.00 g/mL, so when you let go of it, the wood floats.

== Measurement Uncertainty, Accuracy, and Precision

- *Exact number* - a number we get by counting or by definition. It has no uncertainty at all (12 eggs in a dozen, 1000 g in 1 kg, 1 in. = 2.54 cm)
- *Measured number* - a number we get from a measuring tool. It always has some uncertainty because the last digit is estimated
- *Significant figures* - all the certain digits in a measurement plus the one estimated digit at the end

To read a measuring tool, write down every digit you're sure about, then estimate one more digit between the smallest marks. In @fig1-meniscus, the liquid in the graduated cylinder is past the 21 mL line, so the 21 is certain. The bottom of the curve sits about 6/10 of the way to the next line, so the 6 is our estimate. The reading is 21.6 mL, which has 3 significant figures.

- *Meniscus* - the curved surface of a liquid in a narrow tube. For water you always read the bottom of the curve, at eye level

#fig("figures/meniscus.svg", [Reading a graduated cylinder. Read at the bottom of the meniscus and estimate one digit past the smallest marked line], width: 80%) <fig1-meniscus>

=== Counting Significant Figures

The rules for which digits count:

+ All nonzero digits count (1.25 has 3)
+ *Captive zeros* (zeros between nonzero digits) always count (1.05 has 3)
+ *Leading zeros* (zeros in front of the first nonzero digit) NEVER count. They only hold the decimal place (0.0025 has 2)
+ *Trailing zeros* (zeros at the end) count if there's a decimal point (1.250 has 4)
+ Trailing zeros in a number with no decimal point are ambiguous (1300 could have 2, 3 or 4). Use scientific notation to make it clear: 1.3 × 10#super[3] has 2 and 1.300 × 10#super[3] has 4

All of these zeros are color coded in @fig1-zeros. For 0.008020, the three zeros in front are leading so they don't count, the zero between the 8 and the 2 is captive so it counts, and the zero at the very end is trailing after a decimal so it counts too. That gives #ans[4 sig figs].

#fig("figures/zeros.svg", [The different kinds of zeros in 0.008020 and 3090. Leading zeros never count, captive zeros always count and trailing zeros count only when there's a decimal point], width: 88%) <fig1-zeros>

Exact numbers have an infinite number of significant figures, so they never limit your answer.

=== Rounding

When you round, look at the first digit you're dropping:

- *Less than 5* - the digit before it stays the same (8.1649 to 3 sig figs is 8.16)
- *More than 5, or 5 followed by other nonzero digits* - round the digit before it up (31.57 to 2 sig figs is 32)
- *Exactly 5 (nothing after it)* - round to the nearest even number. If the digit before it is even, leave it. If it's odd, round it up

*Ex.* Round 0.051065 and 0.90275 to 4 significant figures.

*Solution*

+ For 0.051065, the digit being dropped is exactly 5 and the digit before it is 6, which is even. Leave it alone: #ans[0.05106]
+ For 0.90275, the digit being dropped is exactly 5 and the digit before it is 7, which is odd. Round up: #ans[0.9028]

The round-to-even rule is there so that over lots of calculations, half of the 5s round up and half round down, and your answers don't slowly drift too high.

=== Significant Figures in Calculations

Your answer can't be more certain than the measurements you started with, so there are two rules:

- *Adding and subtracting* - round to the same number of *decimal places* as the measurement with the fewest decimal places
- *Multiplying and dividing* - round to the same number of *significant figures* as the measurement with the fewest significant figures

For example, 1.0023 g + 4.383 g = 5.3853 g on a calculator. As shown in @fig1-addsub, 4.383 only goes to the thousandths place. The ten-thousandths digit of the sum got added to nothing from 4.383, so we don't actually know it. Rounding to 3 decimal places gives #ans[5.385 g].

#fig("figures/addsub.svg", [Adding 1.0023 g and 4.383 g. The 4.383 only goes to three decimal places, so the answer gets rounded to three decimal places too], width: 85%) <fig1-addsub>

*Ex.* Do each calculation and round to the correct number of significant figures.

(a) 486 mL − 421.23 mL #h(1.5em) (b) 0.6238 cm × 6.6 cm #h(1.5em) (c) 421.23 g ÷ 486 mL

*Solution*

+ (a) The calculator gives 64.77 mL. 486 has no decimal places, so round to the ones place: #ans[65 mL]
+ (b) The calculator gives 4.11708 #ce("cm^2"). 6.6 has only 2 sig figs: #ans[4.1 #ce("cm^2")]
+ (c) The calculator gives 0.866728 g/mL. 486 has 3 sig figs: #ans[0.867 g/mL]

*Ex.* A bathtub is 13.44 dm long, 5.920 dm wide and 2.54 dm deep. What is its volume in liters?

*Solution*

+ $V = 13.44 "dm" times 5.920 "dm" times 2.54 "dm" = 202.09 #ce("dm^3")$
+ 2.54 has the fewest sig figs (3), and 1 #ce("dm^3") = 1 L, so the volume is #ans[202 L]

When a problem has both kinds of steps, do them in order and use the right rule for each step. In the next example, the subtraction decides how many sig figs are left for the division.

*Ex.* A piece of rebar has a mass of 69.658 g. It's dropped into a graduated cylinder and the water goes from 13.5 mL to 22.4 mL. What is its density?

*Solution*

+ Subtraction first, which keeps one decimal place: $V = 22.4 "mL" - 13.5 "mL" = 8.9 "mL" = 8.9 #ce("cm^3")$
+ 8.9 only has 2 sig figs, so the density gets 2 sig figs:
  $ d = (69.658 "g") / (8.9 #ce("cm^3")) = 7.83 ... = #ans[7.8 #ce("g/cm^3")] $

The mass had 5 sig figs, but it doesn't matter. The answer is only as good as the weakest measurement!

=== Accuracy and Precision

- *Precision* - how close repeated measurements are to *each other*
- *Accuracy* - how close a measurement is to the *true* (or accepted) value

These are NOT the same thing! A set of measurements can be precise without being accurate. Think of throwing darts in @fig1-targets. If all your darts land in a tight group in the top corner, you were precise (very consistent) but not accurate (you missed the center). If they're scattered all around the bullseye, the average might be accurate, but you weren't precise.

#fig("figures/targets.svg", [Accuracy and precision on a dartboard. Precise means the hits are close together, and accurate means they're close to the center], width: 95%) <fig1-targets>

Here's a real example. A factory has three machines that are supposed to fill bottles of cough syrup with 296 mL each. To test them, you measure five bottles from each machine. The readings in @fig1-dispensers are made up to show the idea, but they're in the same ranges as the example in the textbook.

#fig("figures/dispensers.svg", [Five test fills from each of three cough syrup dispensers (target 296 mL). The readings are illustrative], width: 85%) <fig1-dispensers>

- *Dispenser \#1* - the fills are all within about 1 mL of each other, but they're all around 284 mL. It's precise but NOT accurate, so it needs to be recalibrated
- *Dispenser \#2* - the fills average out close to 296 mL, but they're spread over more than 4 mL. It's accurate on average but NOT precise
- *Dispenser \#3* - the fills are all within 0.2 mL of each other and right at 296 mL. It's accurate AND precise, which is what we want

== Mathematical Treatment of Measurement Results

=== Dimensional Analysis

- *Conversion factor* - a ratio of two equal amounts in different units, like (1 in. / 2.54 cm). Since the top and bottom are equal, the ratio equals 1, so multiplying by it doesn't change the actual amount, only the unit
- *Dimensional analysis* (also called the factor-label method) - using conversion factors and canceling units to get from the unit you have to the unit you want

Every conversion factor can be flipped, so you can always pick the version that puts the unit you want on top and the unit you're getting rid of on the bottom. Then the units cancel just like numbers do in a fraction. These are the steps I use:

+ Write down what you're given, with its unit
+ Multiply by a conversion factor with the unit you're getting rid of on the bottom
+ Cross out the units that cancel
+ Keep going until the only unit left is the one you want
+ Round to the right number of sig figs (exact conversion factors don't count)

Some common conversion factors are listed in @tab1-conv.

#figure(
  table(
    columns: 3,
    align: (left, left, left),
    [*Length*], [*Volume*], [*Mass*],
    [1 m = 1.0936 yd], [1 L = 1.0567 qt], [1 kg = 2.2046 lb],
    [1 m = 39.37 in.], [1 qt = 0.94635 L], [1 lb = 453.59 g],
    [1 in. = 2.54 cm (exact)], [1 gal = 4 qt (exact)], [1 oz = 28.349 g],
    [1 km = 0.62137 mi], [1 #ce("cm^3") = 1 mL (exact)], [1 kg = 1000 g (exact)],
  ),
  caption: [Common conversion factors between SI and US units],
) <tab1-conv>

*Ex.* A competition Frisbee has a mass of 125 g. What is its mass in ounces?

*Solution*

$ #xq("125", "g") times (#q("1", "oz"))/(#xq("28.349", "g")) = #ans[4.41 oz] $

The grams cancel and leave ounces. 125 g has 3 sig figs, so the answer gets 3.

*Ex.* A 4.00 qt sample of antifreeze has a mass of 9.26 lb. What is its density in g/mL?

*Solution*

+ Convert the mass to grams:
  $ #xq("9.26", "lb") times (#q("453.59", "g"))/(#xq("1", "lb")) = #q($4.20 times 10^3$, "g") $
+ Convert the volume to milliliters:
  $ #xq("4.00", "qt") times (#xq("1", "L"))/(#xq("1.0567", "qt")) times (#q("1000", "mL"))/(#xq("1", "L")) = #q($3.79 times 10^3$, "mL") $
+ Divide:
  $ d = (4.20 times 10^3 "g") / (3.79 times 10^3 "mL") = #ans[1.11 g/mL] $

=== Multi-Step Problems

A lot of problems need several conversions in a row, or two separate conversions that you combine at the end. Map out the path first, then do the math.

*Ex.* A Lamborghini can drive 1250 km on one 213 L tank of gas. What is its gas mileage in miles per gallon? If gas costs \$3.80 per gallon, how much does it cost to fill up the tank?

*Solution*

The plan is drawn in @fig1-chain. We need miles on top and gallons on the bottom, so convert the distance and the volume separately and then divide.

#fig("figures/chain.svg", [The plan for the gas mileage problem. Kilometers become miles, liters become gallons, and then miles get divided by gallons], width: 92%) <fig1-chain>

+ Distance in miles:
  $ #xq("1250", "km") times (#q("0.62137", "mi"))/(#xq("1", "km")) = #q("777", "mi") $
+ Volume in gallons:
  $ #xq("213", "L") times (#xq("1.0567", "qt"))/(#xq("1", "L")) times (#q("1", "gal"))/(#xq("4", "qt")) = #q("56.3", "gal") $
+ Gas mileage:
  $ (777 "mi") / (56.3 "gal") = #ans[13.8 mi/gal] $
+ Cost of a full tank:
  $ #xq("56.3", "gal") times (\$3.80)/(#x("1 gal")) = #ans[\$214] $

(That's pretty terrible gas mileage, but I guess if you own a Lamborghini you don't care!)

=== Temperature Conversions

Temperature conversions are different from the other ones, because the scales don't all start at zero in the same place. You can't just multiply by a single factor, you also have to add or subtract.

- *Celsius (°C)* - water freezes at 0 °C and boils at 100 °C
- *Fahrenheit (°F)* - water freezes at 32 °F and boils at 212 °F
- *Kelvin (K)* - the SI unit. 0 K is absolute zero, and a kelvin is the same size as a degree Celsius. There's no degree sign on K!

In @fig1-thermo, the three thermometers are lined up so the same temperature is at the same height. Between freezing and boiling, Celsius goes up 100 degrees, but Fahrenheit goes up 180 degrees. That's where the 9/5 (180/100) in the formula comes from. Kelvin goes up 100 too, since it's the same size as Celsius and just shifted by 273.15.

#fig("figures/thermo.svg", [The Fahrenheit, Celsius and Kelvin scales side by side. A 100 °C change is the same as a 180 °F change and a 100 K change], width: 88%) <fig1-thermo>

The formulas:

$ T_"K" = T_("°C") + 273.15 $
$ T_("°F") = (9 / 5) T_("°C") + 32 quad quad T_("°C") = (5 / 9) (T_("°F") - 32) $

Notice in @fig1-fc that the Fahrenheit formula is just the equation of a line ($y = m x + b$). The slope is 9/5 and the y-intercept is 32. The two scales cross at −40, so −40 °C is EXACTLY the same temperature as −40 °F.

#fig("figures/fc.svg", [Fahrenheit plotted against Celsius. It's a straight line with a slope of 9/5 and an intercept of 32, and it crosses the °F = °C line at −40], width: 78%) <fig1-fc>

*Ex.* Normal body temperature is 37.0 °C. What is it in kelvin and in degrees Fahrenheit?

*Solution*

+ $T_"K" = 37.0 + 273.15 = 310.15$. Adding keeps the fewest decimal places (1), so #ans[310.2 K]
+ $T_("°F") = (9 / 5)(37.0) + 32 = 66.6 + 32 = #ans[98.6 °F]$

*Ex.* An oven is set to 450 °F. What is that in °C and in K?

*Solution*

+ $T_("°C") = (5 / 9)(450 - 32) = (5 / 9)(418) = 232.2$. 450 only has 2 sig figs, so #ans[230 °C (2.3 × 10#super[2] °C)]
+ $T_"K" = 232.2 + 273.15 = 505.4$, which rounds to #ans[5.1 × 10#super[2] K]

(I kept the extra digits of 232.2 in the middle step and only rounded at the end. If you round in the middle, the rounding errors pile up!)

#heading(level: 2, numbering: none)[Chapter 1 Summary] <summary1>

The calculations from this chapter:

- *Density* - $d = m / V$
- *Volume by displacement* - $V = V_"final" - V_"initial"$
- *Conversion factors* - multiply by (unit you want / unit you have), and cross out the units that cancel
- *Kelvin* - $T_"K" = T_("°C") + 273.15$
- *Fahrenheit* - $T_("°F") = (9 / 5) T_("°C") + 32$, or $T_("°C") = (5 / 9)(T_("°F") - 32)$
- *Sig figs* - add and subtract by decimal places, multiply and divide by sig figs, and only round at the end

The things to *MEMORIZE!!!*

- *Classifying matter* - pure substance (element or compound) vs. mixture (homogeneous or heterogeneous). Mixtures separate physically, compounds only chemically
- *Physical vs. chemical* - if a new substance forms, it's chemical
- *Extensive vs. intensive* - extensive depends on how much you have (mass, volume, heat), intensive doesn't (density, temperature, color)
- *SI base units* - m, kg, s, K, A, mol, cd (@tab1-si)
- *Prefixes* - nano 10#super[−9], micro 10#super[−6], milli 10#super[−3], centi 10#super[−2], kilo 10#super[3] (@tab1-prefix)
- *Volume* - 1 mL = 1 #ce("cm^3") and 1 L = 1000 mL
- *Sig fig zeros* - leading never, captive always, trailing only with a decimal point
- *Accuracy vs. precision* - accurate is close to the true value, precise is close to each other
