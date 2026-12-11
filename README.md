# Norwegian Multi-Aspect Signals NewGRF
![Sample image](img/norwegiansignals_ez.png)

### Features and planned features
This GRF includes railway signals used by Norwegian railway:
* 3-aspect main signal graphics (red, single green, double green) for path and one-way path signal types.
* 3-aspect dwarf signals for shunting   [..]    [.·]    [: ]
* 3-aspect distant signals, for use with 3-aspect main signals (yellow, green+yellow, green)
* 4-aspect signal graphics consisting of a main 3-aspect signal plus a distant signal on the same mast
* Low shunting signals
* Combined main and shunting signal
* 2-aspect signals (red, white) and distant signals (violet+white) for level crossings
* 2-aspect simplified/temporary signal (red, green).   
* All available as 8-bit as well as 4×extrazoom graphics
* Planned: shadows under signals

### Use cases

* 3- and 4-aspect signals adds some realism, and makes busy lines more effective
* Distant signals allows a realistic look, but don't affect what happens in the game. Trains don't stop at distant signals, they inform on the state of the next main signal.
* 2-aspect signals works just like standard game path-based signals. They are provided for looks.

### Details of use
#### Why
* Multi-aspect signals lets trains move more smoothly, increasing transport efficiency.  Consider a fast but heavy train catching up with a slower one.  With simple red and green signals, it may have to stop and wait. Then, it will spend a long time accelerating up to speed, and other trains will be delayed by this. With multi-aspect signals, the faster train get earlier warning about red lights. It gets more opportunities to reduce speed gradually instead of stopping completely. This may avoid the slow start from standing still. 
* You enjoy using real-world signals
* You like having some variety, with many different signals

#### Game setup, once
* Use openttd-jgrpp, which supports multi-aspect signals
* Open the game settings, enable advanced/expert settings
* Under Vehicle→Physics:
* Set Train acceleration mode to Realistic
* Set Train braking model to Realistic. You can't use multi-aspect signals without this one.
* Set Realistic train braking is aspect limited to On, for realism. Properly spaced multi-aspect signals is then needed to allow the highest speeds. For an easier but less realistic game, drop this one.
* Set Limit train acceleration to On
* Optionally set the weight multiplier for freight.  That may make proper signalling more important. 

#### The various signals
* Main 3-aspect signals, as used in Norway.  These signals have 3 lamps: green at top and bottom, with a red in the middle.  Red means stop, one green means proceed slowly, two greens proceed at line speed.
* Distant signals. These have two lamps, yellow and green.  Green only means the next main signal shows two greens.  Green and yellow warns that the next main signal shows a single green.  Yellow only means the next main signal is red. Trains don't stop at distant signals, but may use the information gained to adjust their speed.
* 4-aspect signal. This is a main signal and a distant signal on the same pole. The main signal is topmost, the lower distant signal tells the status of the next main signal. This is the most useful signal, so it replaces the default path based signals on the signal menu.  
* Level crossing signal. This is a red and white signal. Red means stop, white means go. Normally placed next to the level crossing
* Distant level crossing signal. Violet means the level crossing signal shows red.  White means the level crossing signal shows white.
* Simplified/temporary signal.  Red and green, like standard openttd signals. For use on sidelines with little traffic, or temporarily while maintaining the better signalling system.
* Shunting dwarf signals.  These sits low, and have 4 white lights.  Three light patterns are used in the game:   [..] means stop, [.·] means go slow, [: ] means go. Real life also uses [·.] to indicate manual shunting without help from the signals.  
* Combined main and shunting signal.  A main signal, with a shunting signal at the ground. To be used in front of a fork, where at least one railway uses shunt signals and another uses colored signals.  
#### Using them in-game
* When adding signals, 4 aspect signals are default. The signal dialog has a pull down menu where you may select the other types.
* For easy use, use the 4-aspect signals only.  For a more varied look, consider the other variants. The 4-aspect signals are still what you want for the fastest trains.
* Use 3-aspect main signals, if you prefer their look.  Optionally place some distant signals manually. Placing a distant signal for every main signal approach the efficiency of the 4-aspect signals, but this could be a lot of work. A distant signal informs of the next signal down the line. So, don't get any other signal (or crossing lines) between the distant signal and the main signal it is supposed to repeat. 
* Level crossing may be protected by level crossing signals. The signals will work with or without a level crossing, but crossings are what they are meant for. The distant signals inform train drivers about the crossing before they get there, letting them adjust speed accordingly. Also, they let you see violet signals. Again, no other signal between the distant signal and the crossing signal it repeats.
* Shunting doesn't really happen in openttd.  Still, shunting signals provide a varied look. They are not meant to be seen from a long distance, and will not be effective on a line.  Consider them for signalling around depots, turning loops and similar low-speed areas.
* Simplified signals may be used on low-traffic sidelines where efficiency is not so important. In the game all signals cost the same, in the real world simple is cheaper.  
#### Avoiding 32bpp extrazoom graphics
The newgrf contains both 8-bit graphics and 32-bit graphics supporting the 4x zoom level.  The 32-bit graphics are used by default, if supported by the game/platform.  But some people wants to see the low resolution 8-bit graphics. Perhaps because they use a 8-bit base set, and then zooming in on a pixellated world looks strange if the signals are the only high-resolution parts.   

