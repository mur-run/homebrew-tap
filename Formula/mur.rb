class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.110.0"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.110.0/mur-aarch64-apple-darwin.tar.gz"
      sha256 "eafc12b951e4e2c001b334110f8260b8b3985eccf6ffa54b0b55ac9c3645e421"
    end
  end

  def install
    # The preceding workflow step verifies this archive against the
    # canonical manifest before updating the formula.
    bin.install Dir["*"]
    bin.install_symlink "mur" => "murmur"
  end

  test do
    assert_match "mur 2", shell_output("#{bin}/mur --version")
  end
end
