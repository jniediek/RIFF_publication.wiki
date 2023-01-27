S = load('behavior_table.mat');
beh_tab = S.behavior_table;

pk_idx = beh_tab.event_type == "nosepoke";
fd_idx = beh_tab.event_type == "food";
figure()
ax = axes();
ax.NextPlot = "add";

hpk = histogram(beh_tab.port(pk_idx), .5:12.5, 'EdgeColor', 'none');
hfd = histogram(beh_tab.port(fd_idx), .5:12.5, 'EdgeColor', 'none');

ax.XTick = 1:12;
ax.XLabel.String = "Port number";
ax.YLabel.String = "Count";
ax.XLim = [0 13];
legend({'Nose-pokes', 'Rewards'}, 'Position', [.4 .8 .2 .1], ...
    'EdgeColor', .8 * [1 1 1])

for i = 1:12
    if ~hfd.Values(i)
        continue
    end
    pct = hfd.Values(i)/hpk.Values(i);
    text(i + .25, hfd.Values(i), sprintf('%.1f%%', pct * 100), ...
        'HorizontalAlignment', 'left', ...
        'VerticalAlignment', 'bottom', ...
        'Rotation', 90);
end

ax.Title.String = "Rewarded nose-pokes by port";