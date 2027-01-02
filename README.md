<h1 align="center">
  <img loading="lazy" src="readme-res/banner.png"/>
</h1>
<p align="center">ZenithROM은 국내판 삼성 갤럭시 기기를 위한 커스텀 펌웨어 프로젝트입니다.</p>

## ZenithROM이란 무엇인가요?
ZenithROM은 **국내판 삼성 갤럭시 기기를 위한 커스텀 펌웨어 프로젝트**로, 구형 디바이스에서도 최적화된 최신 One UI 경험을 제공하는 것을 목표로 합니다.

삼성의 최신 One UI를 기반으로 하며, **순정 소프트웨어의 안정성과 일체감을 유지하면서도 다양한 개선 사항, 최적화 및 추가 기능**을 제공합니다.

UN1CA 빌드 시스템을 사용하여 필요한 도구를 자동으로 빌드하고, 펌웨어를 다운로드 및 추출한 뒤, 필요한 패치와 모드를 적용해 플래싱 가능한 ZIP 파일을 생성합니다.

국내판 갤럭시 기기에 최적화된 환경과 매끄러운 최신 소프트웨어 경험을 제공하는 것이 본 프로젝트의 목표입니다.

프로젝트에 대한 모든 형태의 기여, 제안, 버그 보고 또는 기능 요청을 환영합니다!

## 기능

### 주요 기능
- 갤럭시 S24 One UI 9.0 펌웨어 기반
- 불필요한 시스템 서비스 및 블로트웨어 제거
- 순정 소프트웨어에 가깝고 최적화된 경험

### Galaxy AI 기능
- 통화 어시스트
- 글쓰기 어시스트
- 통역
- 노트 어시스트
- 텍스트 변환 어시스트
- 브라우징 어시스트
- 포토 어시스트
- 크리에이티브 스튜디오
- 마이 팬캠
- 오디오 지우개
- 날씨 배경화면
- Now brief
- Now nudge
- 헬스 어시스트

### 추가 기능
- 갤럭시 S26 배경화면, 사운드, 부팅 애니메이션 내장
- 플래그십 UI 효과 (하이엔드 애니메이션, 라이브 블러, AOD) 지원
- 플래그십 디스플레이 기능 (색상 최적화, 가변 주사율, 더 밝게) 지원
- 플래그십 이미지 기능 (사진 리마스터, AI 지우개, 이미지 클리퍼) 지원
- 삼성 녹스 애플리케이션 사용 가능 (삼성 월렛, 패스 제외)
- 카메라 셔터음 토글 지원
- Samsung DeX(무선) 지원

### 트윅
- 멀티 사용자 지원
- 모든 앱에서 듀얼 메신저 지원
- 커스텀 FlipFont 폰트 지원
- 야외 모드 지원
- "AI로 생성된 이미지" 워터마크 제거
- 4자리 PIN 자동 잠금 해제
- [BluetoothLibraryPatcher](https://github.com/3arthur6/BluetoothLibraryPatcher) 통합
- [KnoxPatch](https://github.com/salvogiangri/KnoxPatch) 통합
- 기타 CSC 트윅 적용 (Hiya, 상태 표시줄 네트워크 속도, AltZLife)

_\* USB-C DP 미지원 기기에서는 HDMI를 통한 DeX 사용이 불가능합니다._

## 라이선스
이 프로젝트는 [GNU 일반 공중 사용 허가서 v3.0](LICENSE) 라이선스를 따릅니다. 외부 종속성은 다음과 같은 라이선스 하에 배포됩니다:
- [android-tools](https://github.com/nmeum/android-tools) - [Apache License 2.0](https://github.com/nmeum/android-tools/blob/master/LICENSE)
- [apktool](https://github.com/iBotPeaches/Apktool) - [Apache License 2.0](https://github.com/iBotPeaches/Apktool/blob/master/LICENSE.md)
- [erofs-utils](https://github.com/sekaiacg/erofs-utils/) - 이중 라이선스 ([GPL-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/GPL-2.0), [Apache-2.0](https://github.com/sekaiacg/erofs-utils/blob/dev/LICENSES/Apache-2.0))
- [img2sdat](https://github.com/xpirt/img2sdat) - [MIT License](https://github.com/xpirt/img2sdat/blob/master/LICENSE)
- [platform_build](https://android.googlesource.com/platform/build/) (ext4_utils, f2fs_utils, signapk) - [Apache License 2.0](https://source.android.com/docs/setup/about/licenses)

---

## 크레딧
- **[salvogiangri](https://github.com/salvogiangri)** - 빌드 시스템 및 One UI 패치, 모드 제작 | UN1CA에서
- **[ExtremeXT](https://github.com/ExtremeXT)** - 32-bit 패치, Deknox 모드, S10 시리즈 패치 제작 | ExtremeROM에서
- **[emadhamid7](https://github.com/emadhamid7)** - Bixby 키 패치 제작 | UN1CA Unofficial에서
- **[Flopster101](https://github.com/Flopster101)** - S21 시리즈 FloppyKernel 제작
- **[GoRhanHee](https://github.com/GoRhanHee)** - S10 시리즈 벤더 패치, SPF 패치 일부, ExtremeKernel 제작 | UN1CA Unofficial에서
- **[xfwdrev](https://github.com/xfwdrev)** - S21 시리즈 패치 제작 | UN1CA에서
- **[Yacinegti-DZ](https://github.com/Yacinegti-DZ)** - engmode 패치 제작 | Project-Berkyt에서
- **aaronthetechie1** - S10 시리즈 얼굴 인식 패치 제작 | OneROM에서

### 원본 UN1CA 크레딧
A special thanks goes to the following for their invaluable contributions in no particular order:
- **[ShaDisNX255](https://github.com/ShaDisNX255)** for his help, time and for his [NcX ROM](https://github.com/ShaDisNX255/NcX_Stock) which inspired this project
- **[DavidArsene](https://github.com/DavidArsene)** for his help and time
- **[paulowesll](https://github.com/paulowesll)** for his help and support
- **[Simon1511](https://github.com/Simon1511)** for his support and some of the device-specific patches
- **[ananjaser1211](https://github.com/ananjaser1211)** for troubleshooting and his time
- **[Fede2782](https://github.com/Fede2782)** for his contributions and help with Exynos/MTK support
- **[iDrinkCoffee](https://github.com/iDrinkCoffee-TG)** and **[RisenID](https://github.com/RisenID)** for their support
- **[LineageOS Team](https://www.lineageos.org/)** for their original [OTA updater implementation](https://github.com/LineageOS/android_packages_apps_Updater)
- *All the UN1CA project forks, contributors, testers and users ❤️*
