RCcodeListExtraction <- function(dataset){

  code_lists <- list()

  if ("FISHING_GROUND_CODE" %in% names(dataset)) {
    code_lists$main_areas = LEGACY_MAIN_AREAS[CODE %in% unique(dataset$FISHING_GROUND_CODE), c("CODE", "NAME_EN", "NAME_FR")][order(CODE)]}

  if ("FLEET_CODE" %in% names(dataset)) {
    code_lists$fleets = LEGACY_FLEETS[CODE %in% unique(dataset$FLEET_CODE), c("CODE", "NAME_EN", "NAME_FR")][order(CODE)]}

  if ("FISHERY_TYPE_CODE" %in% names(dataset)) {
    code_lists$fishery_types = LEGACY_FISHERY_TYPES[CODE %in% unique(dataset$FISHERY_TYPE_CODE), -c("SORT")][order(CODE)]}

  if ("FISHERY_GROUP_CODE" %in% names(dataset)) {
    code_lists$fishery_groups = LEGACY_FISHERY_GROUPS[CODE %in% unique(dataset$FISHERY_GROUP_CODE), -c("SORT")][order(CODE)]}

  if ("FISHERY_CODE" %in% names(dataset)) {
    code_lists$fisheries = LEGACY_FISHERIES[CODE %in% unique(dataset$FISHERY_CODE), -c("SORT")][order(CODE)]}

  if ("GEAR_CODE" %in% names(dataset)) {
    code_lists$gears = LEGACY_GEARS[CODE %in% unique(dataset$GEAR_CODE), -c("GEAR_GROUP_CODE", "GEAR_GROUP_NAME_EN", "GEAR_GROUP_NAME_FR")][order(CODE)]}

  if ("GEAR_GROUP_CODE" %in% names(dataset)) {
    code_lists$gear_groups = unique(LEGACY_GEARS[CODE %in% unique(dataset$GEAR_CODE), .(CODE = GEAR_GROUP_CODE, NAME_EN = GEAR_GROUP_NAME_EN, NAME_FR = GEAR_GROUP_NAME_FR)])[order(CODE)]}

  if ("IUCN_STATUS_CODE" %in% names(dataset)) {
    code_lists$iucn_status = IUCN_STATUS[, -c("SORT")][order(CODE)]}

  if ("SPECIES_CODE" %in% names(dataset)) {
    code_lists$species = SPECIES[CODE %in% unique(dataset$SPECIES_CODE), .(CODE, NAME_EN, NAME_FR)][order(CODE)]}

  if ("CATCH_UNIT_CODE" %in% names(dataset)) {
    code_lists$catch_units = LEGACY_CATCH_UNITS[CODE %in% unique(dataset$CATCH_UNIT_CODE)][order(CODE)]}

  if ("CATCH_UNIT_CODE" %in% names(dataset)) {
    code_lists$fate_types = LEGACY_FATE_TYPES_IOTDB[CODE %in% unique(dataset$FATE_TYPE_CODE), -c("SORT")][order(CODE)]}

  if ("FATE_CODE" %in% names(dataset)) {
    code_lists$fates = LEGACY_FATES[CODE %in% unique(dataset$FATE_CODE), -c("DATASET_CODE")][order(CODE)]}

  # Grouping dimensions
  code_lists$species_wps = LEGACY_WORKING_PARTIES_IOTDB[, -c("SORT")][order(CODE)]
  code_lists$species_groups = SPECIES_GROUPS[order(CODE)]
  code_lists$species_categories = SPECIES_CATEGORIES[order(CODE)]
  code_lists$cpcs = LEGACY_CPCS

  ### Mappings ####
  code_lists$mapping_fleets_to_cpcs = LEGACY_FLEETS[, c("CODE", "CPC_CODE")][order(CODE)]
  code_lists$mapping_fisheries_to_fishery_groups = unique(dataset[, .(FISHERY_CODE, FISHERY_GROUP_CODE)][order(FISHERY_CODE)])
  code_lists$mapping_gears_to_gear_groups = LEGACY_GEARS[, .(GEAR_CODE = CODE, GEAR_GROUP_CODE)][order(GEAR_CODE)]
  code_lists$mapping_species_to_species_wps = unique(dataset[, .(SPECIES_CODE, SPECIES_WP_CODE)])[order(SPECIES_CODE)]
  code_lists$mapping_species_to_species_groups = unique(dataset[, .(SPECIES_CODE, SPECIES_GROUP_CODE)])[order(SPECIES_CODE)]
  code_lists$mapping_species_to_species_categories = unique(dataset[, .(SPECIES_CODE, SPECIES_CATEGORY_CODE)])[order(SPECIES_CODE)]

  return(code_lists)
}

#cl <- RCcodeListExtraction(dataset = RAW_NF)


