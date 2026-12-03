# Change Log

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- Retry the compiler install once (after 2 minutes) when setup-fortran fails, e.g. the Ubuntu toolchain PPA returning 503.
- Build OpenMPI with the runner's C compiler (clang / gcc-14), not gcc 16, which fails on OpenMPI 5.0.10.

### Added

- Default GNU matrix is now ubuntu-24.04 gfortran-14/15/16, macos-15 gfortran-15, macos-26 gfortran-16, and macos-26 LLVM flang 23 (fewer macOS legs; macOS runners are the bottleneck). Compilers missing on the runner are installed via fortran-lang/setup-fortran; entries may set `toolchain` and `version`.
- `gnu-version` input (windows.yml), default 15: MinGW gfortran 16.1 fails yaFyaml `test_at_sequence_fail_out_of_bounds`.
- `two-pass` input (build-test.yml, windows.yml): configure+install twice for the GFE superbuild.
- changelog.yml accepts both `Skip Changelog` and `skip changelog` labels.
- Reusable workflow `build-test.yml`: Linux/macOS build and test with GNU, Intel ifx, NVHPC and LLVM Flang 23
- Reusable workflow `windows.yml`: Windows build and test with MinGW gfortran and ifx
- Reusable workflow `changelog.yml`: changelog enforcer
- Scripts `ci-build.sh`, `ci-install-gfe.bash` (supports `name@ref`) and `ci-install-mpi.sh`
