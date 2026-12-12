cask "selora" do
  version "0.3.0"
  sha256 "ebac43942b8d8e7b02680a87672734f3c3ee45f180a5420d158fb0b78377c9a1"

  # Public download host (no device token), the same notarized DMG as the brand site's 맥용 받기.
  url "https://selora-dl.intentcode.co.kr/desktop/releases/mac-v#{version}/SELORA-#{version}.dmg"
  name "SELORA"
  name "셀로라"
  desc "On-device Gemma 4 assistant for infrastructure code and your own source folders"
  homepage "https://selora.intentcode.co.kr/"

  livecheck do
    url "https://selora-dl.intentcode.co.kr/desktop/macos-arm64/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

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
    처음 열면 이 맥의 메모리에 맞는 모델(Gemma 4, 5~15GB)과 공개 지식베이스를 받을지 물어봐요.
    받은 모델은 ~/Library/Application Support/SELORA에 있어요("brew uninstall --zap"이면 함께 지워요).
    업데이트: brew upgrade --cask selora
  EOS
end
