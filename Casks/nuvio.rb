cask "nuvio" do
  version "0.1.39-alpha"

  on_arm do
    sha256 "a0d5e03d99b986eaa6fe2c8b195654d52ace592f0ff10e56eeedde11e986a377"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-arm64-0.1.39-alpha.dmg"
  end
  on_intel do
    sha256 "0bd769b414af863da789c9a778ae2517eef18d554c680d136f39ea6495caa6ed"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-x86_64-0.1.39-alpha.dmg"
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
