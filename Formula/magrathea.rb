# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.49.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.49.0/magrathea-0.49.0-darwin-arm64.tar.gz"
      sha256 "7917c4cfe6ee3c6eca12c98fddcf999fa088709f5700a1136cbecdf76c0e2508"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.49.0/magrathea-0.49.0-darwin-amd64.tar.gz"
      sha256 "8d61e28fa4ab3cc14ce90a1bd5d7efd021389110b1b63ed1a6b75a2c59a35206"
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
