# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.50.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.50.0/magrathea-0.50.0-darwin-arm64.tar.gz"
      sha256 "9f42cf4e9a32bff9ba22efc2b2b0ac95c68d3d4eb903ed7c7785a098b545e5ef"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.50.0/magrathea-0.50.0-darwin-amd64.tar.gz"
      sha256 "6d18ba4242b01dfae562f589a7235b40a902e3ed50737b52d22a8979d5d2c990"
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
