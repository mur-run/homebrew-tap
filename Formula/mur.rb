class Mur < Formula
  desc "Invisible continuous learning system for AI coding assistants"
  homepage "https://github.com/mur-run/mur"
  license "MIT"
  version "2.113.0"

  on_macos do
    on_arm do
      url "https://github.com/mur-run/mur/releases/download/v2.113.0/mur-aarch64-apple-darwin.tar.gz"
      sha256 "077875ce09d3be292590761f4293fc6ee7c36852576cd04822d522c83ddd36a9"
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
