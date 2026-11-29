cask "copied-md-desktop" do
  version "2.0.0"
  sha256 "ec5c563ba337b3b5712e85df6829ce80b2c679a400e9ab79748a91fb9de9a63a"

  url "https://github.com/0xdoublesharp/copied.md/releases/download/v#{version}/copied.md-#{version}-macos-arm64.app.zip"
  name "copied.md"
  desc "Menu bar app for copying Markdown in the format your destination accepts"
  homepage "https://github.com/0xdoublesharp/copied.md"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |releases, regex|
      releases.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next unless match
        next unless release["assets"].any? { |asset| asset["name"] == "copied.md-#{match[1]}-macos-arm64.app.zip" }

        match[1]
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "copied.md.app"

  caveats <<~EOS
    copied.md requires macOS 13.5 or later.
    This build is ad hoc signed. If macOS blocks the app, open
    System Settings → Privacy & Security and choose Open Anyway if offered.
  EOS
end
