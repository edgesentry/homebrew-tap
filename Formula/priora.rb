class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.2.1/priora-0.2.1-macos-arm64.tar.gz"
      sha256 "43fa84dd43fead77d5726d7565ee8db5120383093ece934405a2571ec339183f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.2.1/priora-0.2.1-linux-x86_64.tar.gz"
      sha256 "aa987d2a9869e69e43d8e7ea2abc4bdaa0fd7aeb14902e906c6046feb2c6f9df"
    end
  end

  def install
    bin.install "priora"
  end

  test do
    help = shell_output("#{bin}/priora --help")
    assert_match "schema", help
    assert_match "query", help
  end
end
