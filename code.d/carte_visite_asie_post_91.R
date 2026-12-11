# Réalisation du df contenant le nombre de visite par pays
nb_visite_par_pays_post_91 <- deplacements_sf %>% 
  filter(annee_du_voyage >= 1991) %>% 
  group_by(pays, code_pays) %>% 
  summarise(nombre_de_visite = n(),
            geometry = first(geometry),
            .groups = "drop") %>% 
  arrange(nombre_de_visite)

asie <- monde %>%
  filter(continent == "Asia")

nb_visite_asie_post_91 <- nb_visite_par_pays_post_91 %>%
  mutate(
    iso_a2 = countrycode(
      code_pays,
      "iso3c",
      "iso2c",
      custom_match = c(
        "CDN" = "CA",
        "RCH" = "CL",
        "CSK" = "NA",
        "YUG" = "NA",
        "XKX" = "XK"
      )
    )
  ) %>%
  filter(iso_a2 %in% asie$iso_a2)

# Carte des pays visité une fois
print(
  ggplot() +
    geom_sf(
      data = asie,
      aes(fill = "0"),
      colour = "white"
    ) +
    geom_sf(
      data = filter(nb_visite_asie_post_91, nombre_de_visite == 1),
      aes(fill = "1"),
      colour = "white"
    ) +
    geom_sf(
      data = filter(nb_visite_asie_post_91, nombre_de_visite == 2),
      aes(fill = "2"),
      colour = "white"
    ) +
    geom_sf(
      data = filter(nb_visite_asie_post_91, nombre_de_visite >= 3 & nombre_de_visite <= 5),
      aes(fill = "3 - 5"),
      colour = "white"
    ) +
    geom_sf(
      data = filter(nb_visite_asie_post_91, nombre_de_visite >= 6 & nombre_de_visite <= 10),
      aes(fill = "6 - 10"),
      colour = "white"
    ) +
    geom_sf(
      data = filter(nb_visite_asie_post_91, nombre_de_visite >= 11 & nombre_de_visite <= 15),
      aes(fill = "11 - 15"),
      colour = "white"
    ) +
    geom_sf(
      data = filter(nb_visite_asie_post_91, nombre_de_visite > 15),
      aes(fill = "> 15"),
      colour = "white"
    ) +
    scale_fill_manual(
      name = "Nombre de visites",
      values = c(
        "0"       = "#D9D9D9",
        "1"       = "#EFEDF5",
        "2"       = "#DADAEB",
        "3 - 5"   = "#BCBDDC",
        "6 - 10"  = "#9E9AC8",
        "11 - 15" = "#756BB1",
        "> 15"    = "#3F007D"
      ),
      breaks = c("0", "1", "2", "3 - 5", "6 - 10", "11 - 15", "> 15")
    ) +
    theme_void() +
    labs(title = "Nombre de visites en Asie de 1991 à 2017") +
    theme(
      plot.title = element_text(
        size = 16,
        face = "bold",
        hjust = 0.5
      )
    )
)
