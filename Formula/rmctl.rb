# This file is written by the rmctl release workflow; edits are overwritten.
class Rmctl < Formula
  desc "Command-line client for the reMarkable cloud"
  homepage "https://github.com/altessa-s/rmctl"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.0/rmctl_1.5.0_darwin_arm64.zip"
      sha256 "f868137a690b6de4f8e3a997a3b404170bad78f5cff039c98fc4fa24c79b1683"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.0/rmctl_1.5.0_darwin_amd64.zip"
      sha256 "9bed54ced04fd053ef21152dc98e71c7835679df87c11d497e7360a7fb81c8cb"
    end
  end

  on_linux do
    depends_on "cairo"
    depends_on "fontconfig"
    depends_on "gdk-pixbuf"
    depends_on "harfbuzz"
    depends_on "pango"

    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.0/rmctl_1.5.0_linux_arm64.tar.gz"
      sha256 "a9f9f840670d13ededb3fca197cf2a249e7d0c362af0cf12d004ca60adc3fd28"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.0/rmctl_1.5.0_linux_amd64.tar.gz"
      sha256 "e02b6bfc1aa2ef792922ef09634cf53a2d4660603dcdd19394fa31f3599cba81"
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
