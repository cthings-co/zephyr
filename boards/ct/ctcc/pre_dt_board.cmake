# Copyright (c) 2022 Nordic Semiconductor
# SPDX-License-Identifier: Apache-2.0

if(BOARD_QUALIFIERS MATCHES "^nrf")
  # Suppress "unique_unit_address_if_enabled" to handle the following overlaps:
  # - power@40000000 & clock@40000000 & bprot@40000000
  # - acl@4001e000 & flash-controller@4001e000
  list(APPEND EXTRA_DTC_FLAGS "-Wno-unique_unit_address_if_enabled")
endif()

# MCUboot ships one serial recovery configuration per Nordic SoC. Use it for both connectors
# when building with MCUboot's stock configuration and no connector-specific fragment.
if(APPLICATION_CONFIG_DIR STREQUAL "${ZEPHYR_MCUBOOT_MODULE_DIR}/boot/zephyr" AND
   CONF_FILE STREQUAL "${APPLICATION_CONFIG_DIR}/prj.conf" AND
   BOARD_QUALIFIERS MATCHES "^(nrf52840|nrf9161)/(m2|mpcie)$")
  set(ctcc_recovery_conf "${APPLICATION_CONFIG_DIR}/boards/ctcc_${CMAKE_MATCH_1}.conf")
  if(EXISTS "${ctcc_recovery_conf}")
    list(PREPEND EXTRA_CONF_FILE "${ctcc_recovery_conf}")
  endif()
endif()
