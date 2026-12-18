# Datasets ####

## Prior to disaggregation ####
# RC_RAW <- RAW[, .(CATCH = sum(CATCH)), keyby = .(YEAR, FISHING_GROUND_CODE, FLEET_CODE, FISHERY_TYPE_CODE, FISHERY_GROUP_CODE, FISHERY_CODE, GEAR_CODE, SPECIES_CATEGORY_CODE, SPECIES_CODE, FATE_TYPE_CODE, FATE_CODE)]
#
# RC_RAW_NF <- RAW_NF[, .(CATCH = sum(CATCH)), keyby = .(YEAR, FISHING_GROUND_CODE, FLEET_CODE, FISHERY_TYPE_CODE, FISHERY_GROUP_CODE, FISHERY_CODE, GEAR_CODE, SPECIES_CATEGORY_CODE, SPECIES_CODE, FATE_TYPE_CODE, FATE_CODE)]
#
# ## Best scientific estimates ####
# RC_SCI <- SCI[, .(CATCH = sum(CATCH)), keyby = .(YEAR, FISHING_GROUND_CODE, FLEET_CODE, FISHERY_TYPE_CODE, FISHERY_GROUP_CODE, GEAR_CODE, SPECIES_CATEGORY_CODE, SPECIES_CODE, FATE_TYPE_CODE, FATE_CODE)]

# Function to export as CSV and zip
dataset_export <- function(DataSetStd, PathName, rmcsv = FALSE, includeCodeLists = TRUE){

#DataSetStd = only includes dimension codes

  # Export dataset
  dataset_csv <- paste0(PathName, ".csv")

  fwrite(DataSetStd[, -c("SPECIES_WP_CODE", "SPECIES_GROUP_CODE", "SPECIES_CATEGORY_CODE", "FISHERY_GROUP_CODE")], dataset_csv, sep = ",", sep2 = c("", "\"", ""), quote = "auto", encoding = "UTF-8", bom = TRUE, row.names = FALSE)

  files_to_zip <- dataset_csv

  # Export code lists
  if (includeCodeLists) {

    codeLists <- RCcodeListExtraction(DataSetStd)
    cl_dir <- paste0(PathName, "_codeLists")
    dir.create(cl_dir, recursive = TRUE, showWarnings = FALSE)

    cl_files <- character()

    for (nm in names(codeLists)) {

      cl_file <- file.path(cl_dir, paste0(nm, ".csv"))
      fwrite(codeLists[[nm]], cl_file, sep = ",", sep2 = c("", "\"", ""), quote = "auto", encoding = "UTF-8", bom = TRUE, row.names = FALSE)

      cl_files <- c(cl_files, cl_file)
    }

    files_to_zip <- c(files_to_zip, cl_files)
  }

  csvsizekb <- round(file.size(paste0(PathName, ".csv"))/1e3)

  zip::zip(zipfile = paste0(PathName, ".zip"),
           files = files_to_zip,
           include_directories = TRUE,
           mode = "cherry-pick")

  zipsizekb <- round(file.size(paste0(PathName, ".zip"))/1e3)

  if (rmcsv) {

    unlink(dataset_csv)

    if (includeCodeLists) {
      unlink(cl_dir, recursive = TRUE)
    }
  }
  return(list(csvFileSizeKB = csvsizekb, zipFileSizeKB = zipsizekb))
}

# Export the files ####
IDENTIFIER <- "IOTC-DATASETS"

datasetPath <- paste0("./outputs/datasets/", as.character(Sys.Date()))

if (!exists(datasetPath)) dir.create(path = datasetPath, showWarnings = FALSE)

RC_RAW_NF_FILES_SIZE <- dataset_export(RAW_NF_NFI, paste0(datasetPath, "/", IDENTIFIER, "-RC-RAW_NF-", min(RAW_NF_NFI$YEAR), "-", max(RAW_NF_NFI$YEAR)), rmcsv = TRUE, includeCodeLists = TRUE)

RC_SCI_FILES_SIZE <- dataset_export(SCI_NFI, paste0(datasetPath, "/", IDENTIFIER, "-RC-SCI-", min(SCI_NFI$YEAR), "-", max(SCI_NFI$YEAR)), rmcsv = TRUE, includeCodeLists = TRUE)

# RC_RAW_FILES_SIZE <- dataset_export(DataSet = RC_RAW, DataSetStd = paste0(datasetPath, "/", IDENTIFIER, "-RC-RAW-", min(RAW$YEAR), "-", max(RAW$YEAR)), rmcsv = TRUE, includeCodeLists = TRUE)
#
# RC_SCI_FILES_SIZE <- dataset_export(RC_SCI, paste0(datasetPath, "/", IDENTIFIER, "-RC-SCI-", min(SCI$YEAR), "-", max(SCI$YEAR)), rmcsv = TRUE)
