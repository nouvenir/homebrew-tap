class T3pulse < Formula
  desc "Send T3 Code alerts to your phone with ntfy"
  homepage "https://github.com/nouvenir/t3pulse"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nouvenir/t3pulse/releases/download/v#{version}/t3pulse_darwin_arm64.tar.gz"
      sha256 "2c3d751f28b514662c4d87751e887723e227dbfee1f79afe69485d75756eaf71"
    end
    on_intel do
      url "https://github.com/nouvenir/t3pulse/releases/download/v#{version}/t3pulse_darwin_amd64.tar.gz"
      sha256 "2fe81b9e3221f194e4f544932cc9600508b916a46c865b4e68eb397391c17119"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nouvenir/t3pulse/releases/download/v#{version}/t3pulse_linux_arm64.tar.gz"
      sha256 "3dc316cc6db099bac67c89ddf9f92c07e6d90f8ec32c77bae9112561eb3c8c90"
    end
    on_intel do
      url "https://github.com/nouvenir/t3pulse/releases/download/v#{version}/t3pulse_linux_amd64.tar.gz"
      sha256 "ec25cc83112c90377821561c92d23d68e5eb2cf75a05742cfe4fc0665ba83013"
    end
  end

  def install
    bin.install "t3pulse"
    pkgshare.install "deploy/licenses"
  end

  test do
    assert_match "t3pulse serve", shell_output("#{bin}/t3pulse --help")
  end
end
