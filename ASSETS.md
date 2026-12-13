# Assets

Where each asset in Zhoenus that Jay Lauffer did not make himself came from, and its license, for gamerl's reviewers (the setup guide, section 8: every asset is the author's own, AI-generated with a tool whose terms allow commercial use, or free under a license that allows commercial use and shipping inside a product that is sold or licensed).

**This is a first draft, written from file names alone.** No row below has been confirmed: the Source and License columns say what the names suggest, and every row marked *to confirm* needs Jay's answer (and a link to the page that states the license) before the game's tasks are used. Anything that turns out to be paid for, personal-use only, non-commercial, share-alike or copied from another work has to be replaced or removed.

## Not made by hand, or not known to be

| Asset | Where | Source (as the names suggest) | License | Status |
|---|---|---|---|---|
| Exo font family, 18 styles | `Content/Fonts/exo/` | Exo, by Natanael Gama | SIL Open Font License 1.1, if it is the Google Fonts release. The OFL keeps the font itself under the OFL; ask the admin whether that counts as share-alike. | to confirm |
| Mikodacs, Mikodacs PCS | `Content/Fonts/Mikodacs/` | A free-font site download (the `-vp2L`, `-wAv9` suffixes) | unknown: many such fonts are free for personal use only | to confirm |
| Yokawerad | `Content/Fonts/Yokawerad/` | A free-font site download (`-E974`) | unknown | to confirm |
| Zantroke | `Content/Fonts/Zantroke/` | A free-font site download (`-gmR5`) | unknown | to confirm |
| In-world video clips, 220 files | `Content/Movies/*.mp4` | AI-generated video (the names follow a video generator's export pattern: `Blend Video`, `remix`, `simple_compose`, `storyboard`) | the generator's terms of use | to confirm: which tool, and that its terms allow commercial use |
| Generated images, 1,901 files | `Assets/*.png` (not in the game's `Content/`) | AI-generated images (index-and-seed file names) | the generator's and its model's terms | to confirm: which tool and model |
| `00099-1193755795` | `Content/Textures/` | One of the generated images above | as above | to confirm |
| `captain-america` | `Content/Textures/` | unknown; the name is another work's character | unknown | to confirm, or remove |
| `T_ky_auraWallWhite_4x4`, `T_ky_noise` | `Content/Textures/` | unknown; the `T_ky_` prefix looks like a third-party effects pack | unknown | to confirm, or remove |
| `tigers-2`, `ninja-juice`, `eddie16a`, `zhoenus-eddie-*`, `noaheungieryan` | `Content/Textures/` | unknown | unknown | to confirm |
| `artworks-0000*-t200x200`, 5 images | `Content/Textures/` | SoundCloud track artwork thumbnails | Jay's own, if they are his tracks' artwork | to confirm |
| Songs, 10 tracks | `Content/Sound/Game/` | unknown; believed Jay's own music (soundcloud.com/jaylauffer) | Jay's own, if so | to confirm, each track |
| Lobby music, 4 tracks | `Content/Sound/Lobby/`, `Music/Lobby/*.wav` | unknown; believed Jay's own | Jay's own, if so | to confirm, each track |

## Engine content

Fine as they are (the guide allows an engine's bare template and its built-in resources):

- `Content/Flying/`: Unreal Engine's Flying template (meshes, materials, `TwinStickFire` audio), with Jay's own additions (`DonutFlyer/`, `zhoenus-ship-tex1`).
- `Content/Geometry/Meshes/` (`1M_Cube`, `1M_Cube_Chamfer`, `TemplateFloor`, `CubeMaterial`): Unreal Engine template content.
- `/Engine/VREditor/Sounds/UI/Click_on_Button`: an engine sound, used by reference.

## Jay's own

Everything else, as far as the names show: the photographs and scans in `Content/Textures/` (`DSCN*`, `IMAGE_*`, `IMG_*`, `PICT*`, `2014*`, `iphone5_*`, `notebook*`, `1385870*`, `fracbak3`), the artwork (`raven_swift_by_jaylauffer`, `the_jesus_mushroom_by_jaylauffer`, `ugly-bubble-thumb*`, the Run Rong Games logos, the Zhoenus icons, the splash), the goal mesh (`Art/GoalFix/`), the materials, effects, blueprints, maps and sky, and all the code.
