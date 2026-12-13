# This file is written by the snctl release workflow; edits are overwritten.
class SnctlLite < Formula
  desc "Command-line client for the Supernote cloud, without rendering"
  homepage "https://github.com/altessa-s/snctl"
  version "1.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.3/snctl-lite_1.0.3_darwin_arm64.zip"
      sha256 "5f64a61c35593c87912ec48c64ecf754d3dfb589537bcc8521de25c2c60e3405"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.3/snctl-lite_1.0.3_darwin_amd64.zip"
      sha256 "a738ba627c86a10a69022536636545966722e112a84da00f733ca9bcfeb9b4dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.3/snctl-lite_1.0.3_linux_arm64.tar.gz"
      sha256 "9c6378026a541efd42859572e394922551b3cb95de9208998404c54943321265"
    end
    on_intel do
      url "https://github.com/altessa-s/snctl/releases/download/v1.0.3/snctl-lite_1.0.3_linux_amd64.tar.gz"
      sha256 "1c1482f01d3829d5fa18ead3f840169b30909870cb67d250102e934158a5db43"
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
