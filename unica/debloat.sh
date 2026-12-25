# Copyright (c) 2025 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# ZenithROM 블로트웨어 제거 목록
# - 해당 파일이 포함된 파티션의 항목에 추가하세요. (<PARTITION>_DEBLOAT+="")
# - 항목 앞에 파티션 이름을 추가하지 마세요. (예: "/system/dpolicy_system" 대신 "dpolicy_system")
# - 항목 앞에 슬래시(/)를 추가하지 마세요. (예: "/dpolicy_system" 대신 "dpolicy_system")

# AppUpdateCenter
SYSTEM_DEBLOAT+="
system/etc/permissions/privapp-permissions-com.samsung.android.app.updatecenter.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.app.updatecenter.xml
system/priv-app/AppUpdateCenter
"

# BCService
SYSTEM_DEBLOAT+="
system/etc/permissions/privapp-permissions-com.sec.bcservice.xml
system/etc/sysconfig/preinstalled-packages-com.sec.bcservice.xml
system/priv-app/BCService
"

# Bluetooth Midi 서비스
SYSTEM_DEBLOAT+="
system/app/BluetoothMidiService
"

# CallLogBackup
SYSTEM_DEBLOAT+="
system/priv-app/CallLogBackup
"

# ChromeCustomizations
SYSTEM_DEBLOAT+="
system/app/ChromeCustomizations
"

# CpAgent
SYSTEM_DEBLOAT+="
system/etc/permissions/privapp-permissions-com.sec.cpagent.xml
system/priv-app/CpAgent
"

# eSIM
[[ "$TARGET_COMMON_SUPPORT_EMBEDDED_SIM" == "false" ]] && SYSTEM_DEBLOAT+="
system/etc/autoinstalls/autoinstalls-com.google.android.euicc.xml
system/etc/default-permissions/default-permissions-com.google.android.euicc.xml
system/etc/permissions/privapp-permissions-com.samsung.android.app.telephonyui.esimclient.xml
system/etc/permissions/privapp-permissions-com.samsung.android.app.esimkeystring.xml
system/etc/permissions/privapp-permissions-com.samsung.euicc.xml
system/etc/permissions/privapp-permissions-com.samsung.euicc.mep.xml
system/etc/permissions/privapp-permissions-google-euicc.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.app.telephonyui.esimclient.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.app.esimkeystring.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.euicc.xml
system/priv-app/EsimClient
system/priv-app/EsimKeyString
system/priv-app/EuiccGoogle
system/priv-app/EuiccService
"

# Fast
SYSTEM_DEBLOAT+="
system/app/Fast
"

# Google 앱
PRODUCT_DEBLOAT+="
app/BardShell
app/Chrome64
app/DuoStub
app/Gmail2
app/Maps
app/YouTube
priv-app/AndroidDeveloperVerifier
priv-app/FamilyLinkParentalControls
"

SYSTEM_DEBLOAT+="
system/app/GooglePrintRecommendationService
system/app/LiveTranscribe
system/app/PlayAutoInstallConfig
system/app/VoiceAccess
system/etc/sysconfig/preinstalled-packages-com.google.android.apps.accessibility.voiceaccess.xml
system/etc/sysconfig/feature-a11y-preload.xml
system/etc/sysconfig/feature-a11y-preload-voacc.xml
"

# HwModuleTest
SYSTEM_DEBLOAT+="
system/app/BluetoothAgent
system/app/DRParser
system/app/FactoryAirCommandManager
system/app/FactoryCameraFB
system/app/HMT
system/app/WlanTest
system/etc/permissions/privapp-permissions-com.samsung.android.providers.factory.xml
system/etc/permissions/privapp-permissions-com.sec.facatfunction.xml
system/etc/permissions/privapp-permissions-com.sem.factoryapp.xml
system/etc/sysconfig/preinstalled-packages-com.sec.android.app.bluetoothagent.xml
system/etc/sysconfig/preinstalled-packages-com.sec.facatfunction.xml
system/priv-app/FacAtFunction
system/priv-app/FactoryTestProvider
system/priv-app/SEMFactoryApp
"

