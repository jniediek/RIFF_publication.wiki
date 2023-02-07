Here we show how to use the data analysis pipeline to process raw data files from the RIFF. We use our [10 minute behavioral sample session](https://figshare.com/articles/dataset/Sample_session_of_a_freely_moving_rat_in_the_RIFF_an_automated_environment_for_studying_the_neural_basis_of_auditory-guided_complex_behavior/15082971) to illustrate the processing steps.

To follow these instructions, please download the file [`RIFF_data_set1.zip`](https://figshare.com/ndownloader/files/29001174) and unzip it. This will create a folder `RIFF_data`.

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
This  code was tested with Matlab 2018b, 2020b, and 2021a.

1. Navigate Matlab to the location of the pipeline code and add `analysis_pipeline` to the Matlab path
2. Edit the script `main.m`. 
3. In line 23, enter your location of the unzipped sample session. For example
```matlab
data_location = fullfile('~', 'RIFF_data');`
```
4. In line 26, enter the location where you would like to store the processing results. For example
```matlab
results_location = fullfile('~', 'RIFF_results');
```

You can now run the script `main.m`. If you would like to run a different session, enter that session's information into an [experiment table](The-analysis-pipeline#Experiment-table), and modify the following lines in `main.m` accordingly

```matlab
job_parts.neural = false;
expdata.experimenter = categorical({'nightRIFF'});
expdata.has_neural_data = false;
expdata.do_clustering = false;
expdata.year = 2021;
expdata.month = 7;
expdata.day = 25;
expdata.rat = 9;
```
For example, for our [sample session with neural data](https://drive.google.com/drive/folders/1tahOTfqlI2sV1GFwaklZldCf_2n7rGmu), use the following settings:

```matlab
job_parts.neural = true;
expdata.experimenter = categorical({'nightRIFF'});
expdata.has_neural_data = true;
expdata.do_clustering = true;
expdata.year = 2020;
expdata.month = 6;
expdata.day = 29;
expdata.rat = 5;
```

If the script finishes running without error, a lot of output files are are created and saved in your specified results location. It looks like this in Matlab

![Analysis results output](cropped_screenshot_experiment_results.png)   

***

From here, you can
- [Visualize the experiment results](Run-the-visualizer)
- [Work with the analysis results just created](Working-with-analysis-results)