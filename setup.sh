set -e
export DEBIAN_FRONTEND=noninteractive
sudo apt-get update -qq || true
sudo apt-get install -y -qq --no-install-recommends clang-20 zlib1g-dev rsync unzip xz-utils pkg-config libwayland-dev libxkbcommon-dev libx11-dev libxcb1-dev libxcb-randr0-dev libdbus-1-dev libfribidi-dev libfreetype-dev libharfbuzz-dev libfontconfig-dev libpng-dev libcairo2-dev libexif-dev libglu1-mesa-dev libicu-dev mesa-vulkan-drivers libvulkan1 fonts-noto-core fonts-dejavu-core fonts-liberation >/dev/null
D=$(mktemp -d)
curl -fsSL -o $D/w.zip https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip
unzip -q $D/w.zip 'include/webgpu/*' 'lib/*' -d $D/wgpu
curl -fsSL -o $D/f.tar.xz https://github.com/FFmpeg-Builds/FFmpeg-Builds/releases/download/autobuild-2026-11-30-12-45/ffmpeg-n8.1.3-1018-g945159fc5b-linux64-gpl-shared-8.1.tar.xz
echo "e74164b65c9ea1487ace76af2c1ff7b3b1476bd4d62bd584b0fd986e0a8f3222  $D/f.tar.xz" | sha256sum -c -
mkdir $D/ff; tar -xJf $D/f.tar.xz -C $D/ff --strip-components=1 --wildcards '*/include/*' '*/lib/*.so*' '*/bin/ffmpeg'
sudo cp -a $D/ff/include/. $D/wgpu/include/. /usr/local/include/
sudo cp -a $D/ff/lib/lib*.so* $D/wgpu/lib/libwgpu_native.* /usr/local/lib/
sudo cp $D/ff/bin/ffmpeg /usr/local/bin/ffmpeg
sudo ldconfig
