class Quire < Formula
  desc "Command-line interface to the Quire API"
  homepage "https://github.com/quire-io/quire-cli"
  version "1.1.10"
  license "ISC"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.10/quire-darwin-arm64"
      sha256 "3de329e006870c707baa7e493c86a1baf15c5a7c322b99ba8dbda9ddf1b54cea"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.10/quire-darwin-x64"
      sha256 "3ec839ad57431b9f1c7096744154b9fa3a78f04d0d609d66f242044ea26133cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.10/quire-linux-arm64"
      sha256 "603a8157442dd97ab8a146991ce41bb1609c89af1b303b218a44aa388b0fb2d7"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.10/quire-linux-x64"
      sha256 "ede12f6e31579cfd509468ab61fd5049ec0079882d4dac5e1f47f3ddfc758664"
    end
  end

  def install
    bin.install Dir["quire-*"].first => "quire"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quire --version")
  end
end
