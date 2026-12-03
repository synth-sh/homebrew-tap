class Synth < Formula
  desc "Terminal coding agent for local and hosted models"
  homepage "https://github.com/synth-sh/synth"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/synth-sh/synth/releases/download/v#{version}/synth-#{version}-aarch64-macos.tar.gz"
    sha256 "a461278e89a3b9a4a30e5462a6788339bd1674ad8cea0884670c12fb3c49c25c"
  end

  on_linux do
    on_arm do
      url "https://github.com/synth-sh/synth/releases/download/v#{version}/synth-#{version}-aarch64-linux-musl.tar.gz"
      sha256 "b370f1153ef6384484ee8564a030800c9bf90e3d5f8569c7ce5684c7c3534444"
    end

    on_intel do
      url "https://github.com/synth-sh/synth/releases/download/v#{version}/synth-#{version}-x86_64-linux-musl.tar.gz"
      sha256 "cb70ad4e0eb67253c40083dc4ac1f402688869c065032e33c8de1ebd9b46232b"
    end
  end

  def install
    bin.install "synth"
  end

  test do
    assert_match "synth #{version}", shell_output("#{bin}/synth --version")
    assert_match "synth [project]", shell_output("#{bin}/synth --help")
  end
end
