cask "nuvio" do
  version "0.1.42-alpha"

  on_arm do
    sha256 "f8fc3e684bcc2c2fb03228b21bf7970143a50f80c9fd1df5ea90264b1508e85f"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-arm64-0.1.42-alpha.dmg"
  end
  on_intel do
    sha256 "ee8e51fea11b9dd6d6f1ce51577452530817bfa84af28aadba6678bbecce778d"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-x86_64-0.1.42-alpha.dmg"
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
