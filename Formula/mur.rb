class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.112.0"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.112.0/mur-aarch64-apple-darwin.tar.gz"
      sha256 "8450f149c88966916f4aec2cd66b78e349391faf3e1521b6cf6cc52a529f1947"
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
