class Fora < Formula
  desc "Trello-powered Pomodoro timer for your terminal"
  homepage "https://github.com/kelvinluime/fora"
  url "https://github.com/kelvinluime/fora/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "eb756adefcaedb01f4eb541d0ed3aed77fcd479fe0d1a33ea5e8c2b43e0df600"
  license "MIT"

  depends_on "go" => :build
  depends_on :macos

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w")
  end

  test do
    assert_path_exists bin/"fora"
  end
end
