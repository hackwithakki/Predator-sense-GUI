# Predator-Sense-GUI

Linux System Monitor & Control Application for Acer Predator Laptops, redesigned to match the official Acer PredatorSense dark aesthetic.

![Fan Control](./Fan-screenshot.png)
![Keyboard RGB](./keyboard-screenshot.png)

## Requirements

[Linuwu-Sense Kernel Module](https://github.com/0x7375646F/Linuwu-Sense)

## Features

- **Thermal Management**: Real-time CPU and GPU temperature monitoring with manual Fan Control.
- **Profiles**: Switch between performance profiles (Quiet, Balanced, Heavy, Turbo).
- **Keyboard RGB**: 4-Zone RGB customization with custom color picker, brightness control, and preset effects (Cyan Static, Rainbow Wave, Red Breathing).
- **Battery Management**: Battery Limiter (80%), Calibration, and offline USB Charging control.
- **Advanced Settings**: Toggle Hyperthreading and Turbo Boost.
- **Miscellaneous**: Control LCD Overdrive, Boot Animation Sound, and Backlight Timeout.

## Build

```bash
git clone https://github.com/hackwithakki/Predator-sense-GUI
cd Predator-sense-GUI
mkdir build
cd build
cmake ..
cmake --build .
sudo ./Predator-Sense
```

## Todo

- [ ] Support all features in Linuwu-Sense Module
- [ ] Add system monitoring capabilities

### Special thanks to [0x7375646F](https://github.com/0x7375646F/Linuwu-Sense) for the Linuwu-Sense Kernel Module
