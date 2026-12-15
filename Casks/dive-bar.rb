cask "dive-bar" do
  version "1.1.0"
  sha256 "17e7d0abae10079b06477dc16206987d2888b597bb4673c9a3dbf316df04dff6"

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
    Install the matching 1.1 device app. Select Pair BUSY Bar in the Dive
    menu only when the six digits match the code on your bar.
    Get the device app and instructions at
      https://github.com/ddrager/dive-bar#connect-your-mac
  EOS
end
