# Raw data 

## File types

##### This table provides an overview of the various data files that are generated during each experiment in the RIFF

 Data type | Computer | Data origin |  File extension 
---| ---     | ---      | ---      | ----
Main control output | Main | Matlab, main control loop (`maestro`) | `.mat` 
Video frames | Camera  | Matlab/camera control script (`RatTracker`)| `.tif` 
Video metadata | Camera | Matlab/camera control script (`RatTracker`) |`.txt` 
Behavioral events | Behavior | LaFayette-Campden ABET II |  `.csv` 
Time synchronization signal | Neural |Alpha Omega AlphaLab SnR | `.mpx` 
Neural data | Neural | Deuteron RatLog-32| `.DT2` 
Neural metadata  | Neural | Deuteron RatLog-32|  `.NLE` 
Transceiver logging data  | Neural | Deuteron Radio Transceiver Software | `.txt` 

## Raw data organization

##### These raw data types are continuously saved on local drives on the respective computers during the ongoing experiment

- Main control program
- Video frames
- Behavioral event log
- Time synchronization information (TTLs)

The 
, except for the neural recordings

data recorded by the deuteron logger is first stored on the logger's internal SD memory card, and then copied from the SD card to the Neural computer immediately after each experiment, using a standard USB reader for SD cards.

The folders holding the recorded data are shared on the local network via a standard Windows (Server Message Block) share. A Linux computer outside the RIFF room mounts the four (Main, Camera, Behavior, Neural) shared folders and copies the data from all shares to a file server every 24 hours (implemented via rsync and the cron job scheduler). This file server uses RAID technology for redundancy and performance. Md5 checksums of all copied files are calculated and stored in a plain text database, to allow for future file integrity checks. These md5 checksums are also used periodically to safely delete files from the four experiment computers.

On the file server, data is first organized into folders for each data *origin* (Main, Camera, Behavior, Neural). Inside each of these folders, data are organized by the *calendar date* of the experiment. The `.NLE` files originating from the Deuteron logger are periodically converted into `.csv` format on the file server for analysis, using the "Event File Reader 7.2" DLL supplied by Deuteron.

## Data processing
### Experiment table
To automatize data processing as much as possible, the experimenter fills a table containing a line for each conducted experiment. This table has the following columns

- year, month, day, project name, animal number, type of experiment (e.g., "Passive Listening" or "Behavior")
- one identifying number for the camera files, behavior files, and main `.mat` files for this experiment, respectively
- first and last number of `.mpx` files for this experiment
- first and last number of `.DT2` files for this experiment 
- an indication whether the experiment finished without technical problems (true/false)
- an indication whether the experiment should be analyzed (true/false)
- other comments

Here, *project name* is an overarching name, under which many animals and many sessions are organized, while *type of experiment* is a name for different experiments typically conducted back-to-back in the same animal on one day.

Each line of this table thus allows to automatically identify all data files pertaining to exactly one experiment. One such table is stored per month. The tables are uploaded in `.csv` format to a repository on [github.com](github.com) to preserve them and track possible changes or corrections.

### General structure 
All data processing scripts for the RIFF are written in Matlab (tested with version 2018b). The general structure of processing is as follows:

1. User defines experiments s/he wishes to analyze, by specifying the relevant calendar date(s), animal number(s), and experiment type(s) in a master Matlab script.
2. A *preparation script* creates a folder structure to hold analysis results for each experiment. Here, the folder structure is *project name*/*calendar date*/*animal number*/*type of experiment*.
3. A *worker script* receives the folder names and analysis types process. This script does not require any data structure as input, but reads everything from the folders prepared in step 2. This enables parallelized analysis of many experiments, also concurrently by independent computers.

#### Preparation steps
The preparation of result folders (step 2. above) involves: 

1. Extracting TTL (transistor-transistor logic) triggers from the corresponding `.mpx` files. Four different types of triggers exist: main loop events, sounds played, camera synchronization, behavior synchronization.
2. Parsing the log file from the Deuteron radio transceiver to extract and store both TTL events (events are registered on the transceiver for each sound played), and *clock difference* values, which are later used to convert times from the internal clock of the logger to time units common to all parts of the RIFF
3. Parsing the neural metadata file from the logger (`.csv` converted from `.NLE`) to find onset timestamps for each `.DT2` file, and convert them to a common time units.


#### Main steps

**Saving action potentials and local field potentials**

Neural data is processed for all experiment types of an animal in a day. The rationale is that since the different experiment types for an animal are carried out back-to-back, it is desirable to have a continuous stream of neural data. This allows, for instance, to compare neural responses across experiment types.


Data from all recording channels (32 channels both for the Deuteron logger and the TBSI system) are read from files in blocks (8 `.DT2` files per block for the Deuteron logger, corresponding to approx. 65 seconds of recording; 1 `.mpx` file per block for the TBSI system). 

For spike extraction, all channels are bandpass filtered between 200 Hz and 6 kHz (2nd order elliptic filter). A threshold is determined as `5/0.6745 * median(abs(filtered_data))`. For each channel separately, within each (positive or negative) threshold crossing region, a window of [-30, 80] samples around the maximum of the absolute value within the threshold crossing of the *filtered data* is extracted from the *unfiltered data*. Alternatively, a fixed extraction threshold is first calculated as the median of the thresholds of each 10th neural data file. The extracted events are stored in HDF5 files (usage of the HDF5 format allows for saving large amounts of data in one file without large RAM consumption; the `matfile` function is used here).

For local field potentials, all recorded signals are downsampled to 1 kHz and saved in HDF5 files (the `matfile` function is used here).
