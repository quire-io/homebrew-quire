class Quire < Formula
  desc "Command-line interface to the Quire API"
  homepage "https://github.com/quire-io/quire-cli"
  version "1.1.11"
  license "ISC"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.11/quire-darwin-arm64"
      sha256 "5f368e6c727136354419f312d6a3a21e815f6d289e51cafdfe8e181c972e55d4"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.11/quire-darwin-x64"
      sha256 "47b5e8a41decd03a1f4f87c98cbf42f487bc5e8290f4559ca75232b13cade8d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.11/quire-linux-arm64"
      sha256 "e550d14050269d8e6fc0f78e95d39dee4f4c00be641fb54ec51346a219b0f4b9"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.11/quire-linux-x64"
      sha256 "d10f2230a9790c77324c85340fc120b0f90a7dc9f649829cf987b38a4c9b9ef6"
    end
  end

  def install
    bin.install Dir["quire-*"].first => "quire"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quire --version")
  end
end
