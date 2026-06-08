### Change patterns in html-Files

library(stringr)

files <- list.files("Beispiele_Styleguide/", "\\.html$",
                    full.names = TRUE, recursive = TRUE)

# Anpassung libraries aufgrund cloudflare-Blockierung im März 2026
replacements <- c(
  "https://code.highcharts.com/" = "https://cdn.jsdelivr.net/npm/highcharts@12.5.0/"
)

for (f in files) {
  html <- readLines(f, warn = FALSE)

  html <- str_replace_all(html, replacements)

  writeLines(html, f)
}



library(stringr)

files <- list.files("Beispiele_Styleguide/", "\\.html$",
                    full.names = TRUE, recursive = TRUE)

# Anpassung libraries aufgrund cloudflare-Blockierung im März 2026
replacements <- c(
  "CHF" = "Franken"
)

for (f in files) {
  html <- readLines(f, warn = FALSE)

  html <- str_replace_all(html, replacements)

  writeLines(html, f)
}
