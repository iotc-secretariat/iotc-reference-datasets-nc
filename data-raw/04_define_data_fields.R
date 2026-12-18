# Define Data Fields ####
RC_FIELDS <- data.table::fread("https://github.com/iotc-secretariat/iotc-glossaries/raw/refs/heads/master/inputs/iotc-dataset-fields.csv")[DATASET == "RC" & CONTEXT == "GENERAL"]

#FIELDS_RC_DATA_TABLE <- RC_FIELDS[FIELD %in% names(RC_SCI), .(FIELD, DEFINITION, `CODE LIST NAME`, `CODE LIST URL`)]

#FIELDS_RC_DATA_TABLE[!is.na(`CODE LIST NAME`), `CODE LIST` := paste0("<a href=\"", `CODE LIST URL`, "\">", `CODE LIST NAME`, "</a>")]

#FIELDS_RC_DATA_TABLE <- FIELDS_RC_DATA_TABLE[, -c("CODE LIST NAME", "CODE LIST URL")]

# Export information on dataset fields

# RAW_NF
zipfile <- paste0(datasetPath, "/", IDENTIFIER, "-RC-RAW_NF-", min(RAW_NF_NFI$YEAR), "-", max(RAW_NF_NFI$YEAR), ".zip")
csvfile <- paste0(datasetPath, "/", IDENTIFIER, "-RC-RAW_NF-", min(RAW_NF_NFI$YEAR), "-", max(RAW_NF_NFI$YEAR), "_def.csv")

fwrite(RC_FIELDS[FIELD %in% names(RAW_NF_NFI), -c("DATASET", "CONTEXT")], csvfile, sep = ",", sep2 = c("", "\"", ""), quote = "auto", encoding = "UTF-8", bom = TRUE, row.names = FALSE)

zip::zip_append(
  zipfile = zipfile,
  files   = csvfile,
  mode    = "cherry-pick"
)

unlink(csvfile)

# SCI
zipfile <- paste0(datasetPath, "/", IDENTIFIER, "-RC-SCI-", min(SCI$YEAR), "-", max(SCI$YEAR), ".zip")
csvfile <- paste0(datasetPath, "/", IDENTIFIER, "-RC-SCI-", min(SCI$YEAR), "-", max(SCI$YEAR), "_def.csv")

fwrite(RC_FIELDS[FIELD %in% names(SCI_NFI), -c("DATASET", "CONTEXT")], csvfile, sep = ",", sep2 = c("", "\"", ""), quote = "auto", encoding = "UTF-8", bom = TRUE, row.names = FALSE)

zip::zip_append(
  zipfile = zipfile,
  files   = csvfile,
  mode    = "cherry-pick"
)

unlink(csvfile)
