# This file is written by the rmctl release workflow; edits are overwritten.
class Rmctl < Formula
  desc "Command-line client for the reMarkable cloud"
  homepage "https://github.com/altessa-s/rmctl"
  version "1.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.2/rmctl_1.5.2_darwin_arm64.zip"
      sha256 "5b6a8ad7d13f7ee3ac5869168a01e3a2d77a8766428f8b656249e68dd7b58008"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.2/rmctl_1.5.2_darwin_amd64.zip"
      sha256 "532b63489a917c5bbba7b3efcd4c8db928a40f0f9611867d19ae9580d1acde15"
    end
  end

  on_linux do
    depends_on "cairo"
    depends_on "fontconfig"
    depends_on "gdk-pixbuf"
    depends_on "harfbuzz"
    depends_on "pango"

    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.2/rmctl_1.5.2_linux_arm64.tar.gz"
      sha256 "1c9a5d4118ce8419d1425e0dedd0de3c4bf8303441b9f2a78438ca4254156838"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.2/rmctl_1.5.2_linux_amd64.tar.gz"
      sha256 "fb5d185aee0a866f8c231bf52805e2927c03ea73c97f39b694140a89e3155013"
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
