# Changelog

## [0.1.0] - 2026-12-08

### Added
- **Flutter Control Center UI**: Added a modular Flutter interface (`lib/models/`, `lib/services/`, `lib/screens/`) for interactive pricing calculations and SDK synchronization while keeping Python as the Single Source of Truth.
- **Non-Interactive JSON Mode**: Added `--json` CLI flag support to `engine/engine.py` for programmatic integration with external UIs and services.
- **Project & Contribution Standards**: Added multi-platform `.gitignore` rules (Python, Dart/Flutter, Go) and `CONTRIBUTING.md`.

### Changed
- **Repository & SDK Layout**: Promoted Flutter project structure to root and moved core engine and generated SDKs to `engine/engine.py`, `sdk/go/pricing_engine.go`, and `sdk/flutter/pricing_engine.dart`.

## [0.0.3] - 2026-09-08

### Added
- **Cross-Platform Code Generation**: Automated synchronization and generation of Go (`go/pricing_engine.go`) and Flutter/Dart (`flutter/pricing_engine.dart`) engines directly from the core Python script, enforcing a strict Single Source of Truth across multi-platform services.

## [0.0.2] - 2026-07-23

### Added
- **Extended Pricing Parameters**: Added support for supplier discounts (`supplier_discount`), customer discounts (`customer_discount`), Value Added Tax (`vat`), and Corporate Social Responsibility (`csr`) to the core calculation engine (`engine.py`).
- **Transparency & Reporting**: Included explicit breakdown for VAT and CSR amounts in the engine's output dictionary and CLI results.
- **CLI Enhancements**: Updated interactive command-line interface to accept optional financial adjustments with sensible defaults.

## [0.0.1] - 2026-06-22

### Added
- **Core Engine (`engine.py`)**: Implementation of the smart pricing formula incorporating:
  - USD inflation adjustment (`price_usd_adjusted`)
  - Compound holding and warehouse costs over time `t` (`price_with_holding_cost`)
  - Commercial profit margin integration (`price_with_profit`)
  - Platform fees and tax adjustments (`final_selling_price`)
- **Interactive CLI**: Added user input prompts with fallback to default mobile pricing example.
- **Documentation**: Initial project documentation and configuration files.
