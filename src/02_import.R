## Base de données

bucket_name <- "manonl"
file_path <- "projet-stat-1A/input/stu_qqq.rds"

pisa_raw <- aws.s3::s3read_using(
  FUN = read_rds,
  # delim = ";",
  object = file_path,
  bucket = bucket_name,
  # locale = readr::locale(decimal_mark = ","),
  opts = list("region" = "")
)