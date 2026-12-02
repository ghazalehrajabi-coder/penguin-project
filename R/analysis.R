# body mass of penguins by species
library(readr)
library(ggplot2)

# read the data
penguins <- read_csv("data/penguins.csv")



# boxplot of body mass
p <- ggplot(penguins, aes(x = species, y = body_mass_g)) +
  geom_boxplot() +
  labs(x = "Species", y = "Body mass (g)")

# save the plot
ggsave("output/body_mass.png", p)
# mean body mass by species and sex
aggregate(body_mass_g ~ species + sex, data = penguins, FUN = mean)
# show what changed in the script
cat(git_diff(repo = demo)$patch)
