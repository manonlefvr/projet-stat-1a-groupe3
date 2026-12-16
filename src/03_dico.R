## Dictionnaire de variables

bucket_name <- "manonl"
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
