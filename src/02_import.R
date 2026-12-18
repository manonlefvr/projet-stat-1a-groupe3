## Base de données

# Récupérer le nom du bucket de la personne qui est actuellement en train de travailler
# Opérationnel si la base de donnée est rangé dans S3 à l'adresse s3://<USERNAME>/projet-stat-1A/input/
bucket_name <- Sys.getenv("VAULT_TOP_DIR")
file_path <- "projet-stat-1A/input/stu_qqq.rds"

# Importation de la base de données stockée dans S3
pisa_raw <- aws.s3::s3read_using(
  FUN = read_rds,
  # delim = ";",
  object = file_path,
  bucket = bucket_name,
  # locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)