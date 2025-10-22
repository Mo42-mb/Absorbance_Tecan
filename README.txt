These scripts enable the visualisation of absorbance data generated from Tecan i-control. 

The absorbance_endpoint.R script will visualise absorbance data measured at one specified wavelength.

The absorbance_spectrum.R script will visualise absorbance data measured along a spectrum.

1. Update samples_tempate.xlsx to provide your sample data, including what the samples are and where they are. The map provided works with a 96 well plate.
2. In the excel workbook that Tecan generates with your raw data, create a new sheet title "R."
3. Copy and paste the raw data only (ignoring all meta data) into the new sheet R.
4. In the R script, update your working directory and file names, and run!

