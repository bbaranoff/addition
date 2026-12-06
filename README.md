# addition

`addition.sh`: the bench supplements that are not shipped in the ISO — the container
engine and the SS7 multi-operator, the operator image, OpenCL (deka), Claude Code, the
firmwares (gnuarm, Magnetite, TRX, Calypso, Fernvale, SIMCom), the SIM tools, the extras,
the release packages. Taken out of osmo-operator on 2026-12-06
(see `HISTORY-osmo-operator.txt`).

    sudo ./addition.sh            # the GTK window
    sudo ./addition.sh --help     # every option (--multi, --docker, --opencl, --claude, --firmwares, --all...)
    make install                  # the command `addition` in /usr/local/bin

It prints its role in yellow at start.

What it installs lives in the bench, osmo-operator (`tools/*-install.sh`, `services/`,
`launch/`, `data/`, `build.sh`): found through `OSMO_OPERATOR_ROOT`, else the neighbour
clone `../osmo-operator`, else `/opt/GSM/osmo-operator`. postmarketOS comes from the
`pmos` repository (`PMOS_ROOT`, default `/opt/GSM/pmos`).
