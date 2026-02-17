#!/bin/bash

here="`pwd`"
topdir="`dirname ${here}`"
openshmem_version="1.0.3"
srcdir="${topdir}/osss-ucx-openshmem-${openshmem_version}"
outfile="${here}/configure.out"

prefix="/usr/local"
libdir="${prefix}/lib64"
localstatedir="/var"

export CC="/usr/bin/gcc"
export CXX="/usr/bin/g++"
export CPPFLAGS="-D_GNU_SOURCE -D_XOPEN_SOURCE=700"
export CFLAGS="-g -O2 -std=c99"
export CXXFLAGS="-g -O2 -std=c++17"

cat /dev/null > ${outfile}

chmod 0755 ${srcdir}/configure

${srcdir}/configure \
  --prefix=${prefix} \
  --libdir=${libdir} \
  --localstatedir=${localstatedir} \
  --disable-dependency-tracking \
  --disable-silent-rules \
  --enable-experimental \
  --enable-pshmem \
  --enable-aligned-addresses \
  --enable-threads \
  --enable-cxx \
  --with-pic \
  --with-gnu-ld \
  --with-pmix="/usr" \
  --with-ucx="/usr"  >> ${outfile} 2>&1


