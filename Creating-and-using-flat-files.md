## Defintion

By *flat file* we refer to a single file that incorporates a lot of information from a RIFF experiment at a 100 ms time scale.
 
## Steps to create a flat file

1. Process a session with neural recordings from the RIFF as explained [here](asdfsadf)
2. Manually tag noise clusters as explained [here](asdfsdf)
3. Additionally to `analysis_pipeline`, also add the folder `RIFF_player` to the Matlab path
4. Run the code
   ```matlab
   flatten_single_experiment(rat_folder)
   ```
   where `rat_folder` contains the output folder of the analysis pipeline. For example, `rat_folder = '~/RIFF_results/nightRIFF/290620/rat_5'`.
5. This creates a single file called `flat_behav_DB.mat`.

