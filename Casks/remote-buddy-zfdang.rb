cask "remote-buddy-zfdang" do
  arch arm: "arm64", intel: "intel"

  version "26-12-14.1171"
  sha256 :no_check

  url "https://github.com/zfdang/remote-buddy/releases/download/v#{version}/Remote_Buddy_v#{version}_macOS_#{arch}.pkg"
  name "Remote Buddy"
  desc "Turn a remote control into a voice-input button and shortcut controller"
  homepage "https://remote.zfdang.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:-\d+)+\.\d+)$/i)
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "remote-buddy"
  depends_on macos: :sonoma

  pkg "Remote_Buddy_v#{version}_macOS_#{arch}.pkg"

  uninstall quit:    "com.zfdang.remote-buddy",
            pkgutil: [
              "com.zfdang.remote-buddy.installer",
              "com.zfdang.remote-buddy.mic.installer",
            ]

  zap script: {
        executable:   "/bin/sh",
        args:         [
          "-c",
          "if [ -e /Library/Audio/Plug-Ins/HAL/RemoteBuddyMic.driver ]; then " \
          "/bin/rm -rf /Library/Audio/Plug-Ins/HAL/RemoteBuddyMic.driver && /usr/bin/killall coreaudiod; fi",
        ],
        sudo:         true,
        must_succeed: false,
      },
      trash:  [
        "~/Library/Application Support/RemoteBuddy",
        "~/Library/Caches/com.zfdang.remote-buddy",
        "~/Library/HTTPStorages/com.zfdang.remote-buddy",
        "~/Library/Logs/RemoteBuddy",
        "~/Library/Preferences/com.zfdang.remote-buddy.plist",
        "~/Library/Saved Application State/com.zfdang.remote-buddy.savedState",
      ]
end
