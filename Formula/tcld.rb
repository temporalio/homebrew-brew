class Tcld < Formula
  desc "Temporal Cloud CLI (tcld)"
  homepage "https://temporal.io/"
  url "https://github.com/temporalio/tcld.git",
     tag:      "v0.56.0",
     revision: "8fbf0183d54fe18e47e5af79a8df6c3d64acdd14"

  license "MIT"

  bottle do
    root_url "https://github.com/temporalio/homebrew-brew/releases/download/tcld-0.56.0"
    rebuild 2
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "8b64722070d3aeb6155e3c9f17df9340478e71d63faa6ea496814d2171b2bd8a"
    sha256 cellar: :any,                 x86_64_linux: "c3dc81e373a56db6c51528bc574dbc513b27b43f43743baeb782e637ae9dc98f"
  end

  depends_on "go" => :build

  def install
    ldflags = %W[
      -s -w
      -X github.com/temporalio/tcld/app.version=v#{version}
      -X github.com/temporalio/tcld/app.commit=#{Utils.git_short_head(length: 12)}
      -X github.com/temporalio/tcld/app.date=#{time.iso8601}
    ]

    system "go", "build", *std_go_args(ldflags: ldflags), "-o", bin/"tcld", "./cmd/tcld"
  end

  test do
    # Verify the version string of tcld is set correctly.
    run_output = shell_output("#{bin}/tcld version 2>&1")
    assert_match "v#{version}", run_output

    # Basic validation of help.
    run_output = shell_output("#{bin}/tcld help")
    assert_match "tcld", run_output
  end
end
