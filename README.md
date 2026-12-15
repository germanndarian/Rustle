<p align="center">
  <img src="screenshots/banner.png" width="100%" alt="Rustle: autumn leaves falling at dusk and settling on top of the Rustle app icon">
</p>

<h3 align="center">Leaves drift down, pile up on your windows,<br>crunch under your cursor and blow away in the wind.</h3>

<p align="center">
  <a href="https://github.com/germanndarian/Rustle/releases/latest/download/Rustle.dmg"><img src="screenshots/button-download.png" height="68" alt="Download for macOS"></a>
  <a href="https://dariangermann.com/rustle/"><img src="screenshots/button-website.png" height="68" alt="Try it in your browser"></a>
</p>

<p align="center"><sub>Free and open source&nbsp;&nbsp;·&nbsp;&nbsp;macOS 14 or later&nbsp;&nbsp;·&nbsp;&nbsp;Apple silicon and Intel&nbsp;&nbsp;·&nbsp;&nbsp;No permissions needed</sub></p>

<br>

<img src="screenshots/1-leaves.png" width="100%" alt="A Mac desktop at dusk: autumn leaves falling, resting on the tops of a notes window and a calendar window, and piled along the bottom of the screen">

Rustle is a small native menu-bar app (Swift, AppKit, SpriteKit) that brings autumn to your desktop. Maple, oak, birch, beech, ginkgo and sweetgum leaves fall on a soft breeze and settle where real leaves would: in a heap along the bottom of the screen and on the top edges of your windows.

## Play with them

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="screenshots/2-crunch.png" alt="The cursor sweeping through the pile at the bottom of the screen, with leaves flying up behind it">
      <p><b>Crunch.</b> Sweep the cursor through the pile and the leaves fly up and fall back, with a dry crunch that's synthesized live, so it never repeats.</p>
    </td>
    <td width="50%" valign="top">
      <img src="screenshots/3-rake.png" alt="The rake pulling leaves along the bottom of the screen towards a raked heap">
      <p><b>Rake.</b> Pick up the rake, hold the mouse button and drag. The leaves gather in the tines and come along until you let go.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="screenshots/4-leaf-blower.png" alt="The leaf blower clearing a gap in the pile and sending leaves billowing up">
      <p><b>Leaf blower.</b> Hold the mouse button to blow and scroll to aim the nozzle. Leaves lift off the pile and can go right off the screen.</p>
    </td>
    <td width="50%" valign="top">
      <img src="screenshots/5-menu.png" alt="Rustle's menu open from its leaf icon in the menu bar">
      <p><b>All in the menu bar.</b> How many leaves fall, how hard the breeze blows, and whether they pile up, crumble or blow away.</p>
    </td>
  </tr>
</table>

## What the leaves do

- **Fall.** Maple, oak, birch, beech, ginkgo and sweetgum leaves in golds, ambers, reds and browns. Each one swings and rocks like a real falling leaf, and some tumble.
- **Pile up.** They settle into a heap along the bottom of the screen and slump to a natural slope. They also settle on the top edges of windows that have room above them.
- **Crunch.** Push the cursor through the pile and the leaves fly up and fall back. With **Sound** on, you hear dry leaves crunching. The sound is synthesized live, so it never repeats, and it gets fuller the faster and deeper you go.
- **Crumble.** With **Leaves Crumble** on, leaves that have lain in the pile a while dry out, turn a dull brown and crumble into flakes, so the pile thins slowly from below, the way snow melts. The deeper the pile, the sooner they go.
- **Rake.** Pick up the rake from the menu and your cursor becomes one. Hold the mouse button and drag: the leaves gather in the tines and come along until you let go, so you can rake them into heaps.
- **Leaf blower.** Pick up the leaf blower and hold the mouse button to blow. It faces the way you last moved, and scrolling aims the nozzle up or down. It lifts leaves off the pile and can blow them right off the screen, with a soft electric whoosh.
- **Blow away.** With **Wind Blows Leaves Away** on, a gust sweeps across the screen every so often and carries part of the pile away. The fuller the pile, the stronger and more frequent the gusts, so it never takes over your screen. Turn it off and the leaves stay.
- **Slide off.** Drag a window and its leaves slide off with it. Close or minimize it and they drop. Switch Spaces and they come back with the window.
- **Stay out of the way.** Clicks go straight through the leaves. Screenshots and screen sharing don't show them unless you turn on **Show in Screenshots**. Rustle pauses while the screen sleeps or is locked, and runs at a lower frame rate on battery or in Low Power Mode.

## Get Rustle

