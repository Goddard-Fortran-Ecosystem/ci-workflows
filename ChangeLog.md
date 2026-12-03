# Change Log

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- Build OpenMPI with the runner's C compiler (clang / gcc-14), not gcc 16, which fails on OpenMPI 5.0.10.

### Added

- gfortran-16 on ubuntu-24.04, macos-15 and macos-26 in the default GNU matrix (installed via fortran-lang/setup-fortran if the runner lacks it).
- `gnu-version` input (windows.yml), default 15: MinGW gfortran 16.1 fails yaFyaml `test_at_sequence_fail_out_of_bounds`.
- `two-pass` input (build-test.yml, windows.yml): configure+install twice for the GFE superbuild.
- changelog.yml accepts both `Skip Changelog` and `skip changelog` labels.
- Reusable workflow `build-test.yml`: Linux/macOS build and test with GNU, Intel ifx, NVHPC and LLVM Flang 23
- Reusable workflow `windows.yml`: Windows build and test with MinGW gfortran and ifx
- Reusable workflow `changelog.yml`: changelog enforcer
- Scripts `ci-build.sh`, `ci-install-gfe.bash` (supports `name@ref`) and `ci-install-mpi.sh`
