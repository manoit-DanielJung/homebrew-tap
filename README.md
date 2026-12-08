# IntentCode Homebrew Tap

[IntentCode](https://intentcode.co.kr)가 만든 macOS 앱을 [Homebrew](https://brew.sh)로 설치하는 탭입니다.

## AppRemover

맥 앱을 남은 파일(설정·캐시·자동 실행 항목)까지 함께 정리하는 앱 — <https://appremover.intentcode.co.kr>

```sh
brew install --cask manoit-DanielJung/tap/appremover
```

업데이트와 삭제:

```sh
brew upgrade --cask appremover
brew uninstall --cask appremover          # 앱만 지우기
brew uninstall --cask --zap appremover    # 앱 설정 파일까지 지우기
```

설치한 뒤에는 **시스템 설정 › 개인정보 보호 및 보안**에서 AppRemover의 「전체 디스크 접근 권한」과 「앱 관리」를 켜 주세요.

## SELORA (셀로라)

기기 안에서 Gemma 4로 인프라 코드와 내 소스 폴더에 답하는 맥 앱 — <https://selora-update.intentcode.co.kr>

**기기 토큰이 등록된 맥에서만** 받을 수 있어요(업데이트 사이트의 「기기 연결하기」). 토큰은 키체인에서 읽어 설치할 때만 넘겨요:

```sh
brew trust --cask manoit-DanielJung/tap/selora   # 처음 한 번: Homebrew 7은 믿지 않은 탭을 읽지 않아요
HOMEBREW_SELORA_TOKEN="$(security find-generic-password -s selora-update -w)" brew install --cask manoit-DanielJung/tap/selora
HOMEBREW_SELORA_TOKEN="$(security find-generic-password -s selora-update -w)" brew upgrade --cask selora
brew uninstall --cask selora
```

답할 모델(Gemma 4)은 앱에 들어 있지 않아요. 사이트의 「새로 설치하기 · 모델 받기」로 받으면 앱이 바로 찾아요. 애플 실리콘 맥, macOS 15 이상.

새 버전: ODAI-PC `Mac/scripts/release.sh` → selora `chat/publish_mac.sh`(릴리스 `mac-X.Y.Z`) → 이 저장소에서 `scripts/bump-selora.sh <SELORA-X.Y.Z.dmg>` → PR.

## 새 버전 반영 (관리자용)

1. 앱 저장소의 `app-remover/release.sh`로 서명·공증된 `AppRemover-X.Y.Z.dmg`를 만들고, 사이트 버킷의 `download/`에 올립니다(appremover-site README의 「DMG 올리기」).
2. 이 저장소에서 `develop`으로부터 브랜치를 만들고 cask의 버전과 해시를 바꿉니다:

   ```sh
   scripts/bump-appremover.sh ~/path/to/AppRemover-X.Y.Z.dmg
   ```

   스크립트는 배포된 DMG의 해시가 같은지도 확인합니다.
3. `develop`으로 PR(squash) → `develop` → `main` PR(merge commit). 사용자는 `main`의 cask를 받습니다.

## 브랜치 규칙

`main`/`develop` 직접 push 금지(ruleset), PR + 필수 검사 `cask`(`brew style`).
