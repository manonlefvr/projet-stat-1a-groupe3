source("~/work/projet-stat-1a-groupe3/src/01_initialisation.R")
source("~/work/projet-stat-1a-groupe3/src/02_import.R")
source("~/work/projet-stat-1a-groupe3/src/03_dico.R")
source("~/work/projet-stat-1a-groupe3/src/04_nettoyage.R")

# Objectif : trouver une variable qui sépare les personnes harcelées et les personnes non harcelées

# Being bullied (BULLIED)
# Students’ ratings of how often they had a range of experiences at school that are indicative of being bullied
# during the past 12 months (e.g., “Other students left me out of things on purpose.”, “Other students made
#                            fun of me.”) in question ST038 were scaled into the index of “Being bullied”. Note that this scale was linked
# to the BEINGBULLIED scale in PISA 2018. Each of the nine items included in this scale had four response
# options (“Never or almost never”, “A few times a year”, “A few times a month”, “Once a week or more”).
# Table 19.A.20 shows the item wording and item parameters for the items in this scale. It also indicates
# which items are trend items.



# Feeling safe (FEELSAFE)
# Students’ ratings of their agreement with four statements about their perceived safety (e.g., “I feel safe on
#                                                                                         my way to school.”, “I feel safe in my classrooms at school.”) in question ST265 were scaled into the index
# of “Feeling safe”. Each of the four items included in this scale had four response options (“Strongly agree”,
#                                                                                              “Agree”, “Disagree”, “Strongly disagree”). Table 19.A.21 shows the item wording and item parameters for
# the items in this scale. It also indicates which items were reverse-coded prior to scaling.
# 

# Distress from online content and cyberbullying (ICTDISTR)
# Students’ ratings of how upset they were when various situation occurred online (e.g., “Encountering
#                                                                                  content online that was inappropriate for my age”, “Receiving unkind, vulgar or offending messages,
#                                                                                   407
#                                                                                  PISA 2022 TECHNICAL REPORT © OECD 2025
#                                                                                  comments or videos”) in question IC181 were scaled into the index of “Distress from online content and
# cyberbullying”. Each item included five response options (“This did not happen to me”, “Not at all upset”,
#                                                            “A little upset”, “Quite upset”, “Very upset”). Values in this index range from 0-16, with “This did not happen
# to me” recoded as a missing variable, “Not at all upset” coded “1”, “A little upset” coded “2”, “Quite upset”
# coded “3”, and “Very upset” coded “4”. Values across all items were summed.

var_safe <- dico_raw %>% 
  filter(str_detect(VARLABEL,"safe"))

pisa_modif <- pisa_raw %>% 
  mutate(
    harcelement = case_when(
      # 
      ST261Q09JA == 1 | ST038Q10JA > 1 | ST265Q04JA >= 3 ~ 1,
      TRUE ~ 0
    )
  )

table(pisa_modif$harcelement)

# Variable FEELSAFE
# Variable SCHRISK