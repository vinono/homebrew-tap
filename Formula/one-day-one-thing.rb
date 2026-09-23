class OneDayOneThing < Formula
  desc "One focus per day, with a terminal contribution calendar"
  homepage "https://github.com/vinono/1D1T"
  url "https://github.com/vinono/1D1T/releases/download/v0.1.0/1d1t-0.1.0.tar.gz"
  version "0.1.0"
  sha256 "733599a6b557ce8e5041d3b40d9d70e3ffd24295f54f9fb09f3d11704bac6b6a"

  depends_on "python@3.13"

  def install
    libexec.install "oneDayOneThing", "bin"
    (bin/"1d1t").write <<~SH
      #!/bin/sh
      exec "#{Formula["python@3.13"].opt_bin}/python3.13" "#{libexec}/bin/1d1t" "$@"
    SH
  end

  def caveats
    <<~EOS
      Run `1d1t welcome` to see the logo and quick start.
      Your records remain in ~/Library/Application Support/1D1T/.
    EOS
  end

  test do
    ENV["ONED1T_DATA_DIR"] = (testpath/"data").to_s
    assert_match "ONE DAY. ONE THING.", shell_output("#{bin}/1d1t welcome")
    assert_match "brew test focus", shell_output("#{bin}/1d1t add 'brew test focus'")
    assert_match "已完成", shell_output("#{bin}/1d1t done")
    assert_match "完成 1 天", shell_output("#{bin}/1d1t stats --week")
    assert_match "完成 1 天", shell_output("#{bin}/1d1t calendar")
    assert_match "brew test focus", shell_output("#{bin}/1d1t history")
    assert_match "待完成", shell_output("#{bin}/1d1t undo")
  end
end
