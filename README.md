# AI Security Camera

An affordable, intelligent security camera monitoring and alerting pipeline built around MQTT and Node-RED.

## Project Structure

- `flows/security-camera-fresh.json` — Node-RED flow (`Security Camera - Fresh`) that connects to a local MQTT broker (`127.0.0.1:1883`), subscribes to `security/camera/detection` (QoS 1), and outputs detection payloads to the `Camera Alerts` debug node.
- `scripts/setup-node-red-fresh.ps1` — PowerShell helper that backs up `%USERPROFILE%\.node-red\flows.json` and disables all flow tabs except `Security Camera - Fresh`.

## Quick Start

1. Import `flows/security-camera-fresh.json` into Node-RED and deploy it.
2. Stop Node-RED (`Ctrl+C` in its terminal) and run the helper script if you want to isolate the `Security Camera - Fresh` tab:
   ```powershell
   .\scripts\setup-node-red-fresh.ps1
   ```
3. Restart Node-RED:
   ```powershell
   node-red.cmd
   ```
4. Publish person-detection events to the MQTT topic `security/camera/detection` on `127.0.0.1:1883`.

## License

This project is licensed under the MIT License — see [LICENSE](LICENSE) for details.
