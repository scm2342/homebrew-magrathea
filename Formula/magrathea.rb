# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.53.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.53.0/magrathea-0.53.0-darwin-arm64.tar.gz"
      sha256 "7600cff99cb90d5e90612841e363de0b6ac85e653f47870ad292db0f8f7ef966"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.53.0/magrathea-0.53.0-darwin-amd64.tar.gz"
      sha256 "8d0435e9403318151914e6ddb4a0ffb7f9c47bfcce1bc8e29d4d99ec5dc3968e"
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
