class TemporalCloud < Formula
  desc "Cloud plugin for the Temporal CLI (Pre-release)"
  homepage "https://github.com/temporalio/cloud-cli"

  url "https://github.com/temporalio/cloud-cli/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "3448c2e1374de6214dea98ce0cc1a56341cf924f7c2e9c2640096e9669d59690"
  license "MIT"
  head "https://github.com/temporalio/cloud-cli.git", branch: "main"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  bottle do
    root_url "https://github.com/temporalio/homebrew-brew/releases/download/temporal-cloud-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f9182d8aaec663ead3ac8e95dd84dc5b3d6f5ef8dd496557c887b4c34fb18f10"
    sha256 cellar: :any,                 x86_64_linux: "3e4b97c99fe3de9587794b20177c3343d874394811cdfb5a112134587a43c224"
  end

  depends_on "go" => :build
  depends_on "temporal"

  def install
    v = build.head? ? "0.0.0-HEAD+#{Utils.git_short_head}" : version.to_s
    ldflags = "-s -w -X github.com/temporalio/cloud-cli/temporalcloudcli.Version=#{v}"
    system "go", "build", *std_go_args(ldflags:), "./cmd/temporal-cloud"
  end

  test do
    run_output = shell_output("#{bin}/temporal-cloud --version")
    assert_match "cloud version #{version}", run_output
  end
end
