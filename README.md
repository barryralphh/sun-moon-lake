# Sun and Moon

A 3D mountain lake at dusk with the sun and the moon in one sky. Written in [Blood](https://github.com/anomalyco/blood),
path traced by [Bloodshot](https://github.com/anomalyco/bloodshot), rendered on GitHub Actions.

## How to use it
Each line in `variants.txt` is one frame: `name|setting=value ...`. Push a change and 20 runners render 20 frames.
The labelled contact sheet lands in Releases as `sheet.jpg`.

## Round 1: what changes what
One setting changed per frame. 720p, 24 samples, 44-66 s per frame on a runner.

| Change | Effect | Kept |
|---|---|---|
| `sun_el` 7 to 1.5 | Pink and orange sky, the most colour of any change | 3 |
| `sun_el` 18 | Flat daylight, big star glare | no |
| `clouds` 0.68 | Much more depth and drama in sky and water | 0.5 |
| `wind` 6 | Ripples look like real water; 0.6 looks like glass | 3.5 |
| `moon_light` 5 | Snow and mountain ridges show up | 4 |
| `moon_size` 7 | Moon reads clearly | 5 |
| `haze` 0 | Forest turns into a black cutout, so haze is needed | 0.8 |
| `turbidity` 7, `exposure` | Small differences | unchanged |
| `camera_y` 1.3 | The near bank fills the frame as a flat black slab | no |

Fixed after round 1: the moon's dark side drew as a black blob. Added grass on the near bank.

## Round 2
The new base is the kept column. Results after review.
