# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.55.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.55.0/magrathea-0.55.0-darwin-arm64.tar.gz"
      sha256 "42312c0bf738ff55a211cc80ad8f813b647a49df482e3f23fff695efcd87598a"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.55.0/magrathea-0.55.0-darwin-amd64.tar.gz"
      sha256 "e902c2c6fc75be5e31945d18311b5ea0e305a7aeeb2cf750d99861958eb40f21"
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
