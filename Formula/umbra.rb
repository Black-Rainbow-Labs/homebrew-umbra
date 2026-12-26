# The Homebrew formula for the tap Black-Rainbow-Labs/homebrew-umbra.
#
#   brew install black-rainbow-labs/umbra/umbra
#
# packaging/release.ps1 writes Formula/umbra.rb in the tap from this file, with the version and
# the sha256 values read from the release's own SHA256SUMS, so no checksum is typed by hand.
class Umbra < Formula
  desc "Small coding agent for the terminal and for editors that speak ACP"
  homepage "https://github.com/Black-Rainbow-Labs/umbra"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.5.0/umbra-aarch64-apple-darwin.tar.gz"
      sha256 "09ae500d689dd1a3ad850dfb256a8adf0b46f8e11177b2122ca13c07582c437c"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.5.0/umbra-x86_64-apple-darwin.tar.gz"
      sha256 "79f54996ad3405f70f3b487f3aae6bf8cadc6032a278b15f9f8f645730484d24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.5.0/umbra-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b4c9f17b864c76d4022fb5f5cd5d9004d7eb018ad5804417cdd116fd2d8a314e"
    end
    on_intel do
      url "https://github.com/Black-Rainbow-Labs/umbra/releases/download/v1.5.0/umbra-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b031f2049779ec66cac2da7df6e98e0e6b0854f972d016b495270ed082dc86dd"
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
