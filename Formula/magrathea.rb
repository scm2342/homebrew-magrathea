# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.53.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.53.1/magrathea-0.53.1-darwin-arm64.tar.gz"
      sha256 "e887bae9e9221f891ecf1f8a5d39b0e3e4ed02176a88ca071abe1f3f28011062"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.53.1/magrathea-0.53.1-darwin-amd64.tar.gz"
      sha256 "d08569f50c56fee7a9b37783681ca2272deac883cf0ae357bd5a6dc982a5796d"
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
