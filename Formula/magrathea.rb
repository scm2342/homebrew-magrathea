# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.48.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.48.0/magrathea-0.48.0-darwin-arm64.tar.gz"
      sha256 "e717076fae754f5b9556d3e21c5bc5b588b7efd857b5388248e96312eecee4c2"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.48.0/magrathea-0.48.0-darwin-amd64.tar.gz"
      sha256 "6b271020112df5bf70f1cc5de351bf7d205fb1a9930c4fdbbee2aa8341798962"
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
