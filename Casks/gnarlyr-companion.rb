cask "gnarlyr-companion" do
  version "1.0.0-beta.5"
  sha256 "4279c803c6edd16fa35ff4801640a9dca201ae7ff59a17da480cf976eae92c06"

  url "https://github.com/0xdoublesharp/gnarlyr/releases/download/desktop-v#{version}/gnarlyr-desktop-macos-arm64.dmg"
  name "Gnarlyr Companion"
  desc "Desktop companion for Gnarlyr firmware on the full-size SNOWSKY ECHO"
  homepage "https://gnarlyr.com/companion.html"

  livecheck do
    url "https://github.com/0xdoublesharp/gnarlyr/releases"
    regex(/^desktop-v(\d+(?:\.\d+){2}(?:-[a-z0-9.-]+)?)$/i)
    strategy :github_releases do |releases, regex|
      releases.filter_map do |release|
        next if release["draft"]
        next unless release["assets"].any? { |asset| asset["name"] == "gnarlyr-desktop-macos-arm64.dmg" }

        release["tag_name"]&.match(regex)&.[](1)
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Gnarlyr Companion.app"

  zap trash: [
    "~/Library/Application Support/Gnarlyr Companion",
    "~/Library/Preferences/com.doublesharp.gnarlyr.plist",
  ]

  caveats <<~EOS
    Gnarlyr Companion beta builds are ad hoc signed. If macOS blocks the app,
    open System Settings → Privacy & Security and choose Open Anyway if offered.
    You can also clear quarantine for this app after installation:

      sudo xattr -dr com.apple.quarantine "#{appdir}/Gnarlyr Companion.app"
  EOS
end