To get the 8-bit graphics, force the game to use an 8-bit blitter. Like this:

openttd-jgrpp -b 8bpp-simple
or
openttd-jgrpp -b 8bpp-optimized

Alternatively, recompile the newgrf without the alternative sprites blocks.
![Sample image](img/norwegiansignals.png)
 

#### Intersignal distance with aspect limited braking
Fast trains have long braking distances.  With aspect limited braking and 4 aspect signalling, the best green signal means there are 3 intersignal distances before the train _may_ need to stop at a red light.  If the full speed braking distance is longer than that, the train cannot run at full speed.  The solution is then to move the signals farther apart.

Some experiences:

km/h   dist

270       8

300      10

320      12

A fast train catching up with a slower one, will reach a second-best green signal.  With only two intersignal distances for braking, it slows down and is prevented from catching up.  Slowing instead of stopping saves energy and cost.

Three aspect signalling gives only two intersignal distances before the train may have to stop, so longer gaps are necessary to allow high speed. 

Two aspect signalling makes it hard to maintain high speed; a train getting a green light _may_ still need to stop at the next signal.

### Differences from real signals
* Real signals are much smaller, compared to the size of trains.  Game signals are much bigger, so you can see them and see how your railway works.
* Real signals are controlled by more complicated logic, and with more manual input.
* There are more real signals, but they don't fit the game very well. There are various repeater signals used in station areas, special signals for moving bridges, and signals for avalance risk. 
* The distant signals blink in real life. A single green blinking distant signal will therefore not be mistaken for a single green main signal, as the main signal does not blink. To my knowledge, openttd cannot animate the signals in other ways than changing between aspects.  Openttd has blinking red and yellow colors; no blinking green, white or violet. Anyway, a single blinking color is not sufficient for a detailed animation. 
* Norwegian railroad uses the single green (proceed slowly) when the train approach a mislaid switch.  The switch will then be forced into position by the train wheels. This is normal operation, and safe _if_ the train is moving slowly.  Openttd does not simulate switches in such detail; Instead, the single green is used in an aspect seqence (red, single green, double green.)
* Distant signals do not behave perfectly, except for those sharing a mast with a main signal.  This is an openttd limitation. In particular, openttd changes the distant signal as the train pass it. That does not happen in real life. Only main signals change to "stop" as the train goes by.

### Requirements
* This GRF requires a non-standard version of OpenTTD which supports the signal graphics and multi-aspect features such as [JGR's patchpack](https://github.com/JGRennison/OpenTTD-patches) v0.43.0 or later.
* Realistic braking must be enabled for multi-aspect signalling to be enabled.
* Custom signal styles require a non-standard version of OpenTTD which supports this feature such as [JGR's patchpack](https://github.com/JGRennison/OpenTTD-patches) v0.48.0 or later.
* Signal height depending on available vertical clearance requires a non-standard version of OpenTTD which supports this feature such as [JGR's patchpack](https://github.com/JGRennison/OpenTTD-patches) v0.53.0 or later.

### Things not included

* This GRF does not include semaphores

### Development

* Compiling requires a forked verison of NML with additional features from [here](https://github.com/JGRennison/nml).
* For NewGRF development details of the signal graphics features used in this GRF see:
    * [NML specification additions](https://jgrennison.github.io/OpenTTD-patches/newgrf-additions-nml.html).
    * [NewGRF specification additions](https://jgrennison.github.io/OpenTTD-patches/newgrf-additions.html).

### License

* GNU GPL v2

### Credits

* The newgrf is based on J.G. Rennisons multi-aspect-signals-grf. 8-bit graphics are rearranged versions of his UK signals
* Extrazoom signals are based on the OpenGFX2 High Def baseset by Zephyris. 
* The signals are a subset of signals used by Norwegian railroad. See https://orv.banenor.no/trafikkregler-for-jernbanenettet/kapittel-8/
