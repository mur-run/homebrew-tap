class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.116.3"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.116.3/mur-aarch64-apple-darwin.tar.gz"
      sha256 "1facd859f028e27bdb4c1e3a424510895fcd8a8fd441407f6957d633b157a8d9"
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
