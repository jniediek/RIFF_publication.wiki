S = load("RIFF_s10_R1_1_camera_analyzed_data.mat");

start_min = 2; % 10 minutes into the experiment
plot_mins = 4; % 2 minutes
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