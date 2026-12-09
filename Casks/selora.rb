cask "selora" do
  version "0.3.0-beta3"
  sha256 "78f5a96d6ad4821bb424cd373f9dbd1e2d6eb9fd2b784780b5abf6eaba821d62"

  # 기기 토큰이 등록된 맥만 받는다(업데이트 사이트 /releases/*). 토큰은 HOMEBREW_SELORA_TOKEN 이 있으면 그것을,
  # 없으면 설치 스크립트가 키체인에 넣어 둔 항목(selora-update)을 읽는다. 값은 다운로드 헤더에만 쓰고 남기지 않는다.
  token = ENV.fetch("HOMEBREW_SELORA_TOKEN") do
    ::Utils.popen_read("/usr/bin/security", "find-generic-password", "-s", "selora-update", "-w",
                       err: :close).chomp
  end
  url "https://selora-update.intentcode.co.kr/releases/mac-#{version}/SELORA-#{version}.dmg",
      header: "Authorization: Bearer #{token}"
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
    SELORA는 기기 토큰이 등록된 맥에서만 받을 수 있어요. brew가 키체인의 토큰(selora-update)을 찾아 써요:
      brew upgrade --cask selora
    키체인에 토큰이 없으면 HOMEBREW_SELORA_TOKEN 환경 변수로 넘겨요.

    답할 모델(Gemma 4)은 앱에 들어 있지 않아요. 브랜드 페이지의 '새로 설치하기 · 모델 받기'로 받으면
    앱이 바로 찾아요: https://selora-update.intentcode.co.kr/#fresh
  EOS
end
