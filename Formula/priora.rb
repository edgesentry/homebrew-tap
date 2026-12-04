class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.4/priora-0.1.4-macos-arm64.tar.gz"
      sha256 "eefee23040fb3c5ef12af4ddacd20ee08d7f6f9e39dbbaffe4ff8e617ffe9ab6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.4/priora-0.1.4-linux-x86_64.tar.gz"
      sha256 "14682129e5ef2b0650d704d9dc6c36f9bf08e687ab68daa52a5cdd20e45dd321"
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
