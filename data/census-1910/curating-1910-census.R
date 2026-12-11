# Curating 1910 Norwegian census for the classroom

rm(list=ls())
setwd("~/Library/CloudStorage/Dropbox/names-hakon/data")
library(tidyverse)

data <- read_delim("census-grad-list/coded_census_1910.txt", 
                   delim = "\t",
                   col_types = cols(.default = col_character()),
                   locale = locale(encoding = "UTF-8")) |>
  mutate(sivilstatus = case_when(
    sivilstatus=="1" ~ "gift", 
    sivilstatus=="6" ~ "ugift", 
    sivilstatus=="9" ~ "ukjent", 
    sivilstatus=="4" ~ "skilt",
    sivilstatus=="5" ~ "enke")) |>
  mutate(kjonn = if_else(kjonn=="1", "mann", kjonn),
         kjonn = if_else(kjonn=="2", "kvinne", kjonn),
         kjonn = if_else(kjonn=="0", "unknown", kjonn)) |>
  select(kommunenr, personnummer, husholdsnummer, fornavn, etternavn, 
         kjonn, sivilstatus, fdag, fmaaned, faar, fsted, statsborgerskap, 
         religion, pid)

data_text <- read_delim("census-grad-list/text_census_1910.txt", 
                        delim = "\t",
                        col_types = cols(.default = col_character()),
                        locale = locale(encoding = "UTF-8")) |>
  select(yrke, pid)


data <- data |>
  left_join(data_text, by = "pid")

data <- data |>
  select(kommunenr, husholdsnummer, personnummer, fornavn, etternavn, 
         kjonn, sivilstatus, yrke, fdag, fmaaned, faar, fsted, 
         statsborgerskap, religion)

setwd("~/Library/CloudStorage/OneDrive-NTNU/course-websites/computational-history/data/census-1910")

write_delim(data, "census-1910.txt", delim = "\t")
