class CargoSteward < Formula
  desc "Manage Cargo build output and reclaim stale artifacts"
  homepage "https://github.com/0xdoublesharp/cargo-steward"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/0xdoublesharp/cargo-steward/releases/download/v#{version}/cargo-steward-aarch64-apple-darwin.tar.gz"
      sha256 "ab33c4be6a1dcdc031496f71b22fc919593cc3ff368b8e1c71732f7ac1321a91"
    end
    on_intel do
      url "https://github.com/0xdoublesharp/cargo-steward/releases/download/v#{version}/cargo-steward-x86_64-apple-darwin.tar.gz"
      sha256 "9874ef57c3087a41ed52446d946ba831b6a51457596bb4489e31cfec40420095"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/0xdoublesharp/cargo-steward/releases/download/v#{version}/cargo-steward-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a8f82ff3e0059096217a7f6b25115174fc070c48eebd0d34bd92e945074be981"
    end
    on_intel do
      url "https://github.com/0xdoublesharp/cargo-steward/releases/download/v#{version}/cargo-steward-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c529f436daeb1ee18900b25896a9a6f415bedeef86ca9fe8b0255cc15ce17b77"
    end
  end

  def install
    bin.install "cargo-steward"
  end

  test do
    assert_match "cargo steward #{version}", shell_output("#{bin}/cargo-steward --version")
  end
end
