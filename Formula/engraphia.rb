class Engraphia < Formula
  desc "Offline integrity and provenance checks for STEP, ReqIF, CalculiX, and QIF"
  homepage "https://github.com/edgesentry/engraphia"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/edgesentry/engraphia/releases/download/v0.1.0/engraphia-0.1.0-macos-arm64.tar.gz"
      sha256 "951ede7dc0a7c8e57ede98bf3b3dad5136decf3b5f2fc600b2df461d83fcaa18"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/edgesentry/engraphia/releases/download/v0.1.0/engraphia-0.1.0-linux-x86_64.tar.gz"
      sha256 "f97011049f04072638cd0adb202c12e4bd9a21328d7f0543a47f4d020c8236a5"
    end
  end

  def install
    bin.install "engraphia"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/engraphia --version")
    help = shell_output("#{bin}/engraphia --help")
    assert_match "--samples-dir", help
    assert_match "--requirement", help
    assert_match "--prov-o", help
  end
end
