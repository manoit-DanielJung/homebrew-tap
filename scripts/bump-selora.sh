#!/bin/bash
# 새 SELORA 맥 앱을 내면 cask 의 version 과 sha256 을 바꾼다.
#   사용: scripts/bump-selora.sh <SELORA-X.Y.Z.dmg 경로>
# DMG 는 ODAI-PC Mac/scripts/release.sh 가 만든 Developer ID 서명·공증본이어야 하고,
# selora 저장소 chat/publish_mac.sh 로 mac-X.Y.Z 릴리스를 낸 뒤(업데이트 사이트 /releases/, 기기 토큰 필요) 머지한다.
set -euo pipefail
cd "$(dirname "$0")/.."

dmg="${1:?usage: $0 <SELORA-X.Y.Z.dmg>}"
version=$(basename "$dmg" | sed -nE 's/^SELORA-([0-9]+(\.[0-9]+)*(-[A-Za-z0-9.]+)?)\.dmg$/\1/p')
[ -n "$version" ] || { echo "✖ 파일 이름이 SELORA-X.Y.Z.dmg 형식이 아닙니다: $dmg"; exit 1; }
sha=$(shasum -a 256 "$dmg" | awk '{print $1}')

cask=Casks/selora.rb
sed -i '' -E "s/^  version \".*\"/  version \"$version\"/; s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$cask"
echo "✔ $cask → version $version, sha256 $sha"

url="https://selora-update.intentcode.co.kr/releases/mac-$version/SELORA-$version.dmg"
token=$(security find-generic-password -s selora-update -w 2>/dev/null || true)
if [ -z "$token" ]; then
  echo "⚠ 키체인에 기기 토큰이 없어 배포된 DMG 를 확인하지 못했습니다: $url"
elif remote=$(curl -fsSL -H "Authorization: Bearer $token" "$url" | shasum -a 256 | awk '{print $1}') && [ "$remote" = "$sha" ]; then
  echo "✔ 배포된 DMG 와 해시가 같습니다: $url"
else
  echo "⚠ $url 이 아직 없거나 해시가 다릅니다. 릴리스를 낸 뒤 cask 를 머지하세요."
fi