1. [Download Rustle.dmg](https://github.com/germanndarian/Rustle/releases/latest/download/Rustle.dmg), open it and drag Rustle to Applications.
2. Open Rustle. It isn't notarized yet, so macOS stops it the first time:
   - **macOS 15 or later:** open System Settings, then **Privacy & Security**, and click **Open Anyway**.
   - **macOS 14:** right-click Rustle and choose **Open**.
3. Look for the leaf in the menu bar. Turn on **Open at Login** to have leaves every day.

Rustle runs on macOS 14 or later, natively on Apple silicon and Intel. It needs no permissions and never goes online.

## The menu

| Item | |
| --- | --- |
| Leaf Fall: Off, Light, Steady, Heavy, Variable | How many leaves fall. Variable rises and eases over time. |
| Breeze: Calm, Breezy, Gusty | How much the wind pushes the falling leaves around. |
| Accumulate | Leaves pile up. When off, they land and fade. |
| Wind Blows Leaves Away | Gusts now and then blow the pile off the screen. |
| Leaves Crumble | Old leaves dry out and crumble away, so the pile never gets too deep. |
| Leaves on Windows | Leaves settle on window tops. |
| Sound | Crunching leaves, the rake's rustle, and the blower's whoosh. |
| Clear Leaves | One big gust carries everything away. |
| Tools: Rake, Leaf Blower | Equip a tool. Esc, a right-click, or choosing it again puts it away. While a tool is equipped, clicks go to the leaves instead of your apps. |
| Behind Windows | Leaves fall on the desktop, behind your windows. |
| Show in Screenshots | Include the leaves in screenshots and screen recordings. |
| Open at Login | Start Rustle when you log in. |

## Try it in your browser

The [Rustle website](https://dariangermann.com/rustle/) runs the app's real leaves live in the browser, with a working copy of the menu, the rake and the leaf blower.

## Build from source

Requires macOS 14 or later and Xcode 15 or later (or the Swift toolchain).

```bash
./build.sh            # build/Rustle.app for this Mac
./build.sh --dmg      # also build/Rustle.dmg, with a leaf-themed install window
./build.sh --universal --dmg   # Apple silicon + Intel
./build.sh --install  # copy it to /Applications and open it
```

After `--install`, Rustle is in Applications, so you can start it with Spotlight (⌘Space, "Rustle"). Otherwise open `build/Rustle.app`, or drag it to Applications yourself. The app is ad-hoc signed, so the first time you open a copy downloaded from elsewhere, macOS stops it once. On macOS 15 or later, open System Settings, then **Privacy & Security**, and click **Open Anyway**. On macOS 14, right-click it and choose **Open**.

`swift scripts/make-icon.swift` regenerates `Resources/AppIcon.icns`.

## How it works

- One transparent, click-through window per display, just under the Dock's level, so the Dock sits in front of the pile. With Behind Windows on, the window drops to just above the desktop icons.
- `LeafScene` runs the simulation in SpriteKit. All the leaf art is drawn in code into a single sprite sheet (`LeafArt`), so every leaf renders in one batch. Each pile is a row of columns that stack leaves. Leaves slide down any slope steeper than the angle of repose, and the leaves above a kicked-out leaf sink into the gap.
- Window ledges come from `CGWindowListCopyWindowInfo`. Window frames don't need Screen Recording permission; only window titles would. Ledges covered by a window in front hide their leaves until they're uncovered.
- `CrunchAudio` synthesizes everything live in one audio source: a random stream of tiny resonant fracture clicks whose rate and loudness follow how hard the leaves are being disturbed, the rake's rustle, and the blower's whoosh. It stops the audio engine when it goes quiet.
- Equipping a tool puts a nearly invisible window over each display that catches the mouse, hides the cursor and draws the tool in its place (`Tools.swift`, art in `ToolArt.swift`).

<details>
<summary><b>Debug switches</b></summary>

<br>

Set these environment variables when launching `build/Rustle.app/Contents/MacOS/Rustle` directly:

| Variable | Effect |
| --- | --- |
| `RUSTLE_DEBUG=1` | Logs frame rate and leaf counts every 5 s. |
| `RUSTLE_SNAPSHOT=/path/prefix` | With `RUSTLE_DEBUG`, writes a PNG of each display every 5 s. |
| `RUSTLE_PREFILL=1500` | Starts with that many leaves already on the ground. |
| `RUSTLE_FAKE_CURSOR=1` | Sweeps a virtual cursor back and forth through the pile. |
| `RUSTLE_FAKE_WINDOWS=1` | Adds two pretend windows; the front one is "dragged" after 25 s. |
| `RUSTLE_FAKE_TOOL=rake` or `blower` | With `RUSTLE_FAKE_CURSOR`, uses that tool, pressed for 8 s out of every 12. |
| `RUSTLE_CRUMBLE_FAST=1` | Ages resting leaves ten times faster, to watch them crumble. |
| `RUSTLE_GUST_AT=8` | Sets the first blow-away gust to that many seconds (needs Wind Blows Leaves Away on). |
| `RUSTLE_CLEAR_AT=20` | With `RUSTLE_DEBUG`, a Clear Leaves at that many seconds. |

Settings can also be passed as arguments, e.g. `-leafFall heavy -breeze gusty`.

</details>

## Credits

Inspired by [Snowhush](https://github.com/mbezruchko/Snowhush), which does the same for snow.

## License

Rustle is released under the [MIT License](LICENSE).
