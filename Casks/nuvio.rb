cask "nuvio" do
  version "0.1.40-alpha"

  on_arm do
    sha256 "d0908813bea8fd1860865760428dbc8b7c88acb1e4636a7322f08f48fe3764e0"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-arm64-0.1.40-alpha.dmg"
  end
  on_intel do
    sha256 "3ac2dd50d55dffe942ed81d9e61ecc5f5abcdb16ddfd30b2a495df2a28248a1b"

    url "https://github.com/NuvioMedia/NuvioDesktop/releases/download/#{version}/Nuvio-macOS-x86_64-0.1.40-alpha.dmg"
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
