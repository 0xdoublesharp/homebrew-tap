cask "gnarlyr-companion@preview" do
  version "39.1"
  sha256 "c616157ad620d2823f5c0a6b4ec1722be99e640da6c5e65c72b2dc1c9c0aafc4"

  url "https://github.com/0xdoublesharp/homebrew-tap/releases/download/gnarlyr-companion-preview-39.1/gnarlyr-desktop-macos-arm64.dmg"
  name "Gnarlyr Companion Preview"
  desc "Preview build of the desktop companion for Gnarlyr firmware"
  homepage "https://gnarlyr.com/companion.html"

  conflicts_with cask: "gnarlyr-companion"
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Gnarlyr Companion.app"

  caveats <<~EOS
    Preview builds share the regular app's settings and are ad hoc signed.
    If macOS blocks the app, open System Settings → Privacy & Security
    and choose Open Anyway if offered.
  EOS
end
