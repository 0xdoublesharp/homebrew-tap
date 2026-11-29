class Doublcov < Formula
  desc "Build browsable coverage reports from LCOV data"
  homepage "https://github.com/0xdoublesharp/doublcov"
  version "0.4.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/0xdoublesharp/doublcov/releases/download/v#{version}/doublcov-macos-arm64"
      sha256 "4604aa849d1fa2e41d5b3d6628b9efeab21b81a30d684a592ab860aea2d3d60b"
    end
    on_intel do
      url "https://github.com/0xdoublesharp/doublcov/releases/download/v#{version}/doublcov-macos-x64"
      sha256 "04bcf078fe8b4037e3858806965ce4faa920f355ee54e18d802f9f007d6dc1f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/0xdoublesharp/doublcov/releases/download/v#{version}/doublcov-linux-arm64"
      sha256 "06e6e7af90845c4bc39ee09da092c5288b579d46914ccf3fcb09a384a0dce4d7"
    end
    on_intel do
      url "https://github.com/0xdoublesharp/doublcov/releases/download/v#{version}/doublcov-linux-x64"
      sha256 "67518feae1b3912af7916666b6e51513fdc86c184de8b823b2cca4065b1d3747"
    end
  end

  def install
    platform = OS.mac? ? "macos" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    bin.install "doublcov-#{platform}-#{arch}" => "doublcov"
  end

  test do
    assert_match "doublcov build", shell_output("#{bin}/doublcov help")
  end
end
