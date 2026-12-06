class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.7/priora-0.1.7-macos-arm64.tar.gz"
      sha256 "6e5cda5bd25636fe108ffe531b24845852dd3034022d181e30b89b18d3ce533f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.7/priora-0.1.7-linux-x86_64.tar.gz"
      sha256 "574dcd6be8900233b9b3e845f4cd30754819ddd4a095c95118c2cf66ca5f4de9"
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
