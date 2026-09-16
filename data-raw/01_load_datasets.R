library(iotc.base.common.data)

# Factorised raw RC dataset ####
RAW = NC.raw()
RAW = RAW[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames = colnames(RAW)
cl_cnames = cnames[endsWith(cnames, "_CODE")]
cl_to_remove = sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
RAW = RAW[,(cl_to_remove) := NULL]
usethis::use_data(RAW, overwrite = TRUE, compress = "gzip")

# Non factorised RC dataset ####
RAW_NF = NC.raw(factorize_results = FALSE)
RAW_NF = RAW_NF[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames = colnames(RAW_NF)
cl_cnames = cnames[endsWith(cnames, "_CODE")]
cl_to_remove = sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
RAW_NF = RAW_NF[,(cl_to_remove) := NULL]
usethis::use_data(RAW_NF, overwrite = TRUE, compress = "gzip")

# Best scientific estimate dataset ####
SCI = NC.est()
SCI = SCI[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames = colnames(SCI)
cl_cnames = cnames[endsWith(cnames, "_CODE")]
cl_to_remove = sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
SCI = SCI[,(cl_to_remove) := NULL]
usethis::use_data(SCI, overwrite = TRUE, compress = "gzip")

# Raised dataset ####
RSD = NC.raised()
RSD = RSD[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames = colnames(RSD)
cl_cnames = cnames[endsWith(cnames, "_CODE")]
cl_to_remove = sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
RSD = RSD[,(cl_to_remove) := NULL]
usethis::use_data(RSD, overwrite  = TRUE, compress = "gzip")

# Data quality dataset ####
DQA = data.quality()
DQA = DQA[, c("SPECIES_SCIENTIFIC", "SPECIES_FAMILY", "SPECIES_ORDER", "IS_IOTC_SPECIES", "IS_SPECIES_AGGREGATE", "IS_SSI") := NULL]
cnames = colnames(DQA)
cl_cnames = cnames[endsWith(cnames, "_CODE")]
cl_to_remove = sapply(cl_cnames, function(x){unlist(strsplit(x,"_CODE"))[1]}, USE.NAMES = F)
DQA = DQA[,(cl_to_remove) := NULL]
usethis::use_data(DQA, overwrite    = TRUE, compress = "gzip")

LAST_UPDATE = Sys.Date()

METADATA = list(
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
