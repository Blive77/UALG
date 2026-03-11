# 🎓 1st Semester — Programming (Python)

> All work developed at the **University of Algarve (UAlg)** during the 1st semester of the CTesp in Information Systems and Technologies, in the Programming course.

This semester covered Python fundamentals — from basic syntax and control flow to functions, data structures, and culminating in creative game projects. The **main highlight** is the final project: a fully-featured **Jogo da Glória** (Game of Glory), a nautical-themed board game built entirely in the terminal.

---

## 📁 Structure

```
1º Semestre/
├── Trab1/          # Assignment 1 — Introduction (PDF report)
├── Trab2/          # Assignment 2 — Variables, control flow & loops (9 exercises)
├── Trab3/          # Assignment 3 — Functions & data structures (9 exercises)
├── Trab4/          # Assignment 4 — Game projects + exercises
├── Trab5/          # Assignment 5 — Functions & calculations (8 exercises)
└── Trab6/          # Assignment 6 — Final Project: Jogo da Glória
```

---

## 📝 Trab1 — Introduction

An introductory report (`aula1_fabio_felgueiras.pdf`) covering initial concepts and setup.

---

## 📝 Trab2 — Variables, Control Flow & Loops

9 Python exercises (`ex1.py` – `ex9.py`) practicing:
- Variable types and type casting
- Conditional statements (`if`/`elif`/`else`)
- Loops (`for`, `while`)
- Basic input/output

---

## 📝 Trab3 — Functions & Data Structures

9 Python exercises (`ex1.py` – `ex9.py`) diving deeper into:
- Defining and calling functions
- Working with lists, tuples, and dictionaries
- String manipulation
- More complex control flow

---

## 🎮 Trab4 — Game Projects + Exercises

This assignment combined exercises with two playable terminal games, built to **demonstrate creativity** beyond the basic requirements:

| File | Description |
|------|-------------|
| `JogoGalo.py` | **Tic-Tac-Toe** — Two-player game with colored board display and win/draw detection |
| `QuatroEmLinha.py` | **Connect Four** — Full 6×7 grid game with gravity-drop mechanics, horizontal/vertical/diagonal win checking |
| `ex1.py` – `ex3.py` | Practice exercises on functions and lists |

---

## 📝 Trab5 — Functions & Calculations

8 Python exercises (`ex1.py` – `ex8.py`) focused on:
- Writing reusable functions (e.g., power calculation, mathematical operations)
- Working with parameters and return values
- More complex problem-solving

---

## 🏆 Trab6 — Jogo da Glória (Final Project)

> **The highlight of the semester** — a fully original, nautical-themed board game built from scratch as a terminal application.

The goal of this project was to **demonstrate creativity and initiative**, going far beyond a basic implementation. The result is a ~700-line Python game featuring:

### ✨ Features

- **🗺️ Full board visualization** — A 25-tile ASCII art board rendered directly in the terminal with Unicode box-drawing characters
- **🎲 Animated dice roll** — Visual dice animation with 150 frames before revealing the result
- **👥 2–4 players** — Support for multiplayer with player name input and colored player markers
- **🔀 Randomized board** — Tile positions are shuffled every game for unique experiences
- **🎯 16 special tile types** with thematic effects:
  - ⛵ Favorable Wind / Strong Current — advance tiles
  - 🌊 Storm / Gale / Giant Whale — lose tiles
  - 🏴‍☠️ Pirates / Treasure Trap — back to start!
  - 🌫️ Dense Fog / Sirens / Deserted Island — skip a turn
  - ⭐ Guiding Star / Lighthouse — advance tiles
  - 🧭 Agile Sailor — play again
  - 📜 Lost Map — go back one tile
- **📋 Interactive menu** — Navigate with arrow keys (Start Game, Rules, About, Exit)
- **🏆 Victory screen** — Themed congratulations message
- **🎭 Narrative descriptions** — Each tile has a unique story paragraph
- **💻 Cross-platform** — Works on both Windows and Linux/macOS

### ▶️ How to Run

```bash
# Run the game directly
python gloria.py

# Or use the menu launcher (also includes Tic-Tac-Toe and Connect Four from Trab4)
python menu.py
```

### 👥 Authors

**Fábio Felgueiras** & **Ricardo Cabrita** — UAlg, 2025

---

## 🛠️ Technologies

- **Language:** Python 3
- **Libraries:** Standard library only (`os`, `random`, `time`, `shutil`, `sys`, `tty`, `termios`)
- **Interface:** Terminal-based with ANSI color codes and Unicode box-drawing characters
