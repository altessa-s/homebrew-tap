# This file is written by the snctl release workflow; edits are overwritten.
class Snctl < Formula
  desc "Command-line client for the Supernote cloud"
  homepage "https://github.com/altessa-s/snctl"
  version "1.0.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.2/snctl_1.0.2_darwin_arm64.zip"
      sha256 "5f0111ffdf5a543f8c50d90f582dbf2aa132538480c1ab37db454bd4cefd2e63"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.2/snctl_1.0.2_darwin_amd64.zip"
      sha256 "203d0b2e16ad58ca18a38d4bc315dfc6bc138f52b65e674ca3d1a91b608fbc53"
    end
  end

  on_linux do
    depends_on "cairo"
    depends_on "gdk-pixbuf"
    depends_on "freetype"

    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.2/snctl_1.0.2_linux_arm64.tar.gz"
      sha256 "425e1218239a35a9879c7a9a86cd0781661eb45d9f68a5f94d8857f4eb429426"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.2/snctl_1.0.2_linux_amd64.tar.gz"
      sha256 "3bc0c61e23b70c22e65f00a913d45ab50409c44644f8bd50523654a72b1bc55e"
    end
  end

  conflicts_with "snctl-lite", because: "both install an snctl binary"

  def install
    if OS.linux?
      libexec.install "snctl", "libpdfium.so"
      bin.install_symlink libexec/"snctl"
    else
      bin.install "snctl"
    end
    generate_completions_from_executable(bin/"snctl", "completion")
    doc.install "licenses" if File.directory?("licenses")
  end

  service do
    run [opt_bin/"snctl", "mirror", "run", "--service"]
    keep_alive successful_exit: false
    log_path var/"log/snctl-mirror.log"
    error_log_path var/"log/snctl-mirror.log"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/snctl version").strip
  end
end
