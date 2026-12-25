# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.54.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.54.0/magrathea-0.54.0-darwin-arm64.tar.gz"
      sha256 "415d4f242364d36db633ea4aa0a75fe762b597bb6b8f190edf5cf7db29a3f08b"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.54.0/magrathea-0.54.0-darwin-amd64.tar.gz"
      sha256 "f9a1ef681072210529039d75c7a82c57ae608e752e565a832bf05bd7e47078e1"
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
