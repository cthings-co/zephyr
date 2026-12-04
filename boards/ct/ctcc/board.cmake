# SPDX-License-Identifier: Apache-2.0

if(CONFIG_SOC_FAMILY_NORDIC_NRF)
  if(CONFIG_SOC_NRF52840_QIAA)
    board_runner_args(jlink "--device=nRF52840_xxAA" "--speed=4000")
  elseif(CONFIG_SOC_NRF9161_LACA)
    board_runner_args(jlink "--device=nRF9161_xxCA" "--speed=4000")
  elseif(CONFIG_SOC_NRF9151_LACA)
    board_runner_args(jlink "--device=nRF9151_xxCA" "--speed=4000")
  endif()

  if(CONFIG_TFM_FLASH_MERGED_BINARY)
    set_property(TARGET runners_yaml_props_target PROPERTY hex_file tfm_merged.hex)
  endif()

  board_runner_args(nrfjprog "--softreset")
  board_runner_args(pyocd "--target=${CONFIG_SOC}" "--frequency=4000000")
  include(${ZEPHYR_BASE}/boards/common/nrfutil.board.cmake)
  include(${ZEPHYR_BASE}/boards/common/nrfjprog.board.cmake)
  include(${ZEPHYR_BASE}/boards/common/jlink.board.cmake)
  include(${ZEPHYR_BASE}/boards/common/pyocd.board.cmake)
elseif(CONFIG_SOC_MGM240PA32VNN)
  board_runner_args(jlink "--device=EFR32MG24BxxxF1536")
  include(${ZEPHYR_BASE}/boards/common/jlink.board.cmake)

  board_runner_args(silabs_commander "--device=EFR32MG24B210F1536IM48")
  include(${ZEPHYR_BASE}/boards/common/silabs_commander.board.cmake)
endif()
