# Gerado pelo workflow de release do TmuxLive/tmuxlive. Não edite à mão.
class Tmuxlive < Formula
  desc "Cliente TmuxLive: gerencie sessões tmux remotas (TUI e CLI)"
  homepage "https://github.com/TmuxLive/tmuxlive"
  version "0.3.0"
  license "MIT"

  base = "https://github.com/TmuxLive/tmuxlive/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/tmuxlive-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "6d209fe02fd327b28559ab24914d74209eb7720ca78eff718b1d29929401d868"
    end
    on_intel do
      url "#{base}/tmuxlive-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "ad11861a1195da07d1d49524d293be17b172a22be106bf9ca7e7474535c3e92f"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/tmuxlive-v#{version}-aarch64-unknown-linux-musl.tar.gz"
      sha256 "59ba3646218eeadcf9b40268b0a4935ca7cebed9d90fbe8d64bc265d35fe788e"
    end
    on_intel do
      url "#{base}/tmuxlive-v#{version}-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9740490e999846fa44c469726e6c0ea57b8f0e1b142f208b7aee54222271b974"
    end
  end

  def install
    bin.install "tmuxlive"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tmuxlive --version")
  end
end
