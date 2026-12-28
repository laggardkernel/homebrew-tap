cask "beebeep" do
  version "6.0.3"
  sha256 :no_check

  url "https://downloads.sourceforge.net/project/beebeep/MacOSX/beebeep-#{version}-macos-universal.dmg"
  name "BeeBEEP"
  desc "Secure peer to peer office messenger"
  homepage "https://www.beebeep.net/"

  livecheck do
    url "https://sourceforge.net/projects/beebeep/rss?path=/MacOSX"
    strategy :page_match
    regex(/beebeep-(\d+(?:\.\d+)+)-.+?\.dmg/i)
  end

  auto_updates true
  depends_on macos: :sonoma

  app "BeeBEEP.app"

  caveats <<~EOS
    BeeBEEP 6 can import data from BeeBEEP 5.x on first launch without
    modifying the original data.
  EOS

  zap trash: [
    "~/Library/Application Support/BeeBEEP", # non-existing yet
    "~/Library/Application Support/MarcoMastroddiSW",
    "~/Library/Preferences/net.beebeep.plist",
    "~/Library/Preferences/net.beebeep.beebeep.plist",
    "~/Library/Saved Application State/net.beebeep.savedState",
    "~/Library/Saved Application State/net.beebeep.beebeep.savedState",
  ]
end
