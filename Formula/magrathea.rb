# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.60.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.60.0/magrathea-0.60.0-darwin-arm64.tar.gz"
      sha256 "b9aae73600d8afbaca8ad9d671670e640a744e3e52623e005146a57d46beaf4b"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.60.0/magrathea-0.60.0-darwin-amd64.tar.gz"
      sha256 "be3e0ad3844c78a81b574fc6bbd550c91751dfd915da3ee7a0903800daf42ccf"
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
