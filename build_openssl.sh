#!/bin/bash
ARCH=arm64-v8a
source build_config.sh $ARCH

lib_name=openssl
project_root_dir=$(cd `dirname $0`; pwd)
code_dir=${project_root_dir}/${lib_name}
LIBS_DIR=$project_root_dir/.install
PREFIX=$LIBS_DIR/${lib_name}/$ARCH

export CC="$CC"
echo ${CC}
export CXX="$CXX"
export CXXFLAGS=$FF_EXTRA_CFLAGS
export CFLAGS=$FF_CFLAGS
export AR="$AR"
export LD="$LD"
export AS="$AS"
export NM="$NM"
export RANLIB="$RANLIB"
export STRIP="$STRIP"
export LDFLAGS="--rtlib=compiler-rt -fuse-ld=lld"

cd ${code_dir}

chmod +x Configure
./Configure linux-aarch64 \
--prefix=$PREFIX \
no-engine \
no-asm \
no-threads \
shared

make clean
make -j2
make install

cd ..