# Nombre de pays visités et par année
visites_par_annee <- deplacements_etranger %>%
  mutate(annee_du_voyage = as.numeric(as.character(annee_du_voyage))) %>%
  count(annee_du_voyage, name = "nb_visites")

print(
  ggplot(
    visites_par_annee, 
    aes(x = annee_du_voyage, y = nb_visites)
  ) + 
    geom_col(fill = "#59114D") +
    labs(
      title = "Nombre de déplacements à l'étranger entre les années",
      x = "Année du voyage",
      y = "Nombre de déplacements",
    ) + 
    scale_x_continuous(
      breaks = seq(
        1960,
        max(visites_par_annee$annee_du_voyage, na.rm = TRUE),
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