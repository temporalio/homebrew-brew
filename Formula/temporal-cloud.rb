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
    root_url "https://github.com/temporalio/homebrew-brew/releases/download/temporal-cloud-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "776843ac86dbcd604490c6f74595ac6f8320257e8b0b120c659bece8d4b214b1"
    sha256 cellar: :any,                 x86_64_linux: "f4a346603ae5ea463042b59d097170c495e84b9f4a3bf63b73da6a64a5e578be"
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
