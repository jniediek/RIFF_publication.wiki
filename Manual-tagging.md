After processing a session with neural recordings in the analysis pipeline, it is generally a good idea to manually identify noise clusters. To do so:

1. Add the folder `analysis_pipeline` to the Matlab path
2. Run the script `tag_KS_clusters`
3. Load the output folder of the analysis pipeline 

This starts a small graphical program that looks like this
![Cluster tagger screenshot](tagger_screenshot.png)

The tagger allows to select, for each cluster, whether it is a *Single Unit*, a *Multi Unit*, or *Noise*. When clicking one of the three buttons for the three cluster categories, the tagger automatically advances to the next cluster. When all clusters have been tagged, you can click the *Save!* button to write the entered information to disk.