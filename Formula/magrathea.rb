# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.56.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.56.0/magrathea-0.56.0-darwin-arm64.tar.gz"
      sha256 "a3f03bba0a365d97ce54ddddf4149c175641b5cf02e5a65dbfa52e586fa7c478"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.56.0/magrathea-0.56.0-darwin-amd64.tar.gz"
      sha256 "1e18f200d1a2822ada47c9b2ef7a2ceaf580e55e6407ec7235baedcc1eb7a395"
    end
  end

  def install
    bin.install "magrathea"
    doc.install "README.md", "doc"
  end

  def caveats
    <<~TEXT
      The device service runs as root from a copy of the binary in /Library/Magrathea/bin:
        sudo magrathea install
      After each brew upgrade, run it again. Then join the network: magrathea join <invitation>
    TEXT
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/magrathea version")
  end
end
