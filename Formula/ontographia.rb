class Ontographia < Formula
  desc "Multi-ontology deterministic Cypher 25 query builder"
  homepage "https://github.com/edgesentry/ontographia"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/ontographia/releases/download/v0.2.0/ontographia-0.2.0-macos-arm64.tar.gz"
      sha256 "452554d6bf7022f681743cb5b385aedc97e6ca43e6ed20af11d93e3c3af571bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/ontographia/releases/download/v0.2.0/ontographia-0.2.0-linux-x86_64.tar.gz"
      sha256 "c82f6fb4fc76643e93f29cef7baf41ca2c9759fad8b00cd0434aa900fa32009c"
    end
  end

  def install
    # Prefer `otg`. Older archives only shipped `ontographia`; install that file as `otg`.
    # Homebrew may or may not strip the single top-level directory in the tarball.
    binary = [
      buildpath / "otg",
      *buildpath.glob("ontographia-*/otg"),
      buildpath / "ontographia",
      *buildpath.glob("ontographia-*/ontographia"),
    ].find(&:exist?)
    odie "Expected otg binary in release archive" if binary.nil?

    bin.install binary => "otg"
  end

  test do
    assert_match "otg #{version}", shell_output("#{bin}/otg --version")
  end
end
