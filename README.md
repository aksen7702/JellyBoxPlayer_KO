<div align="center">

<img src="./docs/logo.png" width="120" alt="JellyBox 로고">

# JellyBox Player KO (`v2.13.3+270` 기반)

**한국어 UI · 유튜브 오디오 전용 재생 · 서버 없는 게스트 모드를 지원하는 Jellyfin / Emby / Navidrome 음악 플레이어**

[![Works with Jellyfin](https://img.shields.io/badge/Jellyfin-00A4DC?logo=jellyfin&logoColor=white)](https://jellyfin.org)
[![Works with Emby](https://img.shields.io/badge/Emby-52B54B?logo=emby&logoColor=white)](https://emby.media)
[![Works with Navidrome](https://img.shields.io/badge/Navidrome-1F2A44?logoColor=white)](https://www.navidrome.org)
[![License: AGPL v3](https://img.shields.io/badge/license-AGPL--3.0-blue)](./LICENSE)

[원본 프로젝트 (avdept/JellyBoxPlayer)](https://github.com/avdept/JellyBoxPlayer) · [주요 변경 사항](#jellybox-player-ko-추가-기능) · [지원 기능](#주요-기능) · [빌드 및 개발](#빌드-및-개발)

<img src="./docs/screenshots/desktop-and-mobile.webp" width="100%" alt="JellyBox 데스크톱 및 모바일 화면">

</div>

---

**JellyBox Player KO**는 [avdept/JellyBoxPlayer](https://github.com/avdept/JellyBoxPlayer) (`2.13.3+270`)를 기반으로 **전체 한글화**, **유튜브 재생목록 오디오 전용 스트리밍**, **서버 없이 바로 사용하는 게스트 모드**, 그리고 **안드로이드 오토 유튜브 재생 지원**을 추가한 커스텀 버전입니다.

기존과 동일하게 [Jellyfin](https://jellyfin.org), [Emby](https://emby.media), [Navidrome](https://www.navidrome.org) (및 OpenSubsonic 호환 서버)에 연결해 사용할 수 있으며, **개인 음악 서버가 없어도 유튜브 재생목록/영상 URL만으로 오디오 전용 재생이 가능합니다.**

## JellyBox Player KO 추가 기능

- **앱 전체 한국어 지원 (`intl`)**
  - `lib/l10n/intl_ko.arb` · `intl_en.arb`(319개 키) 기반으로 UI 및 안드로이드 오토 문구 전체 한글화
  - 기본 언어 한국어(`ko`) 적용 및 **설정 → 화면 → 언어**에서 `한국어` / `English` 전환 지원
- **유튜브 오디오 전용 재생 (`youtube_explode_dart`)**
  - 유튜브 재생목록 URL(`youtube.com/playlist?list=...`) 및 단일 영상 URL(`youtu.be/...`, `watch?v=...`)을 입력해 **영상 없이 최고 음질 오디오 스트림만 추출·재생**
  - 재생목록 로컬 저장, 전체 재생, 셔플 재생, 새로고침 및 삭제 지원
- **서버 없는 게스트 모드**
  - 로그인 화면에서 **서버 없이 시작하기 (유튜브 전용)** 선택 시 Jellyfin/Navidrome 서버 연결 없이도 바로 유튜브 오디오 재생목록 이용 가능
- **안드로이드 오토(Android Auto) 유튜브 연동**
  - 저장된 유튜브 재생목록을 안드로이드 오토 루트 메뉴(`유튜브`)에서 탐색하고 차량 화면에서 바로 오디오 전용으로 재생 가능 (서버 미로그인 상태에서도 동작)

> [!NOTE]
> Play 스토어가 아닌 직접 빌드(APK)로 설치한 경우, 안드로이드 오토 차량 목록에 앱이 표시되도록 스마트폰의 **Android Auto 설정 → '버전' 7회 탭(개발자 모드 활성화) → 개발자 설정 → '알 수 없는 출처' 허용**을 활성화해야 합니다.

## 주요 기능

**라이브러리 및 탐색**
- Jellyfin, Emby, Navidrome(Subsonic API) 멀티 서버 연결 및 계정 전환
- Jellyfin Quick Connect 지원 (비밀번호 입력 없이 간편 로그인)
- 앨범, 아티스트, 장르, 재생목록, 곡, 즐겨찾기, 스마트 재생목록 탐색 및 통합 검색
- 유튜브 재생목록/동영상 오디오 전용 재생

**재생 및 차량/기기 연동**
- **Android Auto** 및 **Apple CarPlay** 지원
- 재생 대기열 및 마지막 재생 위치 기억
- 실시간 싱크 가사(Time-synced lyrics) 및 LRCLIB 연동
- 앨범 커버 색상 기반 동적 테마 및 스튜디오 모드
- DLNA / UPnP · Chromecast · AirPlay 출력 지원
- ListenBrainz 및 Last.fm 스크로블링 지원
- 오프라인 다운로드 및 캐싱

## 빌드 및 개발

**사전 요구 사항**: [Flutter](https://docs.flutter.dev/get-started/install) (Dart SDK `>= 3.8.0`) 및 대상 플랫폼 빌드 도구(Android Studio / Xcode / Linux 데스크톱 패키지 등)

```bash
git clone https://github.com/aksen7702/JellyBoxPlayer_KO.git
cd JellyBoxPlayer_KO

flutter pub get
python3 tool/generate_l10n.py                               # intl_en.arb / intl_ko.arb 다국어 코드 생성
dart run build_runner build --delete-conflicting-outputs    # freezed, json_serializable, retrofit 코드 생성
flutter run                                                 # 대상 기기 선택 후 실행
```

테스트 및 정적 분석 실행:

```bash
flutter test test/core/youtube/youtube_service_test.dart test/core/android_auto/
flutter analyze --no-pub lib/
```

Android 릴리즈 APK 빌드:

```bash
flutter build apk --release
```

## 라이선스

[GNU AGPL-3.0](./LICENSE) — 원본 프로젝트 © ProdigyTech Inc. ([avdept/JellyBoxPlayer](https://github.com/avdept/JellyBoxPlayer))
