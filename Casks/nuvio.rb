cask "nuvio" do
  version "0.1.44-beta"

  on_arm do
    sha256 "b2b1481dfd2b413d9586e7b09799e15c167adefe62794cf31f6d40341a57040a"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-arm64-0.1.44-beta.dmg"
  end
  on_intel do
    sha256 "2dc99bdff8ce2669fa7ba8b8cf891ec619a76ef45861195ba3700357e979e680"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-x86_64-0.1.44-beta.dmg"
  end

  name "Nuvio"
  desc "Nuvio Desktop client"
  homepage "https://github.com/NuvioMedia/NuvioDesktop"

  livecheck do
    url :url
    strategy :github_releases
  end

  app "Nuvio.app"

  uninstall quit: "com.nuvio.media.desktop"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Nuvio.app"], must_succeed: false
  end
end
