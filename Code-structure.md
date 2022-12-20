# Intro
Each experiment in the RIFF is controlled by a Matlab program specific to the experiment. A GUI is used to start an experiment session, and to modify session parameters. 

First download/clone this Repository ([Zipfile download link](https://github.com/jniediek/RIFF_publication/archive/refs/heads/main.zip)).

Then open the file `acquisition/L_D_task_GUI/maestro.mlapp` in Matlab (`*.mlapp` files are binary files, you need Matlab to view/edit them).

In Design View, you see the design of the user interface. In Code View, you have access to the Matlab code that operates the user interface. 

<img src=cropped_screenshot_LD_design_view.png alt="Design View of the localization/discrimination mlapp" width=70%>

In Code View, you see the code.

<img src=cropped_screenshot_LD_code_view.png alt="Design View of the localization/discrimination mlapp" width=70%>

# Main functions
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
