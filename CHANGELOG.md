# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

Unreleased changes will be displayed here upon implementation.

## [3.0.0] - 2026-12-16

### Breaking Changes

- Removed support for OTP 25 and 26 and for Elixir 1.16 and older. Elixir 1.17 and OTP 27 are the minimum now.
- Removed support for Req 0.3. Req 0.5 is the minimum now.

### Added

- Support for Req 0.6 and 0.7.

### Changed

- Requires `nimble_csv` 1.3 or later (was pinned to 1.2.x). Version 1.3.1 fixes CVE-2026-143855.
- The HTTP action passes Req's `:redirect` option instead of the deprecated `:follow_redirects`, so Req no longer
  warns about it on every request.
- The environment variable that pins the Req version in CI is now `WORKFLOW_ENGINE_REQ_VERSION` (was
  `BX_CI_REQ_VERSION`).

## [2.1.0] - 2026-05-20

### Added

- New `WorkflowEngine.Auth` behaviour for providing authentication to workflow actions.
- `auth` field on `WorkflowEngine.State` to configure the auth callback module at runtime.
- HTTP action now resolves auth via the configured callback before each request.

## [2.0.0] - 2025-06-16

### Breaking Changes

- The BOX-ID internal actions `api` and `document_ai` have been moved to a separate repository.
  Use the `http` action with the appropriate endpoint instead.

## [1.1.1] - 2025-05-22

### Fixed

- Type declaration for the `evaluate` function

## [1.1.0] - 2024-11-25

### Added

- Support for Req 0.5.x
- Pipeline for tests

### Changed

- Updated Elixir version to 1.17 and Erlang to 27

### Deprecated

- Support for Req 0.3.x (Note that, unrelated to the changes in this library, a warning will be
  logged on every request if used together with Finch >= 0.17)

[unreleased]: https://github.com/box-id/workflow_engine/compare/3.0.0...HEAD
[3.0.0]: https://github.com/box-id/workflow_engine/compare/2.1.0...3.0.0
[2.1.0]: https://github.com/box-id/workflow_engine/compare/2.0.0...2.1.0
[2.0.0]: https://github.com/box-id/workflow_engine/releases/tag/2.0.0
[1.1.0]: https://github.com/box-id/workflow_engine/releases/tag/1.1.0
[1.1.1]: https://github.com/box-id/workflow_engine/releases/tag/1.1.1
