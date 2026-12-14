class Statuser < Formula
  desc "Command-line client for the Statuser monitoring service"
  homepage "https://github.com/statuser-cloud/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.4.0/statuser-macos-arm64.tar.gz"
      sha256 "586801a00a9f259a15091a229744b1d9ef865d40e2ff98e668a97c5a52818b45"
    end
    on_intel do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.4.0/statuser-macos-x64.tar.gz"
      sha256 "57263ad78284cbcf04c05d99d822ff1712ed4391593a17051ce9256d505c5278"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.4.0/statuser-linux-arm64.tar.gz"
      sha256 "5a9d0535baaf23ce90db8dcb48eef9ac10b7015ddf9c01f1c9f5792884828bd3"
    end
    on_intel do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.4.0/statuser-linux-x64.tar.gz"
      sha256 "67307a6d27499b06e2a508c3030e7715919e321d46c99e8b4a95823599216a2f"
    end
  end

  def install
    bin.install "statuser"
    generate_completions_from_executable(bin/"statuser", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/statuser --version")
  end
end
