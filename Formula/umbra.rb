# The Homebrew formula for the tap Black-Rainbow-Labs/homebrew-umbra.
#
#   brew install black-rainbow-labs/umbra/umbra
#
# packaging/release.ps1 writes Formula/umbra.rb in the tap from this file, with the version and
# the sha256 values read from the release's own SHA256SUMS, so no checksum is typed by hand.
class Umbra < Formula
  desc "Small coding agent for the terminal and for editors that speak ACP"
  homepage "https://github.com/Black-Rainbow-Labs/umbra"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.0.0/umbra-aarch64-apple-darwin.tar.gz"
      sha256 "5e7b2d2a886cef7e567d45dbe6d71d0fd7e93dfe41b850d692e09eeaa87db358"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.0.0/umbra-x86_64-apple-darwin.tar.gz"
      sha256 "1bc6652dfc8164f3e92d01f04aeb8009633e701c8c69bcd7b2f5edfe7d47efb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.0.0/umbra-aarch64-unknown-linux-musl.tar.gz"
      sha256 "85932b6769107bdcaf5a81c28750fefae50dd6cc6b447e7a7eeb0655a4f1c991"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.0.0/umbra-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b9bc581683c2ee86c115bd949d2e31476d21f5d3a0cc0d1dd3f8d1d2972c3a69"
    end
  end

  head do
    url "https://github.com/Black-Rainbow-Labs/umbra.git", branch: "main"
    depends_on "rust" => :build
  end

  def install
    if build.head?
      system "cargo", "install", "--locked", "--path", ".", "--root", prefix
    else
      bin.install "umbra"
    end
    doc.install "README.md"
  end

  def caveats
    <<~CAVEATS
      Choose a model:      umbra setup
      Use it in an editor: point the editor's ACP agent at
        #{opt_bin}/umbra acp
    CAVEATS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/umbra --version")
    request = %({"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":1}})
    answer = pipe_output("#{bin}/umbra acp", "#{request}\n")
    assert_match "\"protocolVersion\":1", answer
  end
end
