cask "copied-md-desktop" do
  version "2.1.0"
  sha256 "94629d8a32fb14a9c1f092cc04a7d9925facb9453528d66e068f89ce2c848c77"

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
