The current localization/discrimination task program randomly selects a new target for each new trial. You would like to change this rule such that in 75% of all trials, Interaction Area 1 (IA1) will be the target location, and in the remaining 25% of trials, a different, random IA will be the target.

The target selection rule is implemented in the function [`nextStateAction`](https://github.com/jniediek/RIFF_publication/blob/246ec60c143602c731cb1057aa91e271153873e4/acquisition/L_D_task_GUI_minimal/nextStateAction.m) . This function is called in the main control loop of the program (`while app.Stop == 0` etc).


### Modify the function `nextStateAction`

Conceptually, we think about experiments in the RIFF as Markov Decision Processes (MDPs, [see Wikipedia](https://en.wikipedia.org/wiki/Markov_decision_process)). The RIFF is always in one of (potentially many) well-defined **states**, and the rat can take well-defined **actions**. For every current state and current action, the function `nextStateAction` has to define the **next state**. The state transitions can be probabilistic.

Practically, we implement the MDP as a tree of `if`s that covers all possible combinations of current state and current action, and generates the next state.

This is the body of the function:

```matlab
if s.type=='center' %center area: always plays a random sound that indicates a rewrd state
    %select target area  
    if app.chooseonlyfarareasCheckBox.Value == 1 && s.area
        activeAreas = ones(1,6);
        activeAreas(s.area) = 0;
        above = s.area + 1;
        below = s.area - 1;
        if s.area == 6
            above = 1;
        elseif s.area == 1
            below = 6;
        end
        activeAreas(above) = 0;
        activeAreas(below) = 0;
        areaSet = find(activeAreas);
        areaIdx = randi(length(areaSet));
        s.area = areaSet(areaIdx);
    else
        s.area = randi(nAreas);
    end
```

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


## Next
[How to modify sound stimuli](How-to-modify-sound-stimuli)
