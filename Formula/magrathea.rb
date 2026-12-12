# The formula of the Homebrew tap of Magrathea (release homebrew; plan 51).
class Magrathea < Formula
  desc "Management for Nebula overlay networks: the agent, the CLI, the TUI and the web GUI"
  homepage "https://github.com/scm2342/magrathea"
  version "0.42.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/scm2342/magrathea/releases/download/v0.42.1/magrathea-0.42.1-darwin-arm64.tar.gz"
      sha256 "575131bed109324a1c8fd084f9623561f9a8a6bcc296a068738dc2f3c6da3928"
    end
    on_intel do
      url "https://github.com/scm2342/magrathea/releases/download/v0.42.1/magrathea-0.42.1-darwin-amd64.tar.gz"
      sha256 "964adf59be6f16137c93904e01b3f49c9ecbfd48a9f33b0394e4c0d8103e49ea"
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
