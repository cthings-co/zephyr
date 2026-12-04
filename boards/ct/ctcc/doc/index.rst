.. zephyr:board:: ctcc

Overview
********

CTHINGS.CO Connectivity Cards provide wireless connectivity in mPCIe and M.2 form factors.
Select the target for your card from the table below. FC denotes the flow-control variant.

.. list-table::
   :header-rows: 1

   * - Card
     - mPCIe target
     - M.2 target
   * - nRF52840
     - ``ctcc/nrf52840/mpcie``
     - ``ctcc/nrf52840/m2``
   * - nRF9161
     - ``ctcc/nrf9161/mpcie``
     - ``ctcc/nrf9161/m2``
   * - MGM240P
     - ``ctcc/mgm240pa32vnn/mpcie``
     - ``ctcc/mgm240pa32vnn/m2``
   * - MGM240P FC
     - ``ctcc/mgm240pa32vnn/mpcie_fc``
     - ``ctcc/mgm240pa32vnn/m2_fc``

For nRF9151, use ``ctcc/nrf9151``. For non-secure TF-M applications, use ``ctcc/nrf9151/ns``,
``ctcc/nrf9161/mpcie/ns`` or ``ctcc/nrf9161/m2/ns``.

Existing applications can keep using ``ctcc/nrf52840``, ``ctcc/nrf9161`` and ``ctcc/nrf9161/ns``.
When switching to a connector-qualified target, use its full name with underscores for
board-specific configuration files, such as ``ctcc_nrf52840_mpcie.conf``.

.. figure:: img/ctcc_nrf52840_mpcie.webp
     :align: center
     :alt: CTCC nRF52840 mPCIe

     ctcc/nrf52840 mPCIe board

.. figure:: img/ctcc_nrf52840_m2.webp
     :align: center
     :alt: CTCC nRF52840 M.2

     ctcc/nrf52840 M.2 board

.. figure:: img/ctcc_nrf9161_mpcie.webp
     :align: center
     :alt: CTCC nRF9161 mPCIe

     ctcc/nrf9161 mPCIe board

See the `Connectivity Cards Website`_ for more information about the cards.

Hardware
********

* The nRF52840 card has an external 32.768 kHz oscillator.
* The nRF9151 and nRF9161 cards have 64 Mbit of external SPI NOR flash and a CP210x USB-to-UART
  bridge.
* All MGM240P variants use the Silicon Labs MGM240PA32VNN module with 1536 KiB of internal flash
  and 256 KiB of SRAM.

Supported Features
==================

.. zephyr:board-supported-hw::

Connector GPIOs
===============

Applications can use the ``ctcc_signals`` devicetree node to look up ``w-disable-gpios`` and
the optional ``coex1-gpios``, ``coex2-gpios`` and ``coex3-gpios`` properties.
Use :c:macro:`GPIO_DT_SPEC_GET_OR` for optional signals. Existing Nordic applications can
continue to enable ``ctcc_wdisable`` and read its ``gpios`` property.

Bluetooth controller
====================

All four MGM240P variants can run Bluetooth LE applications with the Silicon Labs controller.
Fetch the controller libraries before building.

.. code-block:: console

   west blobs fetch hal_silabs

Build the :zephyr:code-sample:`bluetooth_hci_uart` sample for either FC target.

.. zephyr-app-commands::
   :zephyr-app: samples/bluetooth/hci_uart
   :board: ctcc/mgm240pa32vnn/m2_fc
   :goals: build

Programming and Debugging
*************************

.. zephyr:board-supported-runners::

Use an external :ref:`debug probe <debug-probes>` to flash the card.
See :ref:`nordic_segger` for J-Link setup on the Nordic targets.

.. tabs::

   .. group-tab:: nRF52840

      Build :zephyr:code-sample:`usb-cdc-acm-console` and open the USB CDC ACM console.

      .. zephyr-app-commands::
         :zephyr-app: samples/subsys/usb/console
         :board: ctcc/nrf52840/mpcie
         :goals: build flash

   .. group-tab:: nRF9151 / nRF9161

      Build :zephyr:code-sample:`hello_world` and open the serial console at 115200 baud.
      Select ``ctcc/nrf9151`` for the nRF9151 card.

      .. zephyr-app-commands::
         :zephyr-app: samples/hello_world
         :board: ctcc/nrf9161/mpcie
         :goals: build flash

   .. group-tab:: MGM240P

      Build :zephyr:code-sample:`hello_world` and open the serial console at 115200 baud.

      .. zephyr-app-commands::
         :zephyr-app: samples/hello_world
         :board: ctcc/mgm240pa32vnn/mpcie
         :goals: build flash

On the nRF52840 card, enable the connector's ``PERST#`` reset signal by adding this
overlay to each image, including MCUboot if used.

.. code-block:: devicetree

   &uicr {
           gpio-as-nreset;
   };

The setting is stored in UICR and takes effect after a reset.

When porting an application from the out-of-tree MGM240P board, change the board target prefix
from ``mgm240p/`` to ``ctcc/``. Rename board-specific overlays and configuration fragments from
``mgm240p_mgm240pa32vnn_*`` to ``ctcc_mgm240pa32vnn_*``. For example, the mPCIe FC board symbol is
``CONFIG_BOARD_CTCC_MGM240PA32VNN_MPCIE_FC``.

MCUboot and firmware updates
============================

Use :ref:`sysbuild` to build the bootloader and signed application together. For example, the
following command builds :zephyr:code-sample:`hello_world` for the MGM240P M.2 FC card with
swap using offset.

.. zephyr-app-commands::
   :zephyr-app: samples/hello_world
   :board: ctcc/mgm240pa32vnn/m2_fc
   :west-args: --sysbuild
   :gen-args: -DSB_CONFIG_BOOTLOADER_MCUBOOT=y -DSB_CONFIG_MCUBOOT_MODE_SWAP_USING_OFFSET=y
   :goals: build flash

On both nRF52840 variants, the image slots are 468 KiB. When updating a card whose bootloader
expects the secondary slot at ``0x88000``, provision the bootloader and application together
so both use the new start address, ``0x87000``.

For updates over MCUmgr, see the :zephyr:code-sample:`smp-svr` sample. Configure your own
signing key for production images as described in :ref:`west-sign`.

.. _Connectivity Cards Website:
   https://cthings.co/products/connectivity-cards
