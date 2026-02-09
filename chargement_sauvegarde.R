# La documentation plus complète est dispo ici : https://docs.sspcloud.fr/content/storage.html#exporter-des-donn%C3%A9es-vers-minio

# Sous SSP Cloud, aller dans Explorateur des Données/Mes Données et y créer un répertoire pise_2022

# Puis suivre cet exemple

library(aws.s3)
library(dplyr)

# Pour voir les données stockées dans votre bucket
aws.s3::get_bucket("clesieurensai", region = "")

# Pour lire le fichier stocké complet se nommant stu_qqq.rds
pise_2022 <-
  aws.s3::s3read_using(
    FUN = readRDS,
    object = "diffusion/stu_qqq.rds",
    bucket = "clesieurensai",
    opts = list("region" = "")
  )

# Pour réduire la taille de votre fichier de travail en ne conservant que les variables utiles
pise_2022_reduit <- pise_2022 %>%
  select(starts_with("ST347") | starts_with("ST348") | starts_with("ST349"))

writeRDS(pise_2022_reduit, "stu_qqq_reduit.rds")

# Pour écrire le fichier réduit --> ici il faut remplacer clesieurensai par votre username (bucket)
MON_BUCKET <- "<mon_bucket>" # votre username

aws.s3::s3write_using(
  pise_2022_reduit,
  FUN = saveRDS,
  object = "pise_2022/stu_qqq_reduit.rds",
  bucket = MY_BUCKET,
  opts = list("region" = "")
)

# Pour relire le fichier réduit et réduire le temps de chargement lors d'une prochaine session
pise_2022_reduit <-
  aws.s3::s3read_using(
    FUN = readRDS,
    object = "pise_2022/stu_qqq_reduit.rds",
    bucket = "clesieurensai",
    opts = list("region" = "")
  )




