#!/bin/bash

here="`pwd`"
topdir="`dirname ${here}`"
openshmem_version="1.0.4"
srcdir="${topdir}/osss-ucx-openshmem-${openshmem_version}"
destdir="${topdir}/install-openshmem-${openshmem_version}"
libdestdir="${destdir}/usr/local/lib64"
pkgdestdir="${libdestdir}/pkgconfig"
pkgconfigdir="${topdir}/pkgconfig"
outfile="${here}/install-osss-ucx.out"
rc=$?

if [ ! -d ${destdir} ] ; then
  mkdir -p ${destdir}
fi

export CC="/usr/bin/gcc"
export CXX="/usr/bin/g++"
export CPPFLAGS="-D_GNU_SOURCE -D_XOPEN_SOURCE=700"
export CFLAGS="-g -O2 -std=c99"
export CXXFLAGS="-g -O2 -std=c++17"

cat /dev/null > ${outfile}

export DESTDIR=${destdir}
gmake DESTDIR=${DESTDIR} install >> ${outfile} 2>&1
rc=$?

if [ ${rc} -ne 0 ] ; then
  echo "Install of osss-ucx FAILED."
  exit 1
else
  echo "Install of osss-ucx OK."
fi

if [ -f ${pkgconfigdir}/oshmem.pc ] ; then
  cp -f ${pkgconfigdir}/oshmem.pc ${pkgdestdir}
else
  echo "Cannot find oshmem.pc in the expected directory."
  exit 1
fi

