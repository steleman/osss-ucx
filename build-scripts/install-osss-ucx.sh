#!/bin/bash

here="`pwd`"
topdir="`dirname ${here}`"
openshmem_version="1.0.3"
srcdir="${topdir}/osss-ucx-openshmem-${openshmem_version}"
destdir="${topdir}/install-openshmem"
outfile="${here}/install-osss-ucx.out"

export CC="/usr/bin/gcc"
export CXX="/usr/bin/g++"
export CPPFLAGS="-D_GNU_SOURCE -D_XOPEN_SOURCE=700"
export CFLAGS="-g -O2 -std=c99"
export CXXFLAGS="-g -O2 -std=c++17"

cat /dev/null > ${outfile}

gmake DESTDIR=${destdir} install >> ${outfile} 2>&1

