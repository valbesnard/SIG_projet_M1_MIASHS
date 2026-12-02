# Nombre de pays visités et par année
visites_par_annee_1988_2002 <- deplacements_etranger %>%
  mutate(annee_du_voyage = as.numeric(as.character(annee_du_voyage))) %>%
  filter(
    annee_du_voyage >= 1988,
    annee_du_voyage <= 2002,
    mandat %in% c(
      "Mandat 06 - François Mitterrand",
      "Mandat 07 - Jacques Chirac"
    )
  ) %>%
  count(annee_du_voyage, name = "nb_visites")

print(
  ggplot(
    visites_par_annee_1988_2002, 
    aes(x = annee_du_voyage, y = nb_visites)
  ) + 
    geom_col(fill = "#59114D") +
    labs(
      title = "Nombre de déplacements à l'étranger de 1988 à 2002 sous les mandats 6 et 7",
      x = "Année du voyage",
      y = "Nombre de déplacements",
    ) + 
    scale_x_continuous(
      breaks = seq(
        1960,
        max(visites_par_annee_1988_2002$annee_du_voyage, na.rm = TRUE),
        by = 5
      )
    ) +
    theme_minimal() +
    theme(
      text = element_text(size = 15),
      plot.title = element_text(size = 20, face = "bold"),
      axis.title = element_text(size = 15),
      axis.text = element_text(size = 15,),
  
      legend.title = element_text(size = 15),
      legend.text = element_text(size = 15)
    )
)
