After running the pipeline, a number of files are available for further analysis:

![Analysis result files](cropped_screenshot_experiment_results.png)

Here we show two examples on how to further work with the output files.

### Example 1: Plotting the rat trajectory

The following Matlab script produces a simple plot of the rat trajectory in a two-minute time window. It relies on the following data from the file `RIFF_s1_R1_1_camera_analyzed_data.mat`:

- `bg_image` is the background image of the RIFF, taken before a rat was placed in it
- `t_frames` are the time stamps for each image taken at 30 frames per second
- `loc_arr` are the x, y coordinates of the rat at each time stamp

The script is also available [here](../sample_script_1.m").

```matlab
S = load("RIFF_s1_R1_1_camera_analyzed_data.mat");

start_min = 10; % 10 minutes into the experiment
plot_mins = 2; % 2 minutes
time_to_plot = plot_mins * 60; 
start = start_min * 60; 

t_start = S.t_frames(1) + start;

start_idx = find(S.t_frames > t_start, 1, 'first');
stop_idx = find(S.t_frames < t_start + time_to_plot, 1, 'last');

time_axis = S.t_frames(start_idx:stop_idx);

x = S.loc_arr(start_idx:stop_idx, 1);
y = S.loc_arr(start_idx:stop_idx, 2);

bg_im = cat(3, S.bg_image, S.bg_image, S.bg_image);

figure();
ax = axes();
ax.NextPlot = "add";
ax.DataAspectRatio = [1 1 1];
imagesc(bg_im)
scatter(x, y, 3, time_axis - time_axis(1), 'filled')
ax.XLim = [70 550];
ax.YLim = [10 480];
cax = colorbar();
cax.YLabel.String = "Time [sec]";
ax.Title.String = sprintf("Minutes %d to %d into the session", ...
    start_min, start_min + plot_mins);
```
This is the generated figure

<img src="../sample_trajectory.png" width=50%>

