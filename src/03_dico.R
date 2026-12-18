## Dictionnaire de variables

# Récupérer le nom du bucket de la personne qui est actuellement en train de travailler
# Opérationnel si le dictionnaire est rangé dans S3 à l'adresse s3://<USERNAME>/projet-stat-1A/input/
bucket_name <- Sys.getenv("VAULT_TOP_DIR")
file_path <- "projet-stat-1A/input/dico_var_pisa_2022.xlsx"

dico_raw <- aws.s3::s3read_using(
  FUN = readxl::read_xlsx,
  # delim = ";",
  object = file_path,
  bucket = bucket_name,
  # locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)

# dico_simplifie <- dico_raw %>% 
#   select(c("NAME","VARLABEL")) %>% 
#   unique()
