<p align="center">
  <img src="docs/images/banner.svg" alt="ScribeGo: watch a professional game, then play it back from memory" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-2.0-117BCA?style=flat-square&labelColor=161616" alt="Version 2.0">
  <img src="https://img.shields.io/badge/iOS_%2F_iPadOS-15.6%2B-DFBD6D?style=flat-square&labelColor=161616" alt="iOS and iPadOS 15.6 or later">
  <img src="https://img.shields.io/badge/Swift-5-DFBD6D?style=flat-square&labelColor=161616" alt="Swift 5">
  <img src="https://img.shields.io/badge/UIKit-no_dependencies-DFBD6D?style=flat-square&labelColor=161616" alt="UIKit, no dependencies">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-CC0_1.0-B9B9B9?style=flat-square&labelColor=161616" alt="License: CC0 1.0"></a>
</p>

<p align="center">
  <a href="#how-it-works">How it works</a> &nbsp;&middot;&nbsp;
  <a href="#features">Features</a> &nbsp;&middot;&nbsp;
  <a href="#getting-started">Getting started</a> &nbsp;&middot;&nbsp;
  <a href="#inside-the-code">Inside the code</a> &nbsp;&middot;&nbsp;
  <a href="#history">History</a>
</p>

<br>

ScribeGo is an iPhone and iPad app for studying Go (Weiqi, Baduk) through **打谱** (*dǎ pǔ*), the practice of memorizing professional games and replaying them move by move. It is a long-standing study method, especially in Asia, for building shape recognition and intuition.

The app was published on the App Store in 2024 and reached more than 1,000 users. It is no longer listed there; this repository holds the source of the final release, version 2.0.

<br>

<table>
  <tr>
    <td width="25%"><img src="docs/images/home.png" alt="Home screen with Library, Recent Score and Upload"></td>
    <td width="25%"><img src="docs/images/library.png" alt="Library of professional games"></td>
    <td width="25%"><img src="docs/images/recall.png" alt="Replaying a game from memory at move 48 of 50"></td>
    <td width="25%"><img src="docs/images/result.png" alt="Result screen showing 96 percent accuracy over 50 moves"></td>
  </tr>
  <tr>
    <td align="center"><sub><b>Home</b></sub></td>
    <td align="center"><sub><b>Library</b></sub></td>
    <td align="center"><sub><b>Recall</b></sub></td>
    <td align="center"><sub><b>Result</b></sub></td>
  </tr>
</table>

## How it works

1. **Choose a game** from the library, or upload your own record.
2. **Set a goal** of 50 moves, 100 moves, or the whole game.
3. **Study it.** Step through the moves with the arrows, or let autoplay run.
4. **Recall it.** The board clears, and you play both sides from memory.
5. **See your accuracy**, scored on whether you found each move the first time.

## Features

| | |
|:--|:--|
| **Professional library** | 20 bundled games, featuring players such as Shin Jinseo, Ke Jie, Park Junghwan and Fujisawa Rina |
| **Your own games** | Import SGF records from Files and rename them in the library |
| **Replay controls** | Forward, back, jump to either end, or autoplay at one move per second |
| **Instant feedback** | Wrong guesses turn red; the latest move is ringed in cyan |
| **Show Move** | Reveals the next move when you are stuck, at the cost of that move's accuracy |
| **Private by design** | No accounts and no networking; games and scores stay on the device |

## Getting started

You need a Mac with Xcode. There are no packages to install.

```bash
git clone https://github.com/Bunkets/ScribeGo.git
cd ScribeGo
open ScribeGo.xcodeproj
```

Select the **ScribeGo** scheme and a simulator, then press **Run**. To run on a physical device, choose your own team and a unique bundle identifier under *Signing & Capabilities*.

### Importing a game

ScribeGo reads UTF-8 [SGF](https://www.red-bean.com/sgf/) text for 19x19 games. Each move should be its own node, starting with the move itself:

```text
(;PB[Shin Jinseo]PW[Ke Jie]RE[B+R]SZ[19]
;B[pd];W[dd];B[pp];W[dq];B[cc];W[cd])
```

Variations, handicap stones and passes are not supported.

## Inside the code

The interface is written programmatically in UIKit. Captures and liberties are worked out on the device with a depth-first search over connected stones.

The project began under the working title *WQModel1* (for Weiqi), and the source folder keeps that name.

| File in `WQModel1/` | Role |
|:--|:--|
| `Start_VC.swift` | Home screen, recent score and file import |
| `Library_VC.swift` | List of bundled and uploaded games |
| `LibraryGame_VC.swift` | Game preview, move goal and renaming |
| `Play_VC.swift` | Study mode: replay controls and autoplay |
| `Play2_VC.swift` | Recall mode: move checking, hints and accuracy |
| `PlayEnd_VC.swift` | Result screen |
| `APICaller.swift` | SGF move parser |
| `game0.txt` to `game19.txt` | Bundled game records |

## History

| | |
|:--|:--|
| **Early 2024** | First release on the App Store, [covered by the American Go Association](https://aga1.clubexpress.com/content.aspx?page_id=5&club_id=454497&item_id=97622) |
| **July 2024** | [Version 2.0](https://forums.online-go.com/t/scribego-an-app-with-a-unique-strategy-to-study-go/52261): iPad support, autoplay, a reworked interface, a help screen and 10 more professional games |

## Author

Designed and built by **Tony Yang**, AGA 7 dan.

## License

Released under [CC0 1.0 Universal](LICENSE).
