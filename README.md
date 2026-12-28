# Pi-Home-OS ![Raspberry Pi Images](https://github.com/msmouni/pi-home-os/actions/workflows/github-actions.yml/badge.svg)

Pi-Home OS is the main [Buildroot](https://buildroot.org/) based system for the Pi-Home project.

It provides a lightweight Linux environment for Raspberry Pi and integrates the different Pi-Home services:

* [pi-home-hub](https://github.com/msmouni/pi-home-hub) — collects the data of the sensors and Zigbee devices, and shares it with the other services.
* [pi-home-dashboard](https://github.com/msmouni/pi-home-dashboard) — provides the web interface for monitoring sensors and controlling devices.
* [pi-home-display](https://github.com/msmouni/pi-home-display) — handles the small I²C displays (OLED and LCD).
* [pi-home-lafvin-ui](https://github.com/msmouni/pi-home-lafvin-ui) — provides the LVGL-based graphical interface for the Lafvin SPI display.
* [libsensors](https://github.com/msmouni/libsensors) — sensor drivers, used by the ESP32 nodes ([sensors-node](https://github.com/msmouni/sensors-node)).

The system combines Wi-Fi sensors, Zigbee devices, web monitoring, device control, and physical displays into a single embedded home monitoring and automation platform.

<p align="center">
  <img src="docs/display.gif" alt="System status, sensor charts and Zigbee devices on the Lafvin touchscreen" width="568"><br>
  <em>Touchscreen (pi-home-lafvin-ui)</em>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/msmouni/pi-home-dashboard/main/docs/dashboard.gif" alt="Sensor charts, Zigbee devices and camera in the dashboard" width="800"><br>
  <em>Web interface (pi-home-dashboard)</em>
</p>

## SSH

Connecting to the Pi with SSH requires a key, passwords are refused. Before building the image, add your public key to it:

```sh
mkdir -p buildroot_external/rootfs_overlay/root/.ssh
cp ~/.ssh/id_ed25519.pub buildroot_external/rootfs_overlay/root/.ssh/authorized_keys
```

This file is ignored by git. The root password (`root`) only works with a keyboard or a serial cable connected to the Pi.
