# The Homebrew formula for the tap Black-Rainbow-Labs/homebrew-umbra.
#
#   brew install black-rainbow-labs/umbra/umbra
#
# packaging/release.ps1 writes Formula/umbra.rb in the tap from this file, with the version and
# the sha256 values read from the release's own SHA256SUMS, so no checksum is typed by hand.
class Umbra < Formula
  desc "Small coding agent for the terminal and for editors that speak ACP"
  homepage "https://github.com/Black-Rainbow-Labs/umbra"
  version "1.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.6.0/umbra-aarch64-apple-darwin.tar.gz"
      sha256 "5c92eb7339d5d7ac5a5b0f3d3f78a6e957c1b80eff0a6a93f1c47bc06bab8807"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.6.0/umbra-x86_64-apple-darwin.tar.gz"
      sha256 "5b93abd796a86de98cf2f3adc1064aa7fc3e627d4bd21d47777e7bc1ae602593"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.6.0/umbra-aarch64-unknown-linux-musl.tar.gz"
      sha256 "011e4fd02d3d932e1b1400b6ec77dcb37be5904c976ee0cab1c466ca497cb720"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.6.0/umbra-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e31bb9b19c3300de1a49568d393508f4f8ea09a6dd4c58aff94ddab3dc9028d"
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
