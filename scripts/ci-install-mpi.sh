#!/bin/sh
# source: mpi4py
# https://github.com/mpi4py/mpi4py/blob/master/conf/travis/install-mpi.sh

set -e

MPI_IMPL="$1"
MPI_VER="$2"
shift 2

if [ -d "${HOME}/local/${MPI_IMPL}/bin" ]; then
   echo "Using cached ${MPI_IMPL} directory"
   exit 0
fi

case "${MPI_IMPL}" in
   openmpi)
      mkdir -p "${HOME}/MPI/src/openmpi" && cd "${HOME}/MPI/src/openmpi"
      wget --no-check-certificate "https://download.open-mpi.org/release/open-mpi/v${MPI_VER%.*}/openmpi-${MPI_VER}.tar.bz2"
      tar xjf "openmpi-${MPI_VER}.tar.bz2" && rm "openmpi-${MPI_VER}.tar.bz2"
      cd "openmpi-${MPI_VER}"
      ./configure --prefix="${HOME}/local/openmpi" --disable-wrapper-rpath --disable-wrapper-runpath --with-hwloc=internal --with-libevent=internal "$@"
      if [ "$(uname -s)" = "Darwin" ]; then
         case "${FC:-}" in
            *flang*)
               # flang-23 rejects Darwin ld flags (-framework, -compatibility_version); link Fortran dylibs via clang
               sed -i.bak '/### BEGIN LIBTOOL TAG CONFIG: FC/,/### END LIBTOOL TAG CONFIG: FC/ s/^CC="[^"]*"/CC="clang"/' libtool
               ;;
         esac
      fi
      make -j 4
      make install-strip
      cd .. && rm -r "openmpi-${MPI_VER}"
      ;;
   mpich)
      mkdir -p "${HOME}/MPI/src/mpich" && cd "${HOME}/MPI/src/mpich"
      curl -fsSLO "https://www.mpich.org/static/downloads/${MPI_VER}/mpich-${MPI_VER}.tar.gz"
      tar xzf "mpich-${MPI_VER}.tar.gz" && rm "mpich-${MPI_VER}.tar.gz"
      cd "mpich-${MPI_VER}"
      ./configure --prefix="${HOME}/local/mpich" "$@"
      make -j 4
      make install
      cd .. && rm -r "mpich-${MPI_VER}"
      ;;
   *)
      echo "Unsupported MPI implementation: ${MPI_IMPL}" >&2
      exit 1
      ;;
esac
