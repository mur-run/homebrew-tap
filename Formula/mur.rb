class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.111.0"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.111.0/mur-aarch64-apple-darwin.tar.gz"
      sha256 "c57ff6d1248eff70bc39775c659cbbc5d22a6316353f579c8d334e2596d90180"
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
