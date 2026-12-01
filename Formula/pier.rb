class Pier < Formula
  desc "Tmux sidebar dashboard for Claude Code sessions"
  homepage "https://github.com/zkzofn/pier"
  version "1.5.1"
  license "MIT"

  depends_on "tmux"
  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zkzofn/pier/releases/download/v1.5.1/pier_v1.5.1_darwin_arm64.tar.gz"
      sha256 "48951e5c0ac9c1aec994e9833807a049118db2210c3b99cad21c3932b7d08f37"
    else
      url "https://github.com/zkzofn/pier/releases/download/v1.5.1/pier_v1.5.1_darwin_amd64.tar.gz"
      sha256 "cc003b66b4f9b6f42132bfc1ad26b7e4148b5a308d3dd43e9b9541b62b5d95ca"
    end
  end

  def install
    bin.install "pier"
  end

  def caveats
    <<~EOS
      Run pier to start — the first run offers to wire tmux and Claude
      Code and to add a shell alias:
        pier
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pier version")
  end
end
