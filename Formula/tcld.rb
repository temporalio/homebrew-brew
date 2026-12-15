class Tcld < Formula
  desc "Temporal Cloud CLI (tcld)"
  homepage "https://temporal.io/"
  url "https://github.com/temporalio/tcld.git",
     tag:      "v0.56.0",
     revision: "8fbf0183d54fe18e47e5af79a8df6c3d64acdd14"

  license "MIT"

  bottle do
    root_url "https://github.com/temporalio/homebrew-brew/releases/download/tcld-0.56.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "61ff147fd0dcb6a572783dd8b5fb41ed51119bc8d67a06e1dc4dfe273929cf8f"
    sha256 cellar: :any,                 x86_64_linux: "ce8c96614279827b5e41d0d71bf0b7bcac133acb5148f074562ae5a15aa76c19"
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
