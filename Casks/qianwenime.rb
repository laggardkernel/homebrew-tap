cask "qianwenime" do
  version "1.3.10.76,37317,3362953"
  sha256 :no_check

  url "https://umcdn.qianwen.com/download/#{version.csv.second}/qwenimemac/pcqwenime@homepage_official/QwenimeMac_V#{version.csv.first}_mac_pf8002_(zh-cn)_release_(Build#{version.csv.third}).dmg"
  name "Qianwen Input Method"
  name "千问输入法"
  desc "Chinese input method with voice input and AI assistance"
  homepage "https://ime.qianwen.com/"

  livecheck do
    url "https://download.qianwen.com/pcdownload/qwenimemac?ch=pcqwenime@homepage_official&platform=mac"
    regex(%r{/download/(\d+)/qwenimemac/[^/]+/QwenimeMac[._-]V?(\d+(?:\.\d+)+)[^/]*?\(Build(\d+)\)\.dmg}i)
    strategy :json do |json, regex|
      match = json.dig("data", "url")&.match(regex)
      next unless match

      "#{match[2]},#{match[1]},#{match[3]}"
    end
  end

  auto_updates true
  depends_on macos: :ventura

  installer manual: "千问输入法.app"

  uninstall quit:   [
              "com.qianwen.inputmethod.desktopime",
              "com.qianwen.inputmethod.desktopime.service",
            ],
            delete: "/Library/Input Methods/QianwenIME.app"

  zap trash: [
    "~/Library/Application Support/QianwenIME",
    "~/Library/Caches/com.qianwen.inputmethod.desktopime",
    "~/Library/Caches/com.qianwen.inputmethod.desktopime.installer",
    "~/Library/Caches/com.qianwen.inputmethod.desktopime.service",
    "~/Library/HTTPStorages/com.qianwen.inputmethod.desktopime",
    "~/Library/HTTPStorages/com.qianwen.inputmethod.desktopime.installer",
    "~/Library/HTTPStorages/com.qianwen.inputmethod.desktopime.service",
    "~/Library/Preferences/com.qianwen.inputmethod.desktopime.plist",
    "~/Library/Preferences/com.qianwen.inputmethod.desktopime.service.plist",
  ]

  caveats <<~EOS
    Run the installer to install QianwenIME:
      open "#{staged_path}/千问输入法.app"
  EOS
end
