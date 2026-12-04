class Priora < Formula
  desc "Collect public robotics metadata into Parquet and query it as a local graph"
  homepage "https://github.com/edgesentry/priora"
  url "https://github.com/edgesentry/priora/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "d4ac95b53620d398d28b7f0ed177012b65ba725f3e0054046cfaa0486779d31f"
  license "Apache-2.0"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "schema", shell_output("#{bin}/priora --help")
  end
end
