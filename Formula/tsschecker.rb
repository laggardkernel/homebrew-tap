class Tsschecker < Formula
  desc "Powerfull tool to check tss signing status of various devices and firmwares"
  homepage "https://github.com/tihmstar/tsschecker"
  version "347"
  license "LGPL-3.0"

  os_name = OS.mac? ? "macos" : "ubuntu"
  url "https://github.com/tihmstar/tsschecker/releases/download/#{version}/buildroot_#{os_name}-latest.zip"

  depends_on "openssl"

  def install
    bin.install Dir.glob("buildroot_*/usr/local/bin/tsschecker")[0] => "tsschecker"
    prefix.install_metafiles
  end

  test do
    system bin/"tsschecker", "--help"
  end
end
