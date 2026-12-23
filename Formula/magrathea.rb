# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.52.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.52.0/magrathea-0.52.0-darwin-arm64.tar.gz"
      sha256 "5d1fc29a9f54b906ae799d5995111981907f23b5b02d2393d74d4a4760836d98"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.52.0/magrathea-0.52.0-darwin-amd64.tar.gz"
      sha256 "2598209455c54a68729b726908bf0738622eead55f23c85fd51badecb3c35d91"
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
