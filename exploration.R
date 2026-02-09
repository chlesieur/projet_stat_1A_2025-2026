library(haven)
library(labelled)
library(aws.s3)
library(dplyr)
library(tidyverse)
library(ggplot2)

# Lire la table RDS
pise_2022 <-
  aws.s3::s3read_using(
    FUN = readRDS,
    object = "diffusion/stu_qqq.rds",
    bucket = "clesieurensai",
    opts = list("region" = "")
  )

# Extraire les noms de variables et leurs labels
dictionnaire <- data.frame(
  Variable = names(pise_2022),
  Label = sapply(pise_2022, function(x) attr(x, "label"))
)

# Afficher le dictionnaire
print(dictionnaire)

install.packages("skimr")
library(skimr)

resume <- skim(pise_2022)

aws.s3::s3write_using(
  resume,
  FUN = saveRDS,
  object = "pise_2022/resume.rds",
  bucket = "clesieurensai",
  opts = list("region" = "")
)


# Distribution des notes en mathématiques
ggplot(pise_2022, aes(x = cut(PV1MATH,
                              breaks = seq(0, 800, by = 50),
                              include.lowest = TRUE))) +
  geom_bar(fill = "#1f77b4", color = "white") +
  geom_text(stat = 'count',
            aes(label = ..count..),
            vjust = -0.5,
            size = 3.5) +
  labs(title = "Distribution des scores en mathématiques (PV1MATH) - PISE 2022",
       subtitle = "Nombre d'élèves par intervalle de 50 points",
       x = "Intervalles de scores (PISE)",
       y = "Nombre d'élèves") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        plot.title = element_text(face = "bold", size = 14),
        plot.subtitle = element_text(size = 10))

# PA003Q18WA - À quelle fréquence quelqu'un à la maison fait-il/elle ? Aide mon enfant avec ses devoirs de mathématiques
boxplot(pise_2022$PA003Q18WA)

# Distribution de la variable PARINVOL
ggplot(pise_2022, aes(x = cut(PARINVOL,
                              breaks = seq(0, 5, by = 1),
                              include.lowest = TRUE))) +
  geom_bar(fill = "#1f77b4", color = "white") +
  geom_text(stat = 'count',
            aes(label = ..count..),
            vjust = -0.5,
            size = 3.5) +
  labs(title = "Distribution des scores en mathématiques (PV1MATH) - PISE 2022",
       subtitle = "Nombre d'élèves par intervalle de 50 points",
       x = "Intervalles de scores (PISE)",
       y = "Nombre d'élèves") +
  theme_minimal() +
  theme(axis.text.x = element_text(angle = 45, hjust = 1),
        plot.title = element_text(face = "bold", size = 14),
        plot.subtitle = element_text(size = 10))
