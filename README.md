# Graphs & Coordinates Explorer · ARA 3355

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Explores coordinate points term by term: nth term, running sum, average and what comes next.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Explores coordinate points term by term: nth term, running sum, average and what comes next. The demo is offline and deterministic: same input, same output, every time.

- Write the first three terms by hand before trusting the formula.
- The average of an arithmetic run is the middle term — check it.
- A negative step turns growth into a countdown; try it.
- Scaling every term scales the sum by the same factor.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:33550> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **First term** = `4.0`
- **Step between terms** = `1.0`
- **How many terms** = `10.0`
- **Scale factor** = `1.0`

Outputs:

- **Last term**: `13.0`
- **Sum of terms**: `85.0`
- **Average term**: `8.5`
- **Next term**: `14.0`

```console
$ ./bin/ara3355 demo
Graphs & Coordinates Explorer
{"agent": "ara3355", "name": "Graphs & Coordinates Explorer", "inputs": [4.0, 1.0, 10.0, 1.0], "result": [13.0, 85.0, 8.5, 14.0]}
$ ./bin/ara3355 calculate 4.0 1.0 10.0 1.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3355","port":33550}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your numbers never leave this machine.

## Honest limits

This is a playful learning aid: formulas are exact for the model shown (arithmetic steps, quadratic pattern fit, square/circle geometry), but real-world patterns can break the model. Probability here is for dice, coins and classroom play — never betting advice. Check surprising results by hand; that is where the learning is.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math, variant factor, validation, trilingual page, linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (33xx · Living Math & Patterns).
