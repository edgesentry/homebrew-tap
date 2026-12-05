class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.6/priora-0.1.6-macos-arm64.tar.gz"
      sha256 "fd2f26be7746f7f2dd5135881ea9a108bf413bc5ee7abf515cb28350d6fcb4e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.6/priora-0.1.6-linux-x86_64.tar.gz"
      sha256 "8ff4ee8cf72412bb626723abce6bd0cbcf947b3d3a16f7bd0488591d4e3b1426"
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
