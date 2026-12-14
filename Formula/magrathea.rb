# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.46.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.46.0/magrathea-0.46.0-darwin-arm64.tar.gz"
      sha256 "f6df0c76ccd701746ba963b76d7cd740ead5ece1e4222f0965bfcac4a4d30aae"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.46.0/magrathea-0.46.0-darwin-amd64.tar.gz"
      sha256 "91ad17153327aeb936cffae62d0453c4d58a63807b0fe8eaf298ac05a6c81f94"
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
