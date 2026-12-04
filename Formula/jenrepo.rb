# Generated with JReleaser 1.27.0

class Jenrepo < Formula
  desc "Operate a Jenesis repository from the command line"
  homepage "https://github.com/jenesis/jenesis-repository"
  url "https://github.com/jenesis/jenesis-repository/releases/download/v0.9.0/jenrepo-0.9.0.zip"
  version "0.9.0"
  sha256 "4543fdb968620a12f1f16920660b4d8d31661654d8dbb0b01ea47ce8bfac902a"
  license "Apache-2.0"

  depends_on "openjdk@25"

  def install
    libexec.install Dir["*"]
    (bin/"jenrepo").write_env_script libexec/"bin/jenrepo",
      Language::Java.overridable_java_home_env("25")
  end

  test do
    assert_match "Usage: jenrepo", shell_output("#{bin}/jenrepo --help")
  end
end
