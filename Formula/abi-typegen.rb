class AbiTypegen < Formula
  desc "Generate typed bindings from Solidity ABIs"
  homepage "https://0xdoublesharp.github.io/abi-typegen/"
  version "0.9.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/0xdoublesharp/abi-typegen/releases/download/v#{version}/abi-typegen-aarch64-apple-darwin.tar.gz"
      sha256 "eadb57b6629980470ed7f7be0605df242eae2f12b8988fd9c4acf2fb7ce15860"
    end
    on_intel do
      url "https://github.com/0xdoublesharp/abi-typegen/releases/download/v#{version}/abi-typegen-x86_64-apple-darwin.tar.gz"
      sha256 "879c9d671b9806888a217ffd6613b042a4ef0cd892621f9ff6e2348bc26f71da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/0xdoublesharp/abi-typegen/releases/download/v#{version}/abi-typegen-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f30071b784b873445fe0fdb2a3d0ae76b0f2a41caae95298a1cd01f999987e61"
    end
    on_intel do
      url "https://github.com/0xdoublesharp/abi-typegen/releases/download/v#{version}/abi-typegen-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac05b8edc9516c115711315e6cfd87dc854f33de2fced09aa8001d482e145802"
    end
  end

  def install
    bin.install "abi-typegen"
  end

  test do
    assert_match "abi-typegen #{version}", shell_output("#{bin}/abi-typegen --version")
  end
end
