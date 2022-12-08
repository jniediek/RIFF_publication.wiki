# Your mission
Imagine you are new in the lab and your plan is to study behavioral biases in rats. You would like to implement a suitable task in the RIFF, and you have three ideas (we try to keep things simple).

1. You fix one target location, say Interaction Area 1 (IA1). Your planned task requires the rat to go to IA1 in 75% of all trials and to a different, random IA in 25% of all trials. Will rats develop a bias towards going to IA1 even in trials where the target is not IA1?

2. In existing experiments in the RIFF, target sounds are played from the loudspeakers directly above the target IA. Instead of this, you would like to play the target sound from the two speakers *neighboring* the target IA. Will rats run to where the sound is played from or to where the target is?

3. You would like to decouple targets from reward delivery. Let's say all rewards will be delivered at IA5 regardless of the target location. Will rats  develop a bias towards running to IA5 instead of the correct target?


# How to implement the task
This tutorial shows you how to implement a task in the RIFF that has all of the features 1. to 3. Instead of writing the program from scratch, we modify the existing localization/discrimination experiment. 

## Code structure
Every experiment in the RIFF is controlled by a Matlab program specific to the experiment. A GUI is used to start an experiment session, and to modify session parameters. 

For this tutorial, open the file [acquisition/L_D_task_GUI/maestro.mlapp](acquisition/L_D_task_GUI/maestro.mlapp). 

In Design View, you see the design of the user interface. In Code View, you have access to the Matlab code that operates the user interface. 


<img src=cropped_screenshot_LD_design_view.png alt="Design View of the localization/discrimination mlapp" width=70%>

### 1. Change the rule for selecting a new target location
The current localization/discrimination task program randomly selects a new target for each new trial. You would like to change this rule such that in 75% of all trials, IA1 will be the target location, and in the remaining 25% of trials, a different, random IA will be the target.

The target selection rule is implemented in the function ``nextStateAction``. This function is called in the main control loop of the program (``while app.Stop == 0`` etc).

#### Modify the function ``nextStateAction``

Conceptually, we think about experiments in the RIFF as Markov Decision Processes (MDPs). The RIFF is always in one of (potentially many) well-defined states, and the rat can take well-defined actions. For every current state and current action, we have to define the next state. The state transitions can be probabilistic.

Practically, we implement the MDP as a tree of `if`s that covers all possible combinations of current state and current action, and generates the next state.

So let's look at the top-level branches of the if-tree: `s.type` can be `center`, `repeat`, `NPWait`, or `wait`. In the `center` state, a new target location is selected. You can see here (FIXME) that we have already implemented a special version of the task, where the next target location is always far away from the last target location. But in the regular case, the next target location is chosen simply as

```
s.area = randi(nAreas);
```

We change this to the following

```
if rand() < 0.75 
	s.area = 1;
else
	s.area = randi([2 nAreas]);
end
```

This means that in 75% of cases (whenever `rand()` returns a number smaller than 0.75), we set the next area to 1, and to a random area in the range 2...6 in the remaining 25% of cases.

The next few lines of code select the correct target sound to be played and set the next state 
to `NPWait` ("nose-poke wait", because now the system waits for a nose-poke of the rat). You can scroll the if-tree to the line
```
elseif s.type=='NPWait' ...
```
to see how the system handles correct and incorrect pokes. For example, not that we have 
```
if r.area == s.area
behavDIO.action = 1;
behavDIO.port = r.action;
```
This means that if the rat poked in the current target location, the behavioral system has to deliver a reward the same port (behavDIO.port = r.action).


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

