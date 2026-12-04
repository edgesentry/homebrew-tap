class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.3/priora-0.1.3-macos-arm64.tar.gz"
      sha256 "f81085f3071e6628dbd006d757f1782c563736232d08c734606aab47edeec9d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.3/priora-0.1.3-linux-x86_64.tar.gz"
      sha256 "c5e2c7773f787f2c4b4b161be407bc24886899c4afa21c2f3000c67e857445c9"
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
