class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.2.0/priora-0.2.0-macos-arm64.tar.gz"
      sha256 "da54a297c6fe5e4bd9b4623fe46b00bcde7d811d01dbe6635797ae4605997cc6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.2.0/priora-0.2.0-linux-x86_64.tar.gz"
      sha256 "e900c75995a915484df91fc0b4f1e4cbda9641d72fa04a8cf2b2e0b54d60b044"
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
