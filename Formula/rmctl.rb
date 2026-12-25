# This file is written by the rmctl release workflow; edits are overwritten.
class Rmctl < Formula
  desc "Command-line client for the reMarkable cloud"
  homepage "https://github.com/altessa-s/rmctl"
  version "1.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.3/rmctl_1.5.3_darwin_arm64.zip"
      sha256 "798d0892575f0683b622d7aaa8b9eb92b1f6131b9439ff633e27569ccd9c2e1e"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.3/rmctl_1.5.3_darwin_amd64.zip"
      sha256 "768a90b936b0acdac44c42c1e49737825a873c511d9a2151e76f13de94e5bad9"
    end
  end

  on_linux do
    depends_on "cairo"
    depends_on "fontconfig"
    depends_on "gdk-pixbuf"
    depends_on "harfbuzz"
    depends_on "pango"

    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.3/rmctl_1.5.3_linux_arm64.tar.gz"
      sha256 "731663d5dc66d74aba1aed1e8d81c32221a9890726402812ef938ceb5d36fcac"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.3/rmctl_1.5.3_linux_amd64.tar.gz"
      sha256 "efe3432edcdaf70181d890a67ea299cfb0b69b7e8264709d40d9e2c04cc6496b"
    end
  end

  conflicts_with "rmctl-lite", because: "both install an rmctl binary"

  def install
    if OS.linux?
      libexec.install "rmctl", "libpdfium.so"
      bin.install_symlink libexec/"rmctl"
    else
      bin.install "rmctl"
    end
    generate_completions_from_executable(bin/"rmctl", "completion")
    doc.install "licenses" if File.directory?("licenses")
  end

  service do
    run [opt_bin/"rmctl", "mirror", "run", "--service"]
    keep_alive successful_exit: false
    log_path var/"log/rmctl-mirror.log"
    error_log_path var/"log/rmctl-mirror.log"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/rmctl version").strip
  end
end
