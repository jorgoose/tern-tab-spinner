# Tern Tab Spinner

A small [Tern](https://stencil.so/tern) plugin that sends a loading highlight, in your theme's accent color by default and configurable to any color, around the rounded-square edge of a working tab's existing icon in the **native left sidebar**. The square stays still; only the highlight travels. A tab waiting for your input gets a steady outline in your theme's warning color instead, so tabs that need you stand out from tabs that are busy. Idle tabs keep their original icon without an outline.

![Native sidebar tabs: working, waiting for input, idle](docs/preview.png)

No replacement sidebar, extra panes, title rewriting, keybindings, polling, processes, or network requests. Tern owns the activity state; the plugin only styles it. The existing gradient and attention indicators are left alone.

## Install

```sh
tern plugin install github.com/jorgoose/tern-tab-spinner
```

Changes load immediately; no Tern restart is needed. Enable side tabs with:

```sh
tern ctl tabs vertical
```

The plugin does not change your tab orientation or other preferences automatically.

To update an installed copy:

```sh
tern plugin install github.com/jorgoose/tern-tab-spinner --force
```

## Custom colors

| Variable | Colors | Default |
| --- | --- | --- |
| `--tab-spinner-color` | The moving highlight on working tabs | The theme's `--accent` |
| `--tab-spinner-waiting-color` | The steady outline on tabs waiting for input | The theme's `--warn` |

Set either on `:root` in a Tern CSS theme under `~/.config/tern/themes/<name>.css` (create the folder if needed), then select that theme in Settings → Appearance → Theme:

```css
:root {
    --tab-spinner-color: #a4459a;
    --tab-spinner-waiting-color: #f59e0b;
}
```

When building on an existing omp theme such as `zinc`, start the CSS theme with `@import "zinc";` so the rest of the palette stays the same.

Without these variables, the outlines follow the active theme, so switching themes recolors them too. To keep only the working spinner, set `--tab-spinner-waiting-color: transparent;`.

Tern watches the themes folder and applies CSS-theme changes live; no plugin reinstall or Tern restart is needed.

## Behavior

- A working tab gets a rounded-square outline, inset 3 px outside its icon, with a fading highlight that travels around the perimeter once per second. The outline scales with the interface font size.
- The outline stays aligned with the icon; neither the square nor the icon rotates.
- Clearing the working state removes the outline; the icon and tab layout stay intact.
- The highlight uses the CSS custom property `--tab-spinner-color`, falling back to Tern's `--accent` theme color.
- A tab waiting for your input (an agent asking a question or for approval, or a program reporting paused progress) gets a steady full outline in `--tab-spinner-waiting-color`, falling back to Tern's `--warn` theme color. It has no motion, so reduced motion leaves it unchanged. The outline stays until Tern clears the waiting state.
- With system reduced motion enabled, the highlight remains visible in a fixed position.
- Horizontal tabs are intentionally unchanged.

This is an activity indicator, not a percentage or a separate agent-state detector. It follows Tern's `.working` class and the waiting state on the tab's icon, both driven by the native progress signals agents use. A process merely being alive is not enough. Missing activity reporting in a program must be fixed in that program or Tern, not inferred here.

## Compatibility

Verified in the native Linux desktop app on **Tern 0.9.58 (c20453c)**, with dark appearance and side tabs. Other versions and platforms have not been verified.

The plugin uses the documented [`tern.css` API](https://docs.stencil.so/tern/print.html#terncss), but targets **internal UI selectors**:

```css
#sidebar .tn-vt .nav-row.working > .tn-dk::after
#sidebar .tn-vt .nav-row > .tn-dk:has(> .tn-dk-c[data-st='waiting'])::after
```

Those selectors and the icon dimensions can change in a Tern release. If the outline disappears or shifts after an update, disable the plugin and report your Tern version. There is no dependency on the Workspaces Sidebar plugin.

## Disable or uninstall

Disable **Tab Spinner** in Settings → Plugins, or remove an installed copy:

```sh
tern plugin remove tab-spinner
```

For a development link, use `tern plugin unlink tab-spinner` instead. Removal does not change tabs, sessions, or layouts.

## Development

```sh
git clone https://github.com/jorgoose/tern-tab-spinner.git
cd tern-tab-spinner
tern plugin link .
# After an edit:
tern plugin reload
```

`plugin.toml` is the manifest. `window.luau` installs one CSS sheet at load time. A native `perimeter-gradient` animates its phase from 0 to 1 around a fixed rounded rectangle. Two masks exclude the center so the highlight never covers the icon. The generated pseudo-element adds no layout width and does not intercept clicks. There are no Lua timers or per-frame Lua callbacks.

### Verification

Version 0.2.0 was smoke-tested in a live Tern window, not just loaded:

1. The working tab displayed a square-edge highlight.
2. A disposable terminal program emitted native OSC `9;4;3` (indeterminate progress), then `9;4;0` (clear progress). Tern changed the tab from busy to idle and the outline disappeared.
3. Screenshots at animation times 0, 125, 250, 500, and 750 ms showed the highlight traveling along the fixed square's edges and rounded corners.
4. With `tern ctl reduce-motion on`, icon crops at 0 ms and 250 ms were identical, while the stationary highlight remained visible. Reduced motion was restored afterward.
5. The plugin loaded as `ready`, with no plugin problems or CSS parse errors.

Version 0.2.1 replaces fixed outline dimensions with icon-relative edges. Its alignment was checked live with the interface font increased from 13 to 15 px.

Version 0.4.0 adds `--tab-spinner-color`. In a live window, the outline used the theme accent with no override, switched to an override set through a CSS sheet, and disappeared once progress cleared.

Version 0.5.0 adds the waiting outline. In a live window, OSC `9;4;4` (paused progress) gave the tab a steady outline in `--warn`, unchanged with reduced motion. OSC `9;4;3` replaced it with the moving highlight in `--accent`, and OSC `9;4;0` left no outline. Setting `--tab-spinner-waiting-color` through a CSS sheet recolored the outline, and `transparent` hid it.

No headless test suite is bundled: the critical contract is Tern's actual native rendering. Recheck these behaviors against the target Tern build after changing selectors or CSS. Do not use `tern ctl running` or attention commands on an active user session as a substitute for real progress reporting.

## License

MIT. Independent community plugin; not affiliated with Stencil.
