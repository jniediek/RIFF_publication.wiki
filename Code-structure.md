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

- The RX8 ([description of hardware](https://www.tdt.com/docs/hardware/rx8-multi-i-o-processor/))
- The PA5 ([description of hardware](https://www.tdt.com/docs/hardware/pa5-programmable-attenuator/))
- The SNR 

This function is also the place where you enter the MAC addresses of your SNR hardware.

## `ConnectButtonPushed`
The connection to the rat tracker module is initialized here. 

This is the place where you enter the IP address of the computer that runs the rat tracker.

## `LOADButtonPushed`
Here, you can choose the stimulus table to load for the current experiment.  [Here](How-to-modify-sound-stimuli) is a description of the stimulus table format that we use. 

## `GOButtonPushed`
This starts an experiment session.