# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.43.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.43.0/magrathea-0.43.0-darwin-arm64.tar.gz"
      sha256 "d3de52774bfaf74762c642b15bc4319fb538a692d23099c9e493d792a049e04a"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.43.0/magrathea-0.43.0-darwin-amd64.tar.gz"
      sha256 "3f3a450e38560b660818ed7d9c520989a8a89ab864c22e8bd4537f7c89ef6fad"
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
