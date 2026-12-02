#!/bin/bash

CONFIGS=(
  "CONFIG_NET_ACT_CT=m"
  "CONFIG_NET_ACT_CTINFO=m"
  # rinscr3003: Add MHI WWAN modules
  "CONFIG_WWAN=y"
  "CONFIG_MHI_BUS=y"
  "CONFIG_MHI_BUS_PCI_GENERIC=y"
  "CONFIG_MHI_NET=y"
  "CONFIG_MHI_WWAN_CTRL=y"
)

source .current_config.mk
KCFG=kernel/arch/arm64/configs/$(awk '{print $1}' <<< "$TARGET_KERNEL_CONFIG")

for CFG in "${CONFIGS[@]}"; do
  KEY=${CFG%%=*}
  if grep -q "^#\?${KEY}=" "${KCFG}"; then
    sed -i "s@^#\?${KEY}=.*@${CFG}@g" "${KCFG}"
  else
    echo "$CFG" >> "${KCFG}"
  fi
done
