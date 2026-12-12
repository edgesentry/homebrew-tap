class Ontographia < Formula
  desc "Multi-ontology deterministic Cypher 25 query builder"
  homepage "https://github.com/edgesentry/ontographia"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/ontographia/releases/download/v0.1.13/ontographia-0.1.13-macos-arm64.tar.gz"
      sha256 "a056a6d6fbb77d6144867b8c46d1ddef5d2619852fc51bddf3da42d0ec3e78e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/ontographia/releases/download/v0.1.13/ontographia-0.1.13-linux-x86_64.tar.gz"
      sha256 "0332d253f86101ea4c0e4fe1d6c5dd4f98eafdb62447a72a811a1f6b7ebc9eaf"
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
