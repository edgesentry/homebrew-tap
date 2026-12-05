class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.5/priora-0.1.5-macos-arm64.tar.gz"
      sha256 "83475d240836b16b886065cf1b11ed5c2314535cae990e5c78ed020b56c81e49"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.5/priora-0.1.5-linux-x86_64.tar.gz"
      sha256 "1ed716cf010523a1e052863039f5e5027714de90a59379fe852116c1b272394f"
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
