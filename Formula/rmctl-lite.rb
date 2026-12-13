# This file is written by the rmctl release workflow; edits are overwritten.
class RmctlLite < Formula
  desc "Command-line client for the reMarkable cloud, without rendering"
  homepage "https://github.com/altessa-s/rmctl"
  version "1.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.0/rmctl-lite_1.5.0_darwin_arm64.zip"
      sha256 "ef3a275ace342ecafaf3b8a3da304d90e886742491b58860a61a0f3ca8920aee"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.0/rmctl-lite_1.5.0_darwin_amd64.zip"
      sha256 "169fae1b5209f98b719cc1496423b8170d93fc2521a2ccadb4d720f206e6e85e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.0/rmctl-lite_1.5.0_linux_arm64.tar.gz"
      sha256 "127a40a19e3e88640fdcd25216661e716b40e77a39fd7f34a4f9c612dbe1008f"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.0/rmctl-lite_1.5.0_linux_amd64.tar.gz"
      sha256 "4b91443bb8a1285332f6e1e871eb0c03b3116e84ce00237240126367146b9357"
    end
  end

  conflicts_with "rmctl", because: "both install an rmctl binary"

  def install
    bin.install "rmctl"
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
