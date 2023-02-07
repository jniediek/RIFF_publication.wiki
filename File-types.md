# Raw data 

This table provides an overview of the various data files that are generated during each experiment in the RIFF:

Data type   | Computer   | Data origin |    File extension 
---|---|---|---      
Main control output | Main | Matlab, main control loop (`maestro`) | `.mat` 
Video frames | Camera  | Matlab/camera control script (`RatTracker`)| `.tif` 
Video metadata | Camera | Matlab/camera control script (`RatTracker`) |`.txt` 
Behavioral events | Behavior | LaFayette-Campden ABET II |  `.csv` 
Time synchronization signal | Timing |Alpha Omega AlphaLab SnR | `.mpx` 
Neural data | (Headstage) | Deuteron RatLog-32| `.DT2` 
Neural metadata  | (Headstage) | Deuteron RatLog-32|  `.NLE` 
Transceiver logging data  | Timing | Deuteron Radio Transceiver Software | `.txt` 

The following raw data files are continuously saved on local drives on the respective computers during the ongoing experiment

- Main control program log file
- Video frames
- Behavioral event log file
- Time synchronization information (TTLs)

The following raw data files are saved on the internal SD memory card of the Deuteron RatLog-32

- Neural recording data files
- Neural recording log file

***

## Copying raw data files to a shared network folder

After every experiment, the recorded data files have to be made accessible to a data analysis computer. Our solution for copying is as follows

1. We copy neural recordings from the SD memory card to the Timing computer
2. All computers (Main, Camera, Behavior, Timing) have their data folders shared as a standard Windows share
3. A Linux computer copies the new raw data files from the RIFF computers to a fixed, shared network folder every night   

Alternatively, all files can be copied manually to the target destination.

## Organizing raw data files for analysis

For analysis, data files are organized into folders corresponding to the file origin

- Main (`main`)
- Camera (`camera`)
- Behavior (`behavior`)
- Timing and Neural (`neural`)

Inside each of these folders, data are organized by the calendar date of the experiment. The `.NLE` files originating from the Deuteron logger are  converted into `.csv` format on the file server for analysis, using the "Event File Reader 7.2" DLL supplied by Deuteron.

For example, our [ten minute sample recording session](https://figshare.com/articles/dataset/Sample_session_of_a_freely_moving_rat_in_the_RIFF_an_automated_environment_for_studying_the_neural_basis_of_auditory-guided_complex_behavior/15082971) contains the file tree shown below. Note that this is a purely behavioral session without neural recordings, so there are no `.DT2` and `.NLE` files here. 

```
├── behavior
│   └── 250721
│       ├── ANASTROPHE_120521_nightRIFF_WIRE-new_145.csv
│       ├── ANASTROPHE_120521_nightRIFF_WIRE-new_146.csv
│       └── ANASTROPHE_120521_nightRIFF_WIRE-new_147.csv
├── camera
│   └── 25-07-2021T
│       ├── bg_s10.tif
│       ├── RIFF_s10_R1_1.tif
│       └── RIFF_s10.txt
├── control
│   └── Analog_data25.07.21
│       └── Tables_10.mat
└── neural
    └── 250721_nightRIFF
        └── F210725-0001.mpx
```

On the other hand, our [sample recording session with neural data](https://drive.google.com/drive/folders/1tahOTfqlI2sV1GFwaklZldCf_2n7rGmu) contains many `.DT2` files.
 

***
The [next step](The-analysis-pipeline) is to run our data analysis pipeline on the raw data files.
