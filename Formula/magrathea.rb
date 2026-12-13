# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.44.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.44.0/magrathea-0.44.0-darwin-arm64.tar.gz"
      sha256 "63c6e1e614ec61d5f379a07b4d42618da1459ca61feb8100c4faca41ffad7cd9"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.44.0/magrathea-0.44.0-darwin-amd64.tar.gz"
      sha256 "af36e3fc59fd7143efeabf1cc153fbcd37180cde9928ee159a76ae65aa7c9f6a"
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
