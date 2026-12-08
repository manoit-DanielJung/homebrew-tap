cask "selora" do
  version "0.3.0-beta1"
  sha256 "4593e9e1d5700b047e20d7ba8ee7105ac9984e659db8d67c22667af11399daf2"

  # 기기 토큰이 등록된 맥만 받는다(업데이트 사이트 /releases/*). 토큰은 설치할 때만 환경 변수로 넘긴다:
  #   HOMEBREW_SELORA_TOKEN="$(security find-generic-password -s selora-update -w)" brew install --cask selora
  url "https://selora-update.intentcode.co.kr/releases/mac-#{version}/SELORA-#{version}.dmg",
      header: "Authorization: Bearer #{ENV.fetch("HOMEBREW_SELORA_TOKEN", "")}"
  name "SELORA"
  name "셀로라"
  desc "On-device Gemma 4 assistant for infrastructure code and your own source folders"
  homepage "https://selora-update.intentcode.co.kr/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "SELORA.app"

  zap trash: [
    "~/Library/Application Support/SELORA",
    "~/Library/Caches/com.intentcode.selora.mac",
    "~/Library/Preferences/com.intentcode.selora.mac.plist",
    "~/Library/Saved Application State/com.intentcode.selora.mac.savedState",
  ]

  caveats <<~EOS
    SELORA는 기기 토큰이 등록된 맥에서만 받을 수 있어요. 설치 · 업데이트는 토큰을 넘겨서 해요:
      HOMEBREW_SELORA_TOKEN="$(security find-generic-password -s selora-update -w)" brew upgrade --cask selora

    답할 모델(Gemma 4)은 앱에 들어 있지 않아요. 브랜드 페이지의 '새로 설치하기 · 모델 받기'로 받으면
    앱이 바로 찾아요: https://selora-update.intentcode.co.kr/#fresh
  EOS
end
