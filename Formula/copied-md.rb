class CopiedMd < Formula
  desc "Convert Markdown for the clipboard, terminal, and apps"
  homepage "https://github.com/0xdoublesharp/copied.md"
  url "https://github.com/0xdoublesharp/copied.md/releases/download/v2.0.0/copied-md-2.0.0-macos-arm64.tar.gz"
  sha256 "cbdbe5b9da36aa9ad495837b15bbd07e2946a6e7ddd642c0a78cb01b9fe1fca7"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "copied-md"
  end

  test do
    (testpath/"example.md").write("# Hello\n")
    output = shell_output("#{bin}/copied-md convert --to rich-text --json --file example.md")
    assert_equal "<h1>Hello</h1>", JSON.parse(output).dig("representations", "text/html")
  end
end
