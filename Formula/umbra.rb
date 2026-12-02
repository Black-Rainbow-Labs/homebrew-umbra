# The Homebrew formula for the tap Black-Rainbow-Labs/homebrew-umbra.
#
#   brew install black-rainbow-labs/umbra/umbra
#
# packaging/release.ps1 writes Formula/umbra.rb in the tap from this file, with the version and
# the sha256 values read from the release's own SHA256SUMS, so no checksum is typed by hand.
class Umbra < Formula
  desc "Small coding agent for the terminal and for editors that speak ACP"
  homepage "https://github.com/Black-Rainbow-Labs/umbra"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.0.1/umbra-aarch64-apple-darwin.tar.gz"
      sha256 "bc8adb643a626e4a24dde9cc762e7e96a8df91f582cc831ba176f2417f913d26"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.0.1/umbra-x86_64-apple-darwin.tar.gz"
      sha256 "8ff9a0c880da0c04dfac79cbfe948ea0e45b8fad1fce2cd2b566f1a7df7dc8a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.0.1/umbra-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b3a83a27e7d696751dc4d065cf119b39ac7b409f6ef7de9219b02419e18e19da"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.0.1/umbra-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0a15b19943c3d966ffaa0a78fc58aa39a21a9f46bcacf4c3645699d1a5cb966f"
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
