class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.3.0/priora-0.3.0-macos-arm64.tar.gz"
      sha256 "89d6ddf26e11f6d3b1a7c8a9f3de187a9666c71abadd61e69402d51a592c0975"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.3.0/priora-0.3.0-linux-x86_64.tar.gz"
      sha256 "8f114eb8991430aef7c81b34dcb84d238a0d970d11e3a8a7303b973142720ff0"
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
