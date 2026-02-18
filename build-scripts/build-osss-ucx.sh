#!/bin/bash

here="`pwd`"
topdir="`dirname ${here}`"
openshmem_version="1.0.4"
srcdir="${topdir}/osss-ucx-openshmem-${openshmem_version}"
outfile="${here}/build-osss-ucx.out"
njobs=4
rc=0

export CC="/usr/bin/gcc"
export CXX="/usr/bin/g++"
export CPPFLAGS="-D_GNU_SOURCE -D_XOPEN_SOURCE=700"
export CFLAGS="-g -O2 -std=c99"
export CXXFLAGS="-g -O2 -std=c++17"

cat /dev/null > ${outfile}

gmake -j${njobs} >> ${outfile} 2>&1
rc=$?

if [ ${rc} -ne 0 ] ; then
  echo "Build of osss-ucx FAILED."
  exit 1
else
  echo "Build of osss-ucx OK."
fi


