# Change Log

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- Upgrade `fortran-lang/setup-fortran` to `v2.0.0-beta.20` and bump default Intel oneAPI to `2026.3` (Intel MPI `2021.20` on Linux, `ifx` `2026.3.0` on Windows).
- Use ` - ` instead of ` / ` in `GNU` and `LFortran` matrix job names in `build-test.yml` so the GitHub Actions reusable-workflow sidebar shows the OS alongside the compiler.
- Upgrade `fortran-lang/setup-fortran` to `v2.0.0-beta.19` (updating default `lfortran-version` to `0.70.1`).
  - NOTE: `lfortran` 0.71.0 has a bug with GFE: https://github.com/lfortran/lfortran/issues/20912
- Replace the Docker-based `Nvidia` job (`nvhpc-image`) with native `ubuntu-24.04` `nvfortran-ng` (`26.11ng`) via `fortran-lang/setup-fortran@v2.0.0-beta.19` (building and caching OpenMPI when `mpi: true`).
- Replace the Linux `Flang` Docker container job (`gmao/llvm-flang-openmpi:23`) with `ubuntu-24.04` `flang` 23 via `fortran-lang/setup-fortran@v2` in the main matrix (building and caching OpenMPI like `macos-26 / flang`).
- Upgrade `fortran-lang/setup-fortran` from `v1` to `v2.0.0-beta.18` (using canonical compiler names `gfortran`/`ifx`, `flang` version `latest` on `macos-26`, and dropping the redundant `msvc-dev-cmd` step on Windows Intel).

### Added

- Add `LFortran` job to `build-test.yml` (`ubuntu-24.04` and `macos-26`, `lfortran` 0.70.1, `-DSKIP_OPENMP=ON`, enabled by default via `lfortran: true`) and static MPICH support (`5.0.2`) in `scripts/ci-install-mpi.sh`.

### Fixed

- Patch OpenMPI's `libtool` `FC` tag on macOS when building with `flang` so shared Fortran libraries link with `clang` (fixing `flang-23` rejecting `-framework` / `-compatibility_version`).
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
