# The Homebrew formula for the tap Black-Rainbow-Labs/homebrew-umbra.
#
#   brew install black-rainbow-labs/umbra/umbra
#
# packaging/release.ps1 writes Formula/umbra.rb in the tap from this file, with the version and
# the sha256 values read from the release's own SHA256SUMS, so no checksum is typed by hand.
class Umbra < Formula
  desc "Small coding agent for the terminal and for editors that speak ACP"
  homepage "https://github.com/Black-Rainbow-Labs/umbra"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.1.0/umbra-aarch64-apple-darwin.tar.gz"
      sha256 "a33015bdb17ebdfd304c7e170162c7da9903a7fc0f3e3da57d8bae9dd84ebf60"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.1.0/umbra-x86_64-apple-darwin.tar.gz"
      sha256 "a24526271e17a4639d4738e7b461a2659b07bc1341e4c2d9f11d69963b357570"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.1.0/umbra-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fd01bb0a6b8a92fdf499333f326f302472befd2ef089e5bd194c8260e6157a7"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.1.0/umbra-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cfa615b7708add9cc36405677bb0e1268fc20f5cc91718a0ec6565ab11a8a0c9"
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
