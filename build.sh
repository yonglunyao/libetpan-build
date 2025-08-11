#!/bin/bash
# 编译前需要先将build_config.sh中${OHOS_NATIVE_HOME}更改为本机openharmony native SDK路径

git clone -b openssl-3.0.16 https://github.com/openssl/openssl.git
bash build_openssl.sh

git clone -b cyrus-sasl-2.1.28 https://github.com/cyrusimap/cyrus-sasl.git
bash build_sasl.sh

git clone -b 1.9.4 https://github.com/dinhvh/libetpan.git
# 修改代码
cp -f ./patch/libetpan/src/low-level/smtp/mailsmtp.c libetpan/src/low-level/smtp/mailsmtp.c
bash build_libetpan.sh
