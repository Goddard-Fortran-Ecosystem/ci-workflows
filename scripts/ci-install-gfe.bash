#!/bin/bash
# Clone, build and install GFE packages (tests off) into GFE_INSTALL_DIR.
# Usage: ci-install-gfe.bash repo1 repo2 ... [-- extra cmake args]
# Each repo may be given as name or name@ref (branch/tag).
set -euo pipefail

GFE_DIR=${GFE_DIR:-${HOME}/gfe}
GFE_INSTALL_DIR=${GFE_INSTALL_DIR:-${HOME}/Software/GFE}
mkdir -p "${GFE_DIR}" "${GFE_INSTALL_DIR}"

repos=()
while [ $# -gt 0 ] && [ "$1" != "--" ]; do repos+=("$1"); shift; done
[ "${1:-}" = "--" ] && shift

for spec in "${repos[@]}"; do
   repo=${spec%%@*}
   ref_args=()
   [ "${spec}" != "${repo}" ] && ref_args=(--branch "${spec#*@}")
   # ${a[@]+...} form: macOS bash 3.2 treats empty arrays as unset under set -u
   git clone --depth 1 ${ref_args[@]+"${ref_args[@]}"} "https://github.com/Goddard-Fortran-Ecosystem/${repo}.git" "${GFE_DIR}/${repo}"
   cmake -S "${GFE_DIR}/${repo}" -B "${GFE_DIR}/${repo}/build" \
      -DCMAKE_Fortran_COMPILER="${FC}" \
      -DCMAKE_INSTALL_PREFIX="${GFE_INSTALL_DIR}" \
      -DCMAKE_PREFIX_PATH="${GFE_INSTALL_DIR}" \
      -DENABLE_TESTS=OFF \
      "$@"
   cmake --build "${GFE_DIR}/${repo}/build" --parallel 4 --target install
done
