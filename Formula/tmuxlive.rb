# Gerado pelo workflow de release do TmuxLive/tmuxlive. Não edite à mão.
class Tmuxlive < Formula
  desc "Cliente TmuxLive: gerencie sessões tmux remotas (TUI e CLI)"
  homepage "https://github.com/TmuxLive/tmuxlive"
  version "0.4.0"
  license "MIT"

  base = "https://github.com/TmuxLive/tmuxlive/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/tmuxlive-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "8bf6fd3e8369b4b0b37a51f8f3ef97fc7a8070357497473faba990ca01414795"
    end
    on_intel do
      url "#{base}/tmuxlive-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "9d982989ea2a73af9c339e683dc568672078a8052a397c2d4ff6a8b11ba47fdd"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/tmuxlive-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ea91fe01931949b9d7783a2b2682d24762c05e170cddc6afe49dc9b2458b58bb"
    end
    on_intel do
      url "#{base}/tmuxlive-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d3e520070272ac704891af2ed017ff2955f120dcfd7e291b0a04d07458dc9d87"
    end
  end

  def install
    bin.install "tmuxlive"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmuxlive --version")
  end
end
