cask "nuvio" do
  version "0.1.45-beta"

  on_arm do
    sha256 "6348276e2c3e82c3c893469f8aa75342cbd0845e26829f22694996003dc30226"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-arm64-0.1.45-beta.dmg"
  end
  on_intel do
    sha256 "abe8ee0f0b33ef693b2743758cbdd7d3c1345e4dba33836d3c7d06a77e5c9858"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-x86_64-0.1.45-beta.dmg"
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
