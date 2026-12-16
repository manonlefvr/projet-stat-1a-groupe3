# Objectif : trouver une variable qui sépare les personnes harcelées et les personnes non harcelées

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