# This file is written by the rmctl release workflow; edits are overwritten.
class RmctlLite < Formula
  desc "Command-line client for the reMarkable cloud, without rendering"
  homepage "https://github.com/altessa-s/rmctl"
  version "1.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.3/rmctl-lite_1.5.3_darwin_arm64.zip"
      sha256 "a14c83393838c33f67b9f7f37be50b9ff9b5af89503c0443a5a49dce770f4f16"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.3/rmctl-lite_1.5.3_darwin_amd64.zip"
      sha256 "b8873d27b4f99598ce01b5db03be475fb9a026d8f88f82cfe19bfdd900ea7e37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.3/rmctl-lite_1.5.3_linux_arm64.tar.gz"
      sha256 "ca65fa77c670a21d57d4e90f94e988c9b0244fb1778735c8b0c3488dba04edcd"
    end
    on_intel do
      url "https://github.com/altessa-s/rmctl/releases/download/v1.5.3/rmctl-lite_1.5.3_linux_amd64.tar.gz"
      sha256 "f3da313e2e69acfea32b3d00a029544aa1d05a14336953589171f913bf49b180"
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
