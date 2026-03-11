# 🎓 UALG — Academic Portfolio

A collection of projects and exercises developed during my training at the **University of Algarve (UAlg)**, as part of a professional development program in software development.

All work contained in this repository was created in an **academic/training context** and reflects progressive learning across two semesters of coursework.

---

## 📁 Repository Structure

```
UALG/
├── coding/
│   ├── 1º Semestre/          # First Semester — Python fundamentals & game projects
│   ├── 2º Semestre/          # Second Semester — Advanced Python, OOP & AI
│   ├── fflib/                # Custom Python utility library
│   └── outros/               # Extra projects (Calculator, Business Plan Generator)
└── database/                 # Database Design — Full SQL project with report
```

---

## 🕹️ 1st Semester — Python Fundamentals & Game Projects

The first semester focused on learning Python from the ground up through 6 progressive assignments, culminating in creative game projects. The main goal of the game projects was to **demonstrate creativity** — going beyond the basic requirements to build engaging, playable experiences.

> 📂 See the [1st Semester README](coding/1º%20Semestre/README.md) for detailed documentation.

### 🏆 Jogo da Glória — Final Project (`Trab6/`)

The semester's **highlight**: a ~700-line nautical-themed board game built entirely in the terminal. Features include a 25-tile ASCII art board, animated dice rolls, 2–4 player support, 16 randomized special tiles (storms, pirates, sirens, treasure traps...), interactive arrow-key menus, and cross-platform support.

> *By Fábio Felgueiras & Ricardo Cabrita*

### 🎮 Other Game Projects (`Trab4/`)

| Game | Description |
|------|-------------|
| **Tic-Tac-Toe** (`JogoGalo.py`) | Two-player game with colored board and win/draw detection |
| **Connect Four** (`QuatroEmLinha.py`) | 6×7 grid with gravity-drop mechanics and full win checking |

### 📝 Exercises (`Trab1/` – `Trab5/`)

5 assignments covering: variables, control flow, loops, functions, data structures, and string manipulation (30+ exercises total).

---

## 🧠 2nd Semester — Advanced Python, OOP & AI

The second semester stepped up to more advanced topics including object-oriented programming, file handling, data serialization, and an introduction to artificial intelligence.

### 📝 Class Exercises (`coding/2º Semestre/Aula 1–12/`)

12 sessions of exercises covering:
- Functions, recursion, and higher-order functions
- File I/O and data persistence (pickle, text files)
- String processing and regular expressions
- Object-Oriented Programming (classes, inheritance)
- Lists, tuples, dictionaries, and complex data structures

### 🤖 CS50 AI Projects (`coding/2º Semestre/CS50 AI/`)

Solutions to Harvard's CS50 Introduction to Artificial Intelligence course problems:

| Project | Description |
|---------|-------------|
| **Degrees** | Find the shortest path between two actors using BFS (Six Degrees of Kevin Bacon) |
| **Knights** | Solve logic puzzles using propositional logic and model checking |
| **Tic-Tac-Toe** | AI-powered Tic-Tac-Toe opponent using the Minimax algorithm |

---

## 🧮 Calculator with AI & Voice Commands (`coding/outros/calculadora/`)

> **Objective:** Demonstrate creativity by going far beyond a simple calculator.

A modern, feature-rich web calculator built with HTML, CSS, and JavaScript. This project was developed to showcase **creativity and initiative** — transforming a simple calculator assignment into a full-featured mathematical tool.

### ✨ Key Features
- **Basic & Advanced Modes** — from simple arithmetic to equations, trigonometry, logarithms, and more
- **🎤 Voice Input** — speak mathematical expressions in Portuguese, automatically converted to formulas (Web Speech API)
- **🤖 AI Assistant** — step-by-step explanations and hints powered by AI (Pollinations API)
- **LaTeX Support** — paste and copy LaTeX expressions natively
- **Calculation History** — persistent storage via localStorage
- **Dark/Light Theme** — toggle with a single click

### 🛠️ Technologies
math.js · nerdamer · MathLive · Font Awesome · Google Fonts (Inter, JetBrains Mono) · Pollinations AI

---

## 📋 Business Plan Generator (`coding/outros/plano-de-negocio/`)

An academic web application that helps generate structured business plans. Built with HTML/CSS/JavaScript on the frontend and a lightweight Python server on the backend. Features include:

- Guided form-based business plan creation
- CAE (economic activity classification) code lookup
- PDF-ready output structure
- Runs locally via `python server.py` on port 3001

---

## 🗄️ Database Project (`database/`)

A complete relational database design project, including:

| File | Description |
|------|-------------|
| `criar_DB.sql` | Full database schema creation (17+ tables with foreign keys, constraints) |
| `inserir_dados.sql` | Sample data insertion scripts |
| `queries_views.sql` | SQL queries and views for data analysis |
| `dump_completo.sql` | Complete database dump |
| `Relatorio do Projeto.pdf` | Project report with ER diagrams and documentation |

The database models a **sales and inventory management system** with entities for clients, suppliers, employees, products, sales, invoices, locations, and VAT rates — all properly normalized with referential integrity.

---

## 🔧 Utility Library (`coding/fflib/`)

A small custom Python library (`fflib.py`) with reusable helper functions, such as type-safe input validation — used across multiple exercises.

---

## 🛠️ Technologies Used

| Area | Technologies |
|------|-------------|
| **Programming** | Python 3 |
| **Web Development** | HTML, CSS, JavaScript |
| **Databases** | MySQL / SQL |
| **AI** | CS50 AI (BFS, Minimax, Propositional Logic), Pollinations AI API |
| **Tools & APIs** | Web Speech API, math.js, nerdamer, MathLive |

---

## 👤 Author

**Fábio Felgueiras**
University of Algarve (UAlg) · 2026
