# ESCAPE-X

An offline, single-player escape-room adventure written in Java Swing for CS F213. Investigate a sealed research facility, combine tools, solve eight connected challenges, and restore the lockdown systems before time runs out.

## Play and build

**Tested environment:** macOS 15.6.1, Azul Zulu OpenJDK 24.0.2, SQLite 3.43.2. Source and the release JAR target Java 17 bytecode (`--release 17`). The included shell scripts use standard JDK tools and do not download dependencies.

On macOS or Linux, from this folder:

```sh
./verify.sh       # compile source and run the acceptance checks
./build.sh        # create build/ESCAPE-X.jar
./run.sh          # launch the desktop game
```

The project was built with `javac` and `jar`; Maven is optional. `pom.xml` declares Xerial SQLite JDBC for environments that use Maven and can resolve dependencies. If that driver is not on the classpath, the included JDBC bridge uses the system `sqlite3` executable. For that offline route, install SQLite and ensure `sqlite3` is on `PATH`. The game itself has no network requirement.

## Game

Choose a display name and a difficulty, then explore three connected rooms:

1. **Security Office** — collect a cell and a broken inspection torch, combine them, reveal UV routing marks, and open the safe.
2. **Maintenance Lab** — route four signal wires, restore a sliding-tile board, repeat a reactor pulse, and balance four breakers.
3. **Control Chamber** — decode a shifted word, use the released badge ledger with the reactor pulse order, and authorize the exit.

The authored challenges use six interaction mechanics: item combination, text keypad, one-to-one wiring, a 3×3 sliding grid, timed sequence playback, and on/off switches. The three code-entry challenges share the same reusable code-puzzle type. Clues are carried in the room, notes and journal; the final solutions are intentionally not printed in player-facing help.

### Controls

- Click an object in the room to inspect, collect or open it.
- Select an inventory item, then click another item or compatible room object. Select the item again to inspect or deselect it.
- Use the **Room Object** selector and **Interact** button to reach room actions by keyboard. Tab navigates controls; Enter submits a typed answer; Escape closes a puzzle overlay.
- In wiring, click a source and then a destination. In the tile puzzle, click a tile beside the empty cell. Watch the memory sequence and press those pads in order. Toggle the four breakers and submit their state.
- Pause to resume, save, or return to the title screen. Saving is available at this safe point.

Difficulty changes the timer and hint economy, not the clues:

| Mode | Time | Hints | Score penalty per hint |
|---|---:|---:|---:|
| Easy | 30 minutes | 5 | 25 points |
| Normal | 20 minutes | 3 | 50 points |
| Hard | 15 minutes | 2 | 75 points |

Score is `max(0, 100 × unique puzzles solved + remaining whole seconds − hint penalty × hints used)`. Only successful escapes are ranked. Records are separated by difficulty and sorted by score, elapsed time, completion timestamp, then attempt ID.

## Data and reset

The game stores its versioned save text file and SQLite database under `~/.escapex/`:

- `save.properties` — resumable attempt, replaced atomically after a paused save; removed after that attempt ends.
- `scores.db` — successful and unsuccessful local attempts; successful attempts appear in the leaderboard.

To reset local progress, close the game and remove the `~/.escapex/` folder. This permanently removes the local save and history. The project never writes into source files.

## Project structure

- `src/main/java/com/escapex/model` — session, inventory, difficulty and score rules.
- `src/main/java/com/escapex/puzzle` — shared puzzle contract and the authored mechanics.
- `src/main/java/com/escapex/world` — room/object catalogue and normalized scene hotspots.
- `src/main/java/com/escapex/core` — interaction rules and countdown lifecycle.
- `src/main/java/com/escapex/persistence` — validated save files, JDBC repository and offline SQLite bridge.
- `src/main/java/com/escapex/ui` — Swing screens, scene painting and puzzle controls.
- `src/test/java/com/escapex/SelfTest.java` — dependency-free acceptance checks.
- `docs/` — supplied PRD, requirement and course mapping, UML, CRC cards, test evidence and student walkthrough.

Start with [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md), then follow `GameController.interact`, `finishPuzzle`, and the relevant puzzle class to see how an action changes the session.

## Limitations and credits

The vector scenes are drawn in Java with `Graphics2D`; there are no third-party images, sound files, online services, or runtime puzzle generators. The offline SQLite fallback requires a local `sqlite3` executable; otherwise place Xerial SQLite JDBC in `lib/` or `target/dependency/`, both included by `run.sh`. Maven was not available in the build environment, so the Maven packaging path is supplied but not locally verified. The project was compiled and tested on the environment listed above. The Java UI was launched from the IDE terminal; generated headless previews were visually inspected, while the native window was not available for direct capture in this session. Automated Swing render and hotspot tests are documented in `docs/TEST_REPORT.md`.

Project-specific story, vector art, source code and test material were created for ESCAPE-X. SQLite JDBC is optional and retains its upstream license when used.
