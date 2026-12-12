class Statuser < Formula
  desc "Command-line client for the Statuser monitoring service"
  homepage "https://github.com/statuser-cloud/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.3.1/statuser-macos-arm64.tar.gz"
      sha256 "5f5805ad8ee6fc48a3f0203e73d11c901784a318409da43632e61dc7b67e9334"
    end
    on_intel do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.3.1/statuser-macos-x64.tar.gz"
      sha256 "ad61274e29fba04c7d6b86e0a2b9f8daaa9e79ce1d966d4d867ae38876b0773e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.3.1/statuser-linux-arm64.tar.gz"
      sha256 "292d7d3aa64a448298410257ebe6802567613e5ad2b30b1e0dc138261255ec51"
    end
    on_intel do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.3.1/statuser-linux-x64.tar.gz"
      sha256 "2d6ef4a643ac82ce5f66ac67de99430235cb4fbcc021c2def9db75d83aea8469"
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