# IMS 로깅
SYSTEM_DEBLOAT+="
system/etc/permissions/privapp-permissions-com.sec.imslogger.xml
system/etc/sysconfig/preinstalled-packages-com.sec.imslogger.xml
system/priv-app/ImsLogger
"

# SamsungPositioning
SYSTEM_DEBLOAT+="
system/etc/permissions/com.samsung.feature.samsungpositioning.xml
system/etc/permissions/privapp-permissions-com.samsung.android.samsungpositioning.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.samsungpositioning.xml
system/priv-app/SamsungPositioning
"

# Samsung Push Service
SYSTEM_DEBLOAT+="
system/etc/default-permissions/default-permissions-com.sec.spp.push.xml
system/etc/permissions/privapp-permissions-com.sec.spp.push.xml
system/etc/sysconfig/preinstalled-packages-com.sec.spp.push.xml
system/priv-app/SPPPushClient
"

# Silent 로깅
SYSTEM_DEBLOAT+="
system/app/SilentLog
"

# SIM 앱 다이얼로그
SYSTEM_DEBLOAT+="
system/app/SimAppDialog
"

# SmartFPSAdjuster
[ "$TARGET_LCD_CONFIG_HFR_MODE" -lt "1" ] && SYSTEM_DEBLOAT+="
system/priv-app/IntelligentDynamicFpsService
"

# Smart Tutor
SYSTEM_DEBLOAT+="
system/hidden/SmartTutor
"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_CONFIG_SMARTTUTOR_PACKAGES_NAME" --delete
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_COMMON_CONFIG_SMARTTUTOR_PACKAGES_PATH" --delete

# SVC Agent
SYSTEM_DEBLOAT+="
system/etc/permissions/privapp-permissions-com.samsung.android.svcagent.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.svcagent.xml
system/priv-app/SVCAgent
"

# TalkBack
SYSTEM_DEBLOAT+="
system/app/TalkBack
system/etc/permissions/privapp-permissions-com.samsung.android.accessibility.talkback.xml
system/etc/sysconfig/preinstalled-packages-com.google.android.marvin.talkback.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.accessibility.talkback.xml
system/etc/sysconfig/talkback_se.xml
system/priv-app/TalkBackSE
"

# Wi-Fi 가이드
SYSTEM_DEBLOAT+="
system/app/WifiGuider
system/etc/sysconfig/preinstalled-packages-com.samsung.android.net.wifi.wifiguider.xml
"

# Windows와 연결
# 공간을 절약하기 위해 stub 앱으로 교체
SYSTEM_DEBLOAT+="
system/priv-app/YourPhone_P1_5
"
ADD_TO_WORK_DIR "gta9pxxx" "system" "system/priv-app/YourPhone_Stub/YourPhone_Stub.apk" 0 0 644 "u:object_r:system_file:s0"

# ccinfo
SYSTEM_DEBLOAT+="
system/app/ccinfo
"

# 갤럭시 웨어러블
SYSTEM_DEBLOAT+="
system/app/GearManagerStub
"

# 기본 폰트
SYSTEM_DEBLOAT+="
system/app/SamsungOne
system/etc/sysconfig/preinstalled-packages-com.monotype.android.font.samsungone.xml
"

# 복구 모드 복원 스크립트
VENDOR_DEBLOAT+="
bin/install-recovery.sh
etc/init/vendor_flash_recovery.rc
recovery-from-boot.p
"

# 북마크 공급자
SYSTEM_DEBLOAT+="
system/app/BookmarkProvider
system/app/PartnerBookmarksProvider
"

# 보안 정책
SYSTEM_DEBLOAT+="
system/app/AASAservice
"

# 삼성 PROCA 인증 DB
SYSTEM_DEBLOAT+="
system/etc/proca.db
"

