cask "dive-bar" do
  version "1.1.1"
  sha256 "5fce405d8fa0b500eebe9585888521b70df40b351cfec41e3662810f0863b38f"

  url "https://github.com/ddrager/dive-bar/releases/download/#{version}/Dive-Bar-Mac-#{version}-source.tar.gz"
  name "Dive Bar"
  desc "USB companion for controlling Skydive Voice from BUSY Bar"
  homepage "https://github.com/ddrager/dive-bar"

  depends_on macos: :sonoma

  app "Dive Bar.app"

  preflight_steps do
    run "/bin/bash",
        args: ["{{staged_path}}/mac/build.sh", "{{staged_path}}"],
        env:  {
          "SIGN_IDENTITY"           => "-",
          "CLANG_MODULE_CACHE_PATH" => "{{temp}}/modules",
          "SWIFT_MODULECACHE_PATH"  => "{{temp}}/modules",
        }
  end

  caveats <<~EOS
    Dive Bar was built locally from Swift source with an ad hoc signature.
    Quit older copies before opening Dive Bar. Allow Accessibility for
    Dive Bar in System Settings, then connect the BUSY Bar over USB.
    If the bar still shows ALLOW MAC, choose Dive → Fix Accessibility…
    Install the matching 1.1.1 device app. Select Pair BUSY Bar in the Dive
    menu only when the six digits match the code on your bar.
    Get the device app and instructions at
      https://github.com/ddrager/dive-bar#connect-your-mac
  EOS
end
