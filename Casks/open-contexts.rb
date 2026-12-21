cask "open-contexts" do
  version "0.9.0"
  sha256 :no_check

  url "https://github.com/zshnb/open-contexts/releases/download/v#{version}/OpenContexts-#{version}-universal.dmg"
  name "Open Contexts"
  desc "Window switcher and app bar"
  homepage "https://github.com/zshnb/open-contexts"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "OpenContexts.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpenContexts.app"],
        must_succeed: false, print_stderr: false
  end

  uninstall quit: "local.opencontexts.app"

  zap trash: [
    "~/Library/Application Support/local.opencontexts.app",
    "~/Library/Caches/local.opencontexts.app",
    "~/Library/Preferences/local.opencontexts.app.plist",
    "~/Library/Saved Application State/local.opencontexts.app.savedState",
  ]
end
