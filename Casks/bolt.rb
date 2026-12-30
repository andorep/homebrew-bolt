cask "bolt" do
  version "2.0.1"
  sha256 "e6c704d71a25fd67ca6215140bf90b17feb9730cd2939d4a69a6e25e2ba0cbbb"

  url "https://github.com/andorep/homebrew-bolt/releases/download/v#{version}/Bolt-#{version}.dmg"
  name "Bolt"
  desc "Native macOS Bruno-compatible (.bru) API client"
  homepage "https://github.com/andorep/homebrew-bolt"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bolt.app"
  binary "#{appdir}/Bolt.app/Contents/Helpers/bolt-cli", target: "bolt-cli"

  zap trash: [
    "~/Library/Application Support/Bolt",
    "~/Library/Preferences/com.bolt.api.plist",
  ]

  caveats <<~EOS
    Bolt is ad-hoc signed (not Apple-notarized). If macOS Gatekeeper blocks it on first launch, run:
      xattr -dr com.apple.quarantine "#{appdir}/Bolt.app"
  EOS
end
