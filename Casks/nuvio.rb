cask "nuvio" do
  version "0.1.41-alpha"

  on_arm do
    sha256 "df500cfef1e22311ac2e4550c1ced3d46d85c3b2e8744f3deed5e79fec7cdb11"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-arm64-0.1.41-alpha.dmg"
  end
  on_intel do
    sha256 "cc1c7c6a18654897046c25b7d5fcccd3528a7f8c90c4d6fc5044a3d4bb74e14b"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-x86_64-0.1.41-alpha.dmg"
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
