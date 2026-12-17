class LivelineRender < Formula
  desc "Render SwiftUI charts to MP4 from the command line"
  homepage "https://github.com/ParthJadhav/liveline-swift"
  url "https://github.com/ParthJadhav/liveline-swift/archive/refs/tags/0.8.0.tar.gz"
  sha256 "25ec4ac61d0e92b6a7c7249967c06d6598fca5120547f7c6b5c3e9f43f26c440"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on macos: :ventura

  def install
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "liveline-render"
    libexec.install ".build/release/liveline-render", ".build/release/Liveline_Liveline.bundle"
    bin.install_symlink libexec/"liveline-render"
  end

  test do
    assert_match "candle", shell_output("#{bin}/liveline-render --list-charts")
    system bin/"liveline-render", "--values", "3,1,4", "--width", "320", "--height", "180",
           "--fps", "10", "--duration", "0.3", "--output", testpath/"chart.mp4"
    assert_equal "ftyp", (testpath/"chart.mp4").binread(4, 4)
  end
end
