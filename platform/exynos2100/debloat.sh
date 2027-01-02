# Copyright (c) 2025 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# 삼성 Exynos 2100 (exynos2100)에 대한 블로트웨어 제거 목록
# - 해당 파일이 포함된 파티션의 항목에 추가하세요. (<PARTITION>_DEBLOAT+="")
# - 항목 앞에 파티션 이름을 추가하지 마세요. (예: "/system/dpolicy_system" 대신 "dpolicy_system")
# - 항목 앞에 슬래시(/)를 추가하지 마세요. (예: "/dpolicy_system" 대신 "dpolicy_system")

# Overlays
SYSTEM_DEBLOAT+="
system/app/WifiRROverlayAppLls
"
PRODUCT_DEBLOAT+="
overlay/SoftapOverlayQC
"

# DevGPUDriver
SYSTEM_DEBLOAT+="
system/priv-app/DevGPUDriver-EX2400
"

# GameDriver
SYSTEM_DEBLOAT+="
system/priv-app/GameDriver-EX2400
"
