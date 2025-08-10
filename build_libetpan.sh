#!/bin/bash
ARCH=arm64-v8a
source build_config.sh $ARCH

lib_name=libetpan
project_root_dir=$(cd `dirname $0`; pwd)
code_dir=${project_root_dir}/${lib_name}
LIBS_DIR=$project_root_dir/.install
PREFIX=$LIBS_DIR/${lib_name}/$ARCH

OPENSSL_PATH=${LIBS_DIR}/openssl/$ARCH
SASL_PATH=${LIBS_DIR}/cyrus-sasl/$ARCH
echo ${SASL_PATH}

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
bash autogen.sh

./configure \
    --host=aarch64-linux \
    --build=x86_64-pc-linux-gnu \
    --prefix=${PREFIX} \
    --with-openssl=${OPENSSL_PATH} \
    --with-sasl=${SASL_PATH} \
    --with-sysroot=${SYS_ROOT}

make clean
make -j2
make install

cd ..