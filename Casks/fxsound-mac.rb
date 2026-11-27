cask "fxsound-mac" do
  version "0.1.5"
  sha256 "998db839d2fe947a36b96547bc4630e39889e955c6c7043771cf973e3c676a91"

  url "https://github.com/thanhpham1108/fxsound-macos-port/releases/download/v#{version}/FxSound-Mac-#{version}-arm64.zip"
  name "FxSound Mac"
  desc "System audio enhancement app based on FxSound"
  homepage "https://github.com/thanhpham1108/fxsound-macos-port"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "FxSound Mac.app"

  uninstall quit: "dev.fxsound.port.app"

  zap trash: [
    "~/Library/Preferences/dev.fxsound.port.app.plist",
    "~/Library/Saved Application State/dev.fxsound.port.app.savedState",
  ]

  caveats <<~EOS
    This development preview is ad hoc signed and is not Apple-notarized.
    If macOS blocks the first launch, try opening the app once, then go to
    System Settings > Privacy & Security and choose Open Anyway.

    FxSound Mac requires System Audio Recording permission to process audio
    from other applications.
  EOS
end
