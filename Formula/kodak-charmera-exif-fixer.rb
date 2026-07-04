class KodakCharmeraExifFixer < Formula
  include Language::Python::Virtualenv

  desc "Fix broken EXIF metadata and convert AVI videos from Kodak Charmera toy cameras, with GUI and macOS USB auto-launch support."
  homepage "https://github.com/ticky/kodak-charmera-exif-fixer"
  license "MIT"
  head "https://github.com/ticky/kodak-charmera-exif-fixer.git", branch: "ticky-allow-src-override"

  depends_on "python@3.14"
  depends_on "python-tk@3.14"
  depends_on "exiftool"
  depends_on "ffmpeg"

  def install
    virtualenv_install_with_resources
  end

  test do
    system bin/"kodak-charmera", "-h"
  end
end
