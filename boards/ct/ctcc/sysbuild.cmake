# SPDX-FileCopyrightText: Copyright (c) 2026 CTHINGS.CO
# SPDX-License-Identifier: Apache-2.0

# MCUboot runs in the secure domain of the same card as the non-secure application.
if(TARGET mcuboot AND BOARD_QUALIFIERS MATCHES "^(.+)/ns$")
  set_property(TARGET mcuboot PROPERTY BOARD "${BOARD}/${CMAKE_MATCH_1}")
endif()
