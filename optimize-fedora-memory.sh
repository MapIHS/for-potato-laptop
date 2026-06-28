#!/usr/bin/env bash
set -euo pipefail

if [[ ${EUID} -ne 0 ]]; then
    echo "Jalankan dengan: sudo $0 [apply|undo]"
    exit 1
fi

action=${1:-apply}
units=(
    abrt-journal-core.service
    abrt-oops.service
    abrt-vmcore.service
    abrt-xorg.service
    abrtd.service
    ModemManager.service
    switcheroo-control.service
)

case "$action" in
    apply)
        for unit in "${units[@]}"; do
            systemctl disable --now "$unit" 2>/dev/null || true
        done
        echo "Optimasi sistem diterapkan."
        echo "ABRT, ModemManager, dan switcheroo-control dinonaktifkan."
        ;;
    undo)
        for unit in "${units[@]}"; do
            systemctl enable --now "$unit" 2>/dev/null || true
        done
        echo "Optimasi sistem dibatalkan."
        ;;
    *)
        echo "Pemakaian: sudo $0 [apply|undo]"
        exit 2
        ;;
esac
