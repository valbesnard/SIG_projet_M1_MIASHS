#DF nb_visite_par_pays
nb_visite_par_pays <- deplacements_sf %>% 
  group_by(pays, code_pays) %>% 
  summarise(nombre_de_visite = n(),
            geometry = first(geometry),
            .groups = "drop") %>% 
  arrange(desc(nombre_de_visite))

# Création du dataframe top 10
top_10_pays_etrangers <- nb_visite_par_pays %>% slice_head(n=11)
top_10_pays_etrangers <- top_10_pays_etrangers[-c(1),]

deplacements_top10 <- deplacements %>% 
  filter(pays %in% top_10_pays_etrangers$pays)

# Ordre des pays d'après le classement (le plus visité en haut du graphique)
deplacements_top10 <- deplacements_top10 %>%
  mutate(pays = factor(pays, levels = rev(top_10_pays_etrangers$pays)))

# 4. Stripplot : un point par visite

ggplot(deplacements_top10, 
       aes(x = date_de_debut, y = pays)) +
  # Barre verticale pour 1991
  geom_vline(xintercept = as.Date("1991-01-01"),
             color = "black",
             linewidth = 0.7) +
  # Étiquette en haut de la barre
  annotate("text",
           x = as.Date("1991-01-01") + 150,   # léger décalage à droite de la barre
           y = Inf,
           label = "1991",
           hjust = 0, vjust = 1,
           fontface = "bold", size = 3) +
  geom_point(size = 1.5, 
             alpha = 0.9, 
             color = "#3f007d") +
  scale_x_date(
    limits = as.Date(c("1957-01-01", "2017-12-31")),
    breaks = as.Date(c("1958-01-01", "1960-01-01",
                       paste0(seq(1965, 2015, by = 5), "-01-01"))),
    date_labels = "%Y"
  ) +
  labs(
    title = "Répartitions des visites diplomatiques sur les 10 pays les plus visités depuis 1945",
    x = NULL, y = NULL
  ) +
  theme_minimal(base_size = 12) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.y = element_line(color = "grey90"),
    plot.title.position = "plot",
    plot.title = element_text(size = 16, face = "bold", hjust = 0.5)
  )
