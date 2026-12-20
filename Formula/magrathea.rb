# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.51.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.51.0/magrathea-0.51.0-darwin-arm64.tar.gz"
      sha256 "bfe96cb007ff2efb8e7767d511f2d4498c0adbd5ab7142f6eaf670ff9e8fabac"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.51.0/magrathea-0.51.0-darwin-amd64.tar.gz"
      sha256 "01cb0054e9351952d6e2a17ba2e6b585cc266927fda44067cd51448dd8fc9430"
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
