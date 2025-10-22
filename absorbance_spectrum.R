##### Load libraries #####
# Load packages
library(reshape2)
library(readxl)
library(plyr)
library(tidyr)
library(dplyr)
library(ggplot2)
library(stringr)
library(RColorBrewer)

##### Load palettes #####
# can also use pre-made colour palettes: https://www.datanovia.com/en/blog/top-r-color-palettes-to-know-for-great-data-visualization/
## USER INPUT: select your favourit palette
display.brewer.all(colorblindFriendly = TRUE) # display palette options in plot
Dark2 <- brewer.pal(n = 8, name = "Dark2")

##### Load data #####
## USER INPUT: personalise working directory and file
setwd("/Users/mb/OneDrive\ -\ Imperial\ College\ London/1CFE/coding/Github/Tecan_absorbance")
# Sample information
map <- read_excel("spectrum_example_samples.xlsx", sheet = "map_R", col_names = FALSE)
key <- read_excel("spectrum_example_samples.xlsx", sheet = "plate_key", col_names = FALSE)
samples <- read_excel("spectrum_example_samples.xlsx", sheet = "R")
# Absorbance data
dat <- read_excel("spectrum_example_raw.xlsx", sheet = "R")

##### Merge and transform data #####
## Pair sample plate with plate map
map2 <- as.vector(as.matrix((map)))
key2 <- as.vector(as.matrix((key)))
plate_df <- cbind(map2, key2)
colnames(plate_df)[1:2] <- c("sample", "Well Index")

## Pair plate position with sample info ##
samples <- merge(plate_df, samples, by = "sample")
samples$sample <- as.numeric(samples$sample)
samples <- samples[order(samples$sample), ]

# clean-up environment
rm(key, map, plate_df)

## Clean spectrum data
# convert into long format
dat <- melt(dat, id = c("Wavel."), na.rm = TRUE)
colnames(dat) <- c("well", "wavelength", "absorbance")

## Merge sample information with absorbance data based on well
colnames(samples) <- c("sample", "well", "description")
dat <- merge(dat, samples, by = "well")

## clean data
str(dat)
dat$wavelength <- as.numeric(as.character(dat$wavelength))
dat$wavelength <- as.numeric(dat$wavelength)

##### Visualise #####
(p <- ggplot(dat) +
  aes(x = wavelength) +
  aes(y = absorbance) +
  aes(group = description) +
  aes(col = description) +
  geom_line() + 
  scale_color_manual(values = Dark2) + theme_classic()) +
  labs(title="Absorbance assay")
(pp <- p + facet_wrap(vars(description), nrow = 2, scale = "free_y")) 

ggsave("Spectrum_plot.png", plot = p, width = 7, height = 4.5, units = "in")

