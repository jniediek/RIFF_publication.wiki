Here we show how to use the data analysis pipeline to process raw data files from the RIFF. We use our [sample session](https://figshare.com/articles/dataset/Sample_session_of_a_freely_moving_rat_in_the_RIFF_an_automated_environment_for_studying_the_neural_basis_of_auditory-guided_complex_behavior/15082971) to illustrate the processing steps.

So to follow these instructions, please download the file [`RIFF_data_set1.zip`](https://figshare.com/ndownloader/files/29001174) and unzip it. This will create a folder `RIFF_data`.

Next, download our [data processing pipeline](https://github.com/jniediek/RIFF_publication/tree/main/processing) (by cloning/downloading this repository).

Below is a screenshot of Matlab with the data analysis pipeline open. We marked in green the file `2021-07.csv`, which is an experiment table, see below for details.

![Matlab with pipeline](cropped_screenshot_matlab_open_with_mark.png)

## Experiment table
We store information about all experiments in a table with a fixed format, such as the one marked in green in the screenshot above ([link to this table](https://github.com/jniediek/RIFF_publication/blob/main/processing/session_logs/nightRIFF/2021/2021-07.csv)). This is the content of the table: 

![Table with experiment data](cropped_screenshot_experiment_table.png)

|Column Name|Explanation|
|---|---|
|Experimenter|can also be experiment name|
|Year| |
|Month|  |
|Day|  |
|Rat|  |
|SessionType|for example, "Passive" or "Behavior"|
|SNRFilesStart|first Alpha Omega SnR `.mpx` file for this experiment|
|SNRFilesStop|see above|
|CameraFileIndex|number of the `RatTracker` camera file for this experiment|
|BehaviorFileIndex|number of the first ABET II behavior `.csv` file for this experiment|
|MaestroTableNo|number of the `maestro` log file number|
|NeuralFilesStart|number of the first Deuteron `.DT2` file for this experiment|
|NeuralFilesStop|see above|
|LoggerSN|serial number of the Deuteron logger used|
|Sane|whether the data was recorded correctly (`0` or `1`)|
|DoProcess|whether to process this experiment (`0` or `1`)|
|Comment|text comment|

This table thus unambiguously identifies all data files that belong to a given experiment.

## How to run the data analysis pipeline
This  code was tested with Matlab 2018b and Matlab 2021a.

1. Navigate Matlab to the location of the pipeline code and add `analysis_pipeline` to the Matlab path
2. Edit the script `main.m`. 
3. In line 4, enter your location of the unzipped sample session. For example
```matlab
data_location = fullfile('~', 'RIFF_data');`
```
4. In line 5, enter the location where you would like to store the processing results. For example
```matlab
results_location = fullfile('~', 'RIFF_results');
```

You can now run the script `main.m`. If you would like to run a different session, enter that session's information into an [experiment table](The-analysis-pipeline#Experiment-table), and modify the following lines in `main.m` accordingly
```matlab
expdata.experimenter = categorical({'nightRIFF'});

expdata.year = 2021;
expdata.month = 7;
expdata.rat = 9;

for day = 25
    (...)
end
```

As these are the lines that specify which session to analyze. As you can see, there is a `for`-loop in place already because we often process more than one day at once.

If the running proceeds without error, a lot of output files are are created and saved in your specified results location. It looks like this in Matlab

![Analysis results output](cropped_screenshot_experiment_results.png)   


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