# 삼성 데이터 분석
SYSTEM_DEBLOAT+="
system/app/DsmsAPK
system/etc/permissions/privapp-permissions-com.samsung.android.dqagent.xml
system/etc/permissions/privapp-permissions-com.sec.android.diagmonagent.xml
system/etc/permissions/privapp-permissions-com.sec.android.soagent.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.dqagent.xml
system/etc/sysconfig/preinstalled-packages-com.sec.android.diagmonagent.xml
system/etc/sysconfig/preinstalled-packages-com.sec.android.soagent.xml
system/priv-app/DeviceQualityAgent38
system/priv-app/DiagMonAgent97
system/priv-app/SOAgent77
"
SET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_CONTEXTSERVICE_ENABLE_SURVEY_MODE" --delete

# 삼성 패스
SYSTEM_DEBLOAT+="
system/app/SamsungPassAutofill_v1
system/etc/init/samsung_pass_authenticator_service.rc
system/etc/permissions/authfw.xml
system/etc/permissions/privapp-permissions-com.samsung.android.authfw.xml
system/etc/permissions/privapp-permissions-com.samsung.android.samsungpass.xml
system/etc/permissions/signature-permissions-com.samsung.android.samsungpass.xml
system/etc/permissions/signature-permissions-com.samsung.android.samsungpassautofill.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.authfw.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.samsungpass.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.samsungpassautofill.xml
system/etc/sysconfig/samsungauthframework.xml
system/etc/sysconfig/samsungpassapp.xml
system/priv-app/AuthFramework
system/priv-app/SamsungPass
"

# 삼성 월렛
SYSTEM_DEBLOAT+="
system/etc/init/digitalkey_init_uwb_tss2.rc
system/etc/permissions/org.carconnectivity.android.digitalkey.rangingintent.xml
system/etc/permissions/org.carconnectivity.android.digitalkey.secureelement.xml
system/etc/permissions/org.carconnectivity.android.digitalkey.timesync.xml
system/etc/permissions/privapp-permissions-com.samsung.android.carkey.xml
system/etc/permissions/privapp-permissions-com.samsung.android.dcktimesync.xml
system/etc/permissions/privapp-permissions-com.samsung.android.dkey.xml
system/etc/permissions/signature-permissions-com.samsung.android.spay.xml
system/etc/sysconfig/digitalkey.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.dkey.xml
system/priv-app/DigitalKey
system/priv-app/SamsungCarKeyFw
"
SYSTEM_EXT_DEBLOAT+="
framework/org.carconnectivity.android.digitalkey.rangingintent.jar
framework/org.carconnectivity.android.digitalkey.secureelement.jar
"

# 삼성 키즈
SYSTEM_DEBLOAT+="
system/app/KidsHome_Installer
"

# 소프트웨어 업데이트
SYSTEM_DEBLOAT+="
system/etc/permissions/privapp-permissions-com.wssyncmldm.xml
system/etc/sysconfig/preinstalled-packages-com.wssyncmldm.xml
system/priv-app/FotaAgent
"

# 시스템 추적
SYSTEM_DEBLOAT+="
system/app/Traceur
"

# 애플리케이션 추천
SYSTEM_DEBLOAT+="
system/app/MAPSAgent
"

# 언어 팩
SYSTEM_DEBLOAT+="$(find "$WORK_DIR/system" -type d -name "*TTSVoice*" | sed "s|$WORK_DIR/system/||g")"

# 연락처 위젯
SYSTEM_DEBLOAT+="
system/app/EasymodeContactsWidget81
"

# 자녀 보호
SYSTEM_DEBLOAT+="
system/etc/permissions/signature-permissions-com.samsung.android.app.parentalcare.xml
system/etc/sysconfig/config-com.samsung.android.app.parentalcare.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.app.parentalcare.xml
system/app/ParentalCare
"

