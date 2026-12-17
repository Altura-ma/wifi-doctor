# Wi-Fi Doctor for Mac: why is my Wi-Fi slow?

**One command tells you why your Wi-Fi is slow or drops, and exactly what to change on your router.** It finds the least crowded channel, checks signal and noise, separates Wi-Fi problems from internet-provider problems, and runs Apple's speed test. No sudo, no install, no dependencies.

[![test](https://github.com/Altura-ma/wifi-doctor/actions/workflows/test.yml/badge.svg)](https://github.com/Altura-ma/wifi-doctor/actions/workflows/test.yml)
[![macOS](https://img.shields.io/badge/macOS-13%2B-black)](#requirements)
[![License: MIT](https://img.shields.io/badge/license-MIT-lightgrey)](LICENSE)

```bash
curl -fsSL https://raw.githubusercontent.com/Altura-ma/wifi-doctor/main/wifi-doctor | bash
```

```
Your connection
  Band           5 GHz, channel 44, 80 MHz, 802.11ax
  Signal         -50 dBm (excellent), noise -88 dBm, SNR 38 dB
  Link rate      864 Mbps

Neighbors on 5 GHz
  Seen           4 networks visible, 2 overlap your channel 44 (congestion score 4)
  Best channel   52 (score 0)

Stability (10 pings each)
  Router         loss 0.0%, avg 16.755 ms, jitter 3.625 ms
  Internet       loss 0.0%, avg 105.190 ms, jitter 21.249 ms

What to do (most important first)
  ! Channel 44 is crowded. In your router's Wi-Fi settings, set the 5 GHz channel to 52 instead of Auto.
  · Security is WPA2. If all your devices support it, choose WPA2/WPA3 mixed mode in the router.
```

> ⭐ If it fixed your Wi-Fi, **star the repo** so the next person with slow Wi-Fi finds it.

## Why

Routers ship with the channel on *Auto*, and Auto often picks the same channel as every neighbor. In an apartment building that alone can cost you most of your speed and cause random drops. The fix takes 30 seconds in the router settings, but nobody tells you which channel to pick. On a real home network, moving from Auto to the channels this script suggests took packet loss from 4% to 0%.

## What it checks

| Check | How | What you get |
|---|---|---|
| Signal and noise | Apple's Wi-Fi report (`system_profiler`) | Rating, SNR, advice on router placement |
| Channel congestion | Every visible network, weighted by signal, with real channel overlap (20/40/80/160 MHz) | The least crowded channel for your band |
| Wi-Fi vs internet | Pings to your router and to 1.1.1.1 | Whether loss comes from your Wi-Fi or your provider |
| Speed and lag under load | Apple's `networkQuality` | Download, upload, responsiveness (bufferbloat) |
| Setup mistakes | Band, width, security, PHY mode | 2.4 GHz at 40 MHz, WEP or open network, legacy mode, VPN on, iPhone hotspot |

## Usage

```bash
# run once without installing
curl -fsSL https://raw.githubusercontent.com/Altura-ma/wifi-doctor/main/wifi-doctor | bash

# or keep it
curl -fsSLO https://raw.githubusercontent.com/Altura-ma/wifi-doctor/main/wifi-doctor && chmod +x wifi-doctor
./wifi-doctor            # full check, about 30 s
./wifi-doctor --quick    # skip the speed test
```

Run it where you usually use the Mac, not next to the router. Change one setting at a time, then run it again.

Exit code is `2` when something needs fixing.

## Privacy

Network names and MAC addresses are never printed, so you can paste the output in a forum. The only traffic is the pings and Apple's own speed test.

## Requirements

macOS 13 or newer (Intel or Apple silicon). Uses only tools that ship with macOS: `system_profiler`, `ping`, `route`, `networkQuality`.

## FAQ

**Should I use a DFS channel (52 to 144)?** Usually yes: they're the least crowded. The router waits about a minute at boot to check for radar, and very rarely switches channel if it detects one. If a device can't see your network afterwards, pick 36 to 48 or 149 to 161 instead.

**Why 1, 6 or 11 on 2.4 GHz?** They're the only three channels that don't overlap. Anything in between interferes with two of them.

**Where are my router settings?** Usually http://192.168.1.1 or http://192.168.0.1. The password is often on a sticker under the router.

## License

MIT. Built by [Driss Watremez](https://drisswz.fr) at [Altura](https://altura.ma).

<sub>Keywords: why is my wifi slow mac, best wifi channel mac, wifi analyzer mac free, wifi channel scanner macos, wifi keeps dropping mac, router channel recommendation, 5ghz dfs channel, wifi packet loss test</sub>
