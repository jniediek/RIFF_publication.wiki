Imagine you are new in the lab and your plan is to study behavioral biases in rats. You would like to implement a suitable task in the RIFF, and you have three ideas (we try to keep things simple).

1. You fix one target location, say Interaction Area 1 (IA1). Your planned task requires the rat to go to IA1 in 75% of all trials and to a different, random IA in 25% of all trials. Will rats develop a bias towards going to IA1 even in trials where the target is not IA1?

2. In existing experiments in the RIFF, target sounds are played from the loudspeakers directly above the target IA. Instead of this, you would like to play the target sound from the two speakers *neighboring* the target IA. Will rats run to where the sound is played from or to where the target is?

3. You would like to decouple targets from reward delivery. Let's say all rewards will be delivered at IA5 regardless of the target location. Will rats  develop a bias towards running to IA5 instead of the correct target?

## Next
- [General code structure](Code-structure)
- [How to change the target selection rule](The-target-selection-rule)
- [How to modify sound stimuli](How-to-modify-sound-stimuli)


# How to implement the task
This tutorial shows you how to implement a task in the RIFF that has all of the features 1. to 3. Instead of writing the program from scratch, we modify the existing localization/discrimination experiment. 

## Change the location where a reward is delivered
The food/water rewards are processed in the function `behavOUT`. The logic is to use named ports and use the function `outputSingleScan` to trigger a single release at the selected port.

In the current code, a reward is always delivered at the location where the correct nose-poke happened. `behavDIO.port` 1 refers to food at IA1, `behavDIO.port` 2 refers to water at IA1, and so on. But in order to study biases, we would like to deliver a food reward always from the same location, let's say at IA5. This is `behavDIO.port` 9.

So instead of the ``switch behavDIO.port ... case`` statements, we simply set a fixed

```
chanid = 'Port5/Line0:0'
```
instead of the `switch ... case` block.

And from now on, all rewards will be food at IA5. Have you become curious how the rat is going to behave in this situation? Will it always run to IA5 even when it first has to nose-poke at the target?


That's it! You just implemented a new experiment in the RIFF in under one hour!

(insert screenshot)

## Change the sound stimuli 

## `INITButtonPushed`
The following systems are initialized here

- The RX8
- The PA5
- The SNR
  Make sure to enter the MAC addresses according to your own hardware


## `LOADButtonPushed`
```
load(file_name);
app.stimlist = S;

app = prepareSounds(app);
```

```
app.stimlist.T

```

