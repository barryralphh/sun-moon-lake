# Sun and Moon

A 3D mountain lake at dusk with the sun and the moon in one sky. Written in [Blood](https://github.com/anomalyco/blood),
path traced by [Bloodshot](https://github.com/anomalyco/bloodshot), rendered on GitHub Actions.

## How to use it
- Look test: each line in `variants.txt` is one frame, `name|setting=value ...`. Push it and 20 runners render 20 frames into a contact sheet.
- Film: push a change to `.github/workflows/film.yml` or start it by hand. 150 frames are split across 20 runners.

## This produces the best result
`sun_el=2 moon_size=6 moon_light=6 clouds=0.4 wind=4 haze=0.8 exposure=1.2 camera_y=4.5 lens=26`
(now the defaults in `sunmoon.blood`).

## What changes what
| Setting | Effect | Verdict |
|---|---|---|
| `sun_el` low (1 to 2) | Orange and pink sky | best |
| `sun_el` 18 | Flat daylight, big star glare | avoid |
| `clouds` 0.4 | Clouds with shape; above 0.6 they smear into a ceiling | 0.4 |
| `wind` 4 to 5 | Visible ripples; 0.6 looks like glass | 4 |
| `moon_light` 6 | Snow and ridges show up | 6 |
| `moon_size` 6 | Moon reads clearly | 6 |
| `moon_phase` 0.3 | Clean crescent | optional |
| `haze` 0 | Forest becomes a black cutout | 0.8 |
| `camera_y` 4.5 | Shows the grass and shore; 1.3 gives a black slab | 4.5 |
| `turbidity`, `lens` 32 | Small difference | unchanged |

Single 720p frames took 43 to 77 s on GitHub runners (CPU path tracing, 24 samples).
Not compared against Blender on the same scene, so no speed claim either way.
