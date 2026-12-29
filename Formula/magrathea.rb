# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.58.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.58.0/magrathea-0.58.0-darwin-arm64.tar.gz"
      sha256 "65aba8aeb3cc7ad932852f92f4ac52d7aa4bd9e6a0e2f08dd2d4b9b620e6daea"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.58.0/magrathea-0.58.0-darwin-amd64.tar.gz"
      sha256 "40968ec096a2d44ef15ebe1f8f383b125d7c836d5e96c1ee68fee81b2f7095de"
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
