# Gerado pelo workflow de release do TmuxLive/tmuxlive. Não edite à mão.
class Tmuxlive < Formula
  desc "TmuxLive: as sessões tmux das suas VPS numa janela"
  homepage "https://github.com/TmuxLive/tmuxlive"
  version "0.5.0"
  license "MIT"

  base = "https://github.com/TmuxLive/tmuxlive/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/tmuxlive-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2ad02964b68e11bc4168ab5d409d5ed66c17d4752dffc53ab639ff91f6b4613c"
    end
    on_intel do
      url "#{base}/tmuxlive-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "0c2d34dad8ae4e73f4dc2f6a58a32871bdac4ac8ed9384072c3cd69b27f0c334"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/tmuxlive-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f90c5b2a6b688c1b0ab080572f8be13187fb19778d3951edba02616e6ff056e0"
    end
    on_intel do
      url "#{base}/tmuxlive-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ae50ef6198039d68040e7b5f62c44472990635d257c8aa7e678a2bf29c43b7a"
    end
  end

  def install
    bin.install "tmuxlive"
    share.install "share/applications", "share/icons" if File.directory?("share")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmuxlive --version")
  end
end
