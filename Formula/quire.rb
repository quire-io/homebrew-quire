class Quire < Formula
  desc "Command-line interface to the Quire API"
  homepage "https://github.com/quire-io/quire-cli"
  version "1.1.8"
  license "ISC"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.8/quire-darwin-arm64"
      sha256 "1f06da370492e82e272920cedafe79c91ec0da3d6e6ac747523b923d8e48c9c1"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.8/quire-darwin-x64"
      sha256 "56bc70b2ba95ba6a0a8e8423e5f576bf3b0879b98879a74ae96cb57b95da942a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.8/quire-linux-arm64"
      sha256 "3136b4e1c8a06ea5d12a03b41ca21406fd3636ff40a059294f54be34a5a9a3c5"
    end
    on_intel do
      url "https://github.com/quire-io/quire-cli/releases/download/v1.1.8/quire-linux-x64"
      sha256 "c6e266f9e40e68feb12f919611419bd20de077842f770705756552f1aa8f2351"
    end
  end

  def install
    bin.install Dir["quire-*"].first => "quire"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/quire --version")
  end
end
