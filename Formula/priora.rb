class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.8/priora-0.1.8-macos-arm64.tar.gz"
      sha256 "7e72aa3ba294b2ed5fd5724e336026e6702cb2affa6bf7239c04375ed3d5844f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/priora/releases/download/v0.1.8/priora-0.1.8-linux-x86_64.tar.gz"
      sha256 "2eca2190ebd3009f38a189f84048be33689e97e2d72e750cb70938cb8b3f21b7"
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
