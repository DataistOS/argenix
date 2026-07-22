# Changelog

All notable changes to the **Argenix** project will be documented in this file.

## [0.0.1] - 2026-06-22

### Added
- **Core Engine (`engine.py`)**: Implementation of the smart pricing formula incorporating:
  - USD inflation adjustment (`price_usd_adjusted`)
  - Compound holding and warehouse costs over time `t` (`price_with_holding_cost`)
  - Commercial profit margin integration (`price_with_profit`)
  - Platform fees and tax adjustments (`final_selling_price`)
- **Interactive CLI**: Added user input prompts with fallback to default mobile pricing example.
- **Documentation**: Initial project documentation and configuration files.
