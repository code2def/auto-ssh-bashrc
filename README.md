# auto-ssh-bashrc
Bashrc + Expect script for auto SSH login with device patterns

# Auto SSH Bashrc Script

This script demonstrates how to use `command_not_found_handle` with Expect
to automatically SSH into devices based on naming patterns.

## Usage
- Copy function into your `~/.bashrc`
- Replace `<YOUR_PASSWORD>` with your actual password
- Supported patterns:
  - `XXX-SC-XXXXX` → expands to `lo0-xxx-sc-xxxxx.etherline.example.net`
  - `XXX-CA-XXXXX` → expands to `xxx-ca-xxxxx.lanlink.example.net`
  - `AR*`, `SR*`, `AG*`, `10.*` → direct SSH

## License
MIT License
