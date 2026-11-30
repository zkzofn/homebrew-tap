class Pier < Formula
  desc "Tmux sidebar dashboard for Claude Code sessions"
  homepage "https://github.com/zkzofn/pier"
  version "1.5.0"
  license "MIT"

  depends_on "tmux"
  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zkzofn/pier/releases/download/v1.5.0/pier_v1.5.0_darwin_arm64.tar.gz"
      sha256 "e61c0c61deaefa6cd0e82c3673d8474810926bab4a781f6c777178c071b77dc0"
    else
      url "https://github.com/zkzofn/pier/releases/download/v1.5.0/pier_v1.5.0_darwin_amd64.tar.gz"
      sha256 "de3d26edfd6a1a22c7fca12ad435876edaed11b18ce28482041981cbbc9ddc9b"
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
