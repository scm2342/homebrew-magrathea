# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.45.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.45.0/magrathea-0.45.0-darwin-arm64.tar.gz"
      sha256 "7f676ee14fb33d086e3ac37f5507b6b9fb5d7d96b0965f7b4f3dc7c3cbc0bbdd"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.45.0/magrathea-0.45.0-darwin-amd64.tar.gz"
      sha256 "9a6538172f5b3990961af760036f6b3ee6625b41f0b9b8f26c448916acb949eb"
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
