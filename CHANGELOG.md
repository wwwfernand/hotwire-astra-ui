# Changelog

All notable changes to this project will be documented in this file.

The format is based on Keep a Changelog, and this project adheres to Semantic Versioning.

## [Unreleased]

### Added
- Initial release scaffolding.
- Importmap pin for the modal controller with a back-compat alias.
- Generator auto-registers the Stimulus controller.
- Modal accessibility attributes and focus handling.
- Base stylesheet and modal component structure.

### Changed
- Modal animations are driven by CSS variables and read by JavaScript for timing.
- Backdrop and container styles are separated for correct layout and animation.

### Fixed
- Focus restoration when closing modals.
