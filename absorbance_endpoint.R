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
map <- read_excel("endpoint_example_samples.xlsx", sheet = "map_R", col_names = FALSE)
key <- read_excel("endpoint_example_samples.xlsx", sheet = "plate_key", col_names = FALSE)
samples <- read_excel("endpoint_example_samples.xlsx", sheet = "R")
# Absorbance data
dat <- read_excel("endpoint_example_raw.xlsx", sheet = "R")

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

## Merge sample information with absorbance data based on well
colnames(dat) <- c("well", "absorbance_mean", "sd")
colnames(samples) <- c("sample", "well", "description")
dat <- merge(dat, samples, by = "well")

##### Visualise #####
dat$description <- as.factor(dat$description)
dodge <- position_dodge(width = 0.9)
(r <- ggplot(dat) +
   aes(x = description) +
   aes(y = absorbance_mean) +
    aes(group = description) +
   geom_point(aes(color=description), size=4, show.legend = TRUE, alpha = 0.7, position=dodge) +
   geom_errorbar(aes(ymin=absorbance_mean-sd, ymax=absorbance_mean+sd), width=.2, position=dodge) +
   scale_color_manual(values = Dark2) + theme_classic() +
    labs(title="Absorbance assay"))
ggsave("endpoint_plot.png", plot = r, width = 5, height = 4, units = "in")


