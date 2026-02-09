# La documentation plus complète est dispo ici : https://docs.sspcloud.fr/content/storage.html#exporter-des-donn%C3%A9es-vers-minio

# Sous SSP Cloud, aller dans Explorateur des Données/Mes Données et y téléverser la base stu_qqq.rds

# Puis suivre cet exemple

library(aws.s3)
library(dplyr)

# Pour voir les données stockées dans votre bucket
aws.s3::get_bucket("clesieurensai", region = "")

# Pour lire un fichier stocké dans le répertoire pise_2022 et se nommant stu_qqq.rds
pise_2022 <-
  aws.s3::s3read_using(
    FUN = readRDS,
    object = "pise_2022/stu_qqq.rds",
    bucket = "clesieurensai",
    opts = list("region" = "")
  )

# Pour réduire la taille de votre fichier de travail en ne conservant que les variables utiles
pise_2022_reduit <- pise_2022 %>%
  select(starts_with("ST347") | starts_with("ST348") | starts_with("ST349"))

writeRDS(pise_2022_reduit, "stu_qqq_reduit.rds")

# Pour écrire le fichier réduit
aws.s3::s3write_using(
  pise_2022_reduit,
  FUN = saveRDS,
  object = "pise_2022/stu_qqq_reduit.rds",
  bucket = "clesieurensai",
  opts = list("region" = "")
)

# Une fois stabilisé, vous pouvez effacer la base entière stu_qqq.rds (à la main dans votre explorateur de fichiers sous Onyxia)

# Pour relire le fichier réduit et réduire le temps de chargement lors d'une prochaine session
pise_2022_reduit <-
  aws.s3::s3read_using(
    FUN = readRDS,
    object = "pise_2022/stu_qqq_reduit.rds",
    bucket = "clesieurensai",
    opts = list("region" = "")
  )