# 캐리어 앱
SYSTEM_DEBLOAT+="
system/app/CarrierDefaultApp
system/app/HpsAgreement_new
system/app/KTAuth_Stub
system/app/KTCustomerService
system/app/KTUsimManager
system/app/LGUMiniCustomerCenter
system/app/LGUplusTsmProxy
system/app/SKTMemberShip_new
system/app/SktUsimService
system/app/TWorld
system/etc/default-permissions/default-permissions-com.kt.ktauth.xml
system/etc/default-permissions/default-permissions-com.kt.olleh.servicemenu.xml
system/etc/default-permissions/default-permissions-com.kt.olleh.storefront.xml
system/etc/default-permissions/default-permissions-com.kt.serviceagent.xml
system/etc/default-permissions/default-permissions-com.ktshow.cs.xml
system/etc/default-permissions/default-permissions-com.lguplus.appstore.xml
system/etc/default-permissions/default-permissions-com.lguplus.lgugpsnwps.xml
system/etc/default-permissions/default-permissions-com.lguplus.tsmproxy.xml
system/etc/default-permissions/default-permissions-com.skt.skaf.OA00018282.xml
system/etc/default-permissions/default-permissions-com.skt.hps20client.xml
system/etc/default-permissions/default-permissions-com.skt.skaf.A000Z00040.xml
system/etc/omc-default-permissions
system/etc/permissions/privapp-permissions-com.kt.olleh.servicemenu.xml
system/etc/permissions/privapp-permissions-com.kt.olleh.storefront.xml 
system/etc/permissions/privapp-permissions-com.kt.serviceagent.xml
system/etc/permissions/privapp-permissions-com.lguplus.appstore.xml
system/etc/permissions/privapp-permissions-com.lguplus.lgugpsnwps.xml
system/etc/permissions/privapp-permissions-com.microsoft.appmanager.xml
system/etc/permissions/privapp-permissions-com.microsoft.skydrive.xml
system/etc/permissions/privapp-permissions-com.samsung.android.cidmanager.xml
system/etc/permissions/privapp-permissions-com.samsung.android.app.omcagent.xml
system/etc/permissions/privapp-permissions-com.skt.t_smart_charge.xml
system/etc/permissions/privapp-permissions-com.skt.hps20client.xml
system/etc/permissions/privapp-permissions-com.skt.prod.dialer.xml
system/etc/permissions/privapp-permissions-com.skt.skaf.A000Z00040.xml
system/etc/permissions/privapp-permissions-com.skt.skaf.OA00018282.xml
system/etc/permissions/privapp-permissions-com.skt.skaf.OA00199800.xml
system/etc/sysconfig/tworld.xml
system/etc/sysconfig/com.lguplus.appstore.xml
system/etc/sysconfig/com.lguplus.lgugpsnwps.xml
system/etc/sysconfig/hpsclient.xml
system/etc/sysconfig/ktonestore.xml
system/etc/sysconfig/ktserviceagent.xml
system/etc/sysconfig/ktservicemenu.xml
system/etc/sysconfig/ktservicemenu-hiddenapi-package-whitelist.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.cidmanager.xml
system/etc/sysconfig/preinstalled-packages-com.samsung.android.app.omcagent.xml
system/etc/sysconfig/sktmembership.xml
system/etc/sysconfig/sktonestore.xml
system/etc/sysconfig/smartpush.xml
system/etc/sysconfig/tphoneonepackage.xml
system/etc/sysconfig/tworld.xml
system/priv-app/CIDManager
system/priv-app/HPSClient
system/priv-app/KT114Provider2
system/priv-app/KTHiddenMenu
system/priv-app/KTOneStore
system/priv-app/KTServiceAgent
system/priv-app/KTServiceMenu
system/priv-app/LGUGPSnWPS
system/priv-app/LGUHiddenMenu
system/priv-app/LGUOZStore
system/priv-app/OMCAgent5
system/priv-app/OneStoreService
system/priv-app/SKTHiddenMenu
system/priv-app/SKTOneStore
system/priv-app/SmartPush_64
system/priv-app/SwiftkeyIme
system/priv-app/SwiftkeySetting
system/priv-app/TPhoneOnePackage
system/priv-app/TService
system/priv-app/UsimRegistrationKOR
"

# 충돌 감지
SYSTEM_DEBLOAT+="
system/app/MoccaMobile
"

# 메타 앱
SYSTEM_DEBLOAT+="
system/app/FBAppManager_NS
system/etc/default-permissions/default-permissions-meta.xml
system/etc/permissions/privapp-permissions-meta.xml
system/etc/sysconfig/meta-hiddenapi-package-allowlist.xml
system/priv-app/FBInstaller_NS
system/priv-app/FBServices
"
