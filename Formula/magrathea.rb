# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.57.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.57.0/magrathea-0.57.0-darwin-arm64.tar.gz"
      sha256 "7f9fe67469da6f234d936b673cb7dc34d3a7690b259e812cfee87c6c63d98dac"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.57.0/magrathea-0.57.0-darwin-amd64.tar.gz"
      sha256 "cf3b3264f9db9e5f1d5f780068fbd333b24949dff57eee30ec430e9ded910d42"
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
