class Quire < Formula
  desc "Command-line interface to the Quire API"
  homepage "https://github.com/quire-io/quire-cli"
  version "1.1.9"
  license "ISC"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.9/quire-darwin-arm64"
      sha256 "ac18510807d45d9e94f4b1b362ad20b0021c4253ab4fe4b040782fcd249caf2b"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.9/quire-darwin-x64"
      sha256 "dfae6ff3da20dd0aff1bba8fb428891ab4061eb54261800e808520e83630cc77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.9/quire-linux-arm64"
      sha256 "67288dc8222de7c5ae60acac849f149d30f36b21569dab24567cb92ae51f5d3e"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.9/quire-linux-x64"
      sha256 "dfc40a8141c7c1035e4bc30f612428c0a2ec4559aa8ba45ea190d99422a55298"
    end
  end

  def install
    bin.install Dir["quire-*"].first => "quire"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quire --version")
  end
end
