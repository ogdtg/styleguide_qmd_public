# Pfad zum Ordner mit den HTML-Dateien
folder_path <- "Y:/DS/HighCharts/Beispiele/Beispiele_Styleguide/Säulendiagramme"

# Alter und neuer Text (nach belieben hier einfügen :)
old_text <- "Datenquellen"
new_text <- "Datenquelle"

# Liste aller HTML-Dateien im Ordner
html_files <- list.files(folder_path, pattern = "\\.html$", full.names = TRUE)

# Durch die HTML-Dateien iterieren
for (file_path in html_files) {
  # Dateiinhalt einlesen
  content <- readLines(file_path, warn = FALSE)

  # Text ersetzen
  updated_content <- gsub(old_text, new_text, content)

  # Aktualisierten Inhalt in die Datei zurückschreiben
  writeLines(updated_content, file_path)

  # Bestätigung ausgeben
  cat("Ersetzt in:", file_path, "\n")
}
