class Quire < Formula
  desc "Command-line interface to the Quire API"
  homepage "https://github.com/quire-io/quire-cli"
  version "1.1.12"
  license "ISC"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.12/quire-darwin-arm64"
      sha256 "9936434d58d7ef46f8564c932cf7b3f40982275aea35681012e1cb0e4c739a82"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.12/quire-darwin-x64"
      sha256 "0103f38da65571b19cf200dcd7645b930d49c2c67ab84e703ef49b0ecdc26f55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.12/quire-linux-arm64"
      sha256 "0d8d33b4a7531f48950d3b4e82fed32ebc44d274a690cfcd054bfdfd5be1d0fe"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.12/quire-linux-x64"
      sha256 "3955c0edc40eb63a780a6f6fb710566fd6273003807931020ca24d2bc0b8b2d4"
    end
  end

  def install
    bin.install Dir["quire-*"].first => "quire"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quire --version")
  end
end
