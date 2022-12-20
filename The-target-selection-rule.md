The current localization/discrimination task program randomly selects a new target for each new trial. You would like to change this rule such that in 75% of all trials, Interaction Area 1 (IA1) will be the target location, and in the remaining 25% of trials, a different, random IA will be the target.

The target selection rule is implemented in the function [`nextStateAction`](https://github.com/jniediek/RIFF_publication/blob/246ec60c143602c731cb1057aa91e271153873e4/acquisition/L_D_task_GUI_minimal/nextStateAction.m) . This function is called from the main control loop of `maestro.mlapp`.

### Modify the function `nextStateAction`

Conceptually, we think about experiments in the RIFF as Markov Decision Processes (MDPs, [see Wikipedia](https://en.wikipedia.org/wiki/Markov_decision_process)). The RIFF is always in one of (potentially many) well-defined **states**, and the rat can take well-defined **actions**. For every current state and current action, the function `nextStateAction` has to define the **next state**. The state transitions can be probabilistic.

Practically, we implement the MDP as an `if`-tree that covers all combinations of current state and current action, and generates the next state.

This is the outer level of this `if`-tree:

```matlab
if s.type == 'center'
    % select target area  
    if app.chooseonlyfarareasCheckBox.Value == 1 && s.area
        (...)
    else
        s.area = randi(nAreas);
    end
    rewardInd = find(app.stimdir.type == 'reward' & app.stimdir.area == s.area);
    rewardInd = app.stimdir.stimlistLine(rewardInd);
    behavDIO.action=0;
    soundinfo.toplay=1; % play target sound
    soundinfo.line=rewardInd;
    disp(['target sound for area ',num2str(s.area)]);
    s.behavior = categorical({'no'});
    s.type=categorical({'NPWait'});

elseif s.type == 'repeat'
    (...)
    
elseif s.type == 'NPWait'
    % wait for a nosepoke
    (...)

elseif s.type == 'wait'
    % a short time so the rat will have time to finish eating/drinking
    (...)
end
```

As you can see, `s.type` can be `center`, `repeat`, `NPWait`, or `wait`. In the `center` state, a new target location is selected (we have also implemented a special version of the task, set by `app.chooseonlyfarareasCheckBox.Value`, **but you can ignore this**). The next target location is chosen simply as

```matlab
s.area = randi(nAreas);
```

We change this part to the following

```matlab
if rand() < 0.75 
	s.area = 1;
else
	s.area = randi([2 nAreas]);
end
```

This means that in 75% of cases (whenever `rand()` returns a number smaller than 0.75), we set the next area to 1, and to a random area in the range 2...6 in the remaining 25% of cases. That is exactly what we wanted to implement!

The next few lines of code select the correct target sound to be played and set the next state 
to `NPWait` ("nose-poke wait", because now the system waits for a nose-poke of the rat). 

---

## Other code modifications
- [How to change the reward delivery location](The-reward-delivery-location)
- [How to modify sound stimuli](How-to-modify-sound-stimuli)
