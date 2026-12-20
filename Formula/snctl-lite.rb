# This file is written by the snctl release workflow; edits are overwritten.
class SnctlLite < Formula
  desc "Command-line client for the Supernote cloud, without rendering"
  homepage "https://github.com/altessa-s/snctl"
  version "1.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.4/snctl-lite_1.0.4_darwin_arm64.zip"
      sha256 "66fc4aea24599165b987b8aacedd27b377df733008da4f0b76b6698cc9d80b16"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.4/snctl-lite_1.0.4_darwin_amd64.zip"
      sha256 "702aa9e0babd091bff0facc066180dcf466ee3e9b35d08243c5aac5d60b2919c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.4/snctl-lite_1.0.4_linux_arm64.tar.gz"
      sha256 "067303247170a80b2e6b846d6021192bf6b7c0f19ba337d5785f7354466e4c5f"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.4/snctl-lite_1.0.4_linux_amd64.tar.gz"
      sha256 "0b2d596e914d27fe58ee96c481f9ede9cd2e4c097a0a9fd4ab1880ebfc3c8222"
    end
  end

  conflicts_with "snctl", because: "both install an snctl binary"

  def install
    bin.install "snctl"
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
