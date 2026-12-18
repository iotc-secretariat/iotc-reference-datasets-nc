# Libraries
library(iotc.base.common.data)
library(iotc.data.reference.codelists)

# Extract and Consolidate the data ####

## Non factorised RC dataset ####
NC_RAW_NF <- NC.raw(factorize_results = FALSE)

# Temp consolidation for gears
# To correct in the central database
NC_RAW_NF[GEAR_CODE == "BB" & FISHERY_TYPE_CODE == "IND", GEAR_CODE := "BBOF"]
NC_RAW_NF[GEAR_CODE == "BBOF" & FISHERY_TYPE_CODE == "ART", FISHERY_TYPE_CODE := "IND"]
NC_RAW_NF[GEAR_CODE == "GIOF" & FISHERY_TYPE_CODE == "ART", GEAR_CODE := "GILL"]
NC_RAW_NF[GEAR_CODE == "LLF" & FISHERY_CODE == "LIH" & FISHERY_TYPE_CODE == "ART", GEAR_CODE := "HAND"]  #to confirm

# Temp consolidation for flags
#NC_RAW_NF[FLEET_CODE == "TMP", FLEET_CODE := "TLS"]

# Data Package & Data Browser ####
RAW_NF <- copy(NC_RAW_NF)[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames <- colnames(RAW_NF)
cl_cnames <- cnames[endsWith(cnames, "_CODE")]
cl_to_remove <- sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
RAW_NF <- RAW_NF[,(cl_to_remove) := NULL]

# Create .rda file
usethis::use_data(RAW_NF, overwrite = TRUE, compress = "gzip")

## Factorised raw RC dataset ####
RAW <- NC.raw()
RAW <- RAW[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames <- colnames(RAW)
cl_cnames <- cnames[endsWith(cnames, "_CODE")]
cl_to_remove <- sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
RAW <- RAW[,(cl_to_remove) := NULL]
usethis::use_data(RAW, overwrite = TRUE, compress = "gzip")

## Best scientific estimate dataset ####
NC_SCI <- NC.est()

# Temp consolidation for gears
# To correct in the central database
NC_SCI[GEAR_CODE == "BB" & FISHERY_TYPE_CODE == "IND", GEAR_CODE := "BBOF"]
NC_SCI[GEAR_CODE == "BBOF" & FISHERY_TYPE_CODE == "ART", FISHERY_TYPE_CODE := "IND"]
NC_SCI[GEAR_CODE == "GIOF" & FISHERY_TYPE_CODE == "ART", GEAR_CODE := "GILL"]
NC_SCI[GEAR_CODE == "LLF" & FISHERY_CODE == "LIH" & FISHERY_TYPE_CODE == "ART", GEAR_CODE := "HAND"]  #to confirm

# Data Package & Data Browser ####
SCI <- copy(NC_SCI)[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames <- colnames(SCI)
cl_cnames <- cnames[endsWith(cnames, "_CODE")]
cl_to_remove <- sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
SCI <- SCI[,(cl_to_remove) := NULL]
usethis::use_data(SCI, overwrite = TRUE, compress = "gzip")

## Raised dataset ####
RSD <- NC.raised()
RSD <- RSD[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames <- colnames(RSD)
cl_cnames <- cnames[endsWith(cnames, "_CODE")]
cl_to_remove <- sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
RSD <- RSD[,(cl_to_remove) := NULL]
usethis::use_data(RSD, overwrite = TRUE, compress = "gzip")

## Data quality dataset ####
DQA <- data.quality()
DQA <- DQA[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames <- colnames(DQA)
cl_cnames <- cnames[endsWith(cnames, "_CODE")]
cl_to_remove <- sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
DQA <- DQA[,(cl_to_remove) := NULL]
usethis::use_data(DQA, overwrite = TRUE, compress = "gzip")

LAST_UPDATE <- Sys.Date()

## Metadata for the data browser ####
METADATA <- list(
  RAW = list(
    DATA = nrow(RAW),
    QUALITY = nrow(DQA),
    LAST_UPDATE = LAST_UPDATE
  ),
  SCI = list(
    DATA = nrow(SCI),
    QUALITY = nrow(DQA),
    LAST_UPDATE = LAST_UPDATE
  ),
  RSD = list(
    DATA = nrow(RSD),
    QUALITY = nrow(DQA),
    LAST_UPDATE = LAST_UPDATE
  )
)

usethis::use_data(METADATA, overwrite = TRUE, compress = "gzip")

# NFI Online Query Panel ####

## Non factorised RC dataset ####
RAW_NF_NFI <- NC_RAW_NF[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI", "IUCN_STATUS_CODE", "IUCN_STATUS", "QUARTER") := NULL]
cnames <- colnames(RAW_NF_NFI)
cl_cnames <- cnames[endsWith(cnames, "_CODE")]
cl_to_remove <- sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)

RAW_NF_NFI <- RAW_NF_NFI[,(cl_to_remove) := NULL]

# Best scientific estimate dataset ####
SCI_NFI <- copy(NC_SCI)[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI", "IUCN_STATUS_CODE", "IUCN_STATUS", "QUARTER") := NULL]
cnames <- colnames(SCI_NFI)
cl_cnames <- cnames[endsWith(cnames, "_CODE")]
cl_to_remove <- sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)

SCI_NFI <- SCI_NFI[,(cl_to_remove) := NULL]

