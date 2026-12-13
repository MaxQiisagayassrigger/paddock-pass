# Paddock Pass

An F1 career game with driveable 3D races. You take a seat on the real grid, run 24-round seasons, and either simulate each session or drive it yourself on real circuit layouts.

Unofficial fan game. It is not affiliated with or endorsed by Formula 1, the FIA, or any team or driver. Driver ratings and results are simulated.

## Play

Open `paddock-pass.html` in a desktop browser (Chrome, Edge, Safari or Firefox). It needs an internet connection the first time, because it loads the 3D library (three.js r128) from cdnjs and its fonts from Google Fonts. Your career is saved in that browser's local storage.

Published version: https://claude.ai/artifact/A5XuyBS5DdLPFrhnFxT7pW

### Driving controls

| Input | Action |
|---|---|
| W / ↑ | Throttle |
| S / ↓ | Brake (hold at a standstill to reverse) |
| A D / ← → | Steer |
| Shift / Space | ERS boost |
| P, then 1 / 2 / 3 | Request a pit stop, then pick Soft / Medium / Hard |
| C | Camera: chase, onboard, TV |
| R | Reset the car onto the track |
| Esc | Pause |
| Gamepad | RT/LT pedals, left stick steers, A boost, X box, Y camera, Start pause |

## Files

| Path | What it is |
|---|---|
| `paddock-pass.html` | Standalone game. Open this one. |
| `build.sh` | Rebuilds `paddock-pass.html` from `src/` |
| `src/` | The source in 12 parts, joined in numeric order |
| `data/f1-circuits.geojson` | Raw circuit outlines used to generate `src/07-circuit-layouts.html` |
| `data/LICENSE-f1-circuits.md` | Licence for the circuit data |

### Source parts

1. `01-shell-and-styles.html`: page title, fonts, three.js script tag, design tokens and styles, page containers
2. `02-teams-drivers-circuits.html`: 2026 teams and drivers, junior driver pool, 24-round calendar, save/load, standings
3. `03-race-sim-engine.html`: simulated practice, qualifying (Q1–Q3) and lap-by-lap races
4. `04-results-and-seasons.html`: points, reputation, development points, contract offers, driver market, retirements
5. `05-career-views.html`: new career setup, paddock, standings, calendar and career screens
6. `06-weekend-views.html`: practice, qualifying, strategy, live race, debrief and season review screens
7. `07-circuit-layouts.html`: centrelines for all 24 circuits, in metres
8. `08-drive-track-and-car.html`: spline smoothing, racing line, braking-point speed profile, 3D car model
9. `09-drive-world-hud-input-audio.html`: 3D track and scenery, HUD markup, keyboard/gamepad/touch input, engine sound
10. `10-drive-physics-and-ai.html`: player car physics, tyre wear, track limits, lap timing, AI driving and overtaking
11. `11-drive-loop-and-panels.html`: game loop, start lights, cameras, HUD updates, menus, results, career hooks
12. `12-controller-and-boot.html`: click actions, race clock, start-light overlay, startup

After editing anything in `src/`, run `./build.sh`.

## Credits

Circuit layouts: [bacinger/f1-circuits](https://github.com/bacinger/f1-circuits), MIT licence, © Tomislav Bacinger.
3D rendering: [three.js](https://threejs.org) r128, MIT licence.

## Contributing

Contributions are welcome: bug fixes, features, cars, circuits and balancing. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Code is released under the [MIT License](LICENSE). Circuit data keeps its own MIT licence (see `data/`).
