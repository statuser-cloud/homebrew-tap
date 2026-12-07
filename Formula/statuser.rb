class Statuser < Formula
  desc "Command-line client for the Statuser monitoring service"
  homepage "https://github.com/statuser-cloud/cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.3.0/statuser-macos-arm64.tar.gz"
      sha256 "a3a31dae5786f03b07f134d16a5a54194b76cf8a7f59d1766bd54d368f2de287"
    end
    on_intel do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.3.0/statuser-macos-x64.tar.gz"
      sha256 "3547de2f4ad9786c9573fac1d2979dc87bb346b7e16e95843d967696d6646076"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.3.0/statuser-linux-arm64.tar.gz"
      sha256 "b9304d2674419d3bb9111aa975d3df3f1f2467c34bc8c5f0549cc7cc90613c55"
    end
    on_intel do
      url "https://github.com/statuser-cloud/cli/releases/download/v0.3.0/statuser-linux-x64.tar.gz"
      sha256 "41cd77c97d8ece2def95172cd7898b27737f667a72ffd7fb5244933b9798c165"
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
