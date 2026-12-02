#!/bin/bash
# Build and test a GFE package in the current directory.
# Env: FC (required), GFE_DEPS (space-separated GFE repos to prebuild),
#      GFE_DEPS_CMAKE_OPTIONS, CMAKE_OPTIONS, RUN_TESTS (true/false)
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
GFE_INSTALL_DIR=${GFE_INSTALL_DIR:-${HOME}/Software/GFE}

if [ -n "${GFE_DEPS:-}" ]; then
   # shellcheck disable=SC2086
   GFE_INSTALL_DIR="${GFE_INSTALL_DIR}" bash "${SCRIPT_DIR}/ci-install-gfe.bash" ${GFE_DEPS} -- ${GFE_DEPS_CMAKE_OPTIONS:-}
fi

# shellcheck disable=SC2086
cmake -B build \
   -DCMAKE_Fortran_COMPILER="${FC}" \
   -DCMAKE_INSTALL_PREFIX="${PWD}/install" \
   -DCMAKE_PREFIX_PATH="${GFE_INSTALL_DIR}" \
   ${CMAKE_OPTIONS:-}
cmake --build build --parallel 4

if [ "${RUN_TESTS:-true}" = "true" ]; then
   cmake --build build --parallel 4 --target tests || ctest --test-dir build --parallel 1 --output-on-failure --repeat until-pass:4
fi
