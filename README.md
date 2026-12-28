# Adaptive Survival Arena 3D — Dynamic Difficulty Adjustment (DDA)

M.Tech (Artificial Intelligence) Research Prototype comparing **Fixed Baseline**, **Rule-Based Heuristic**, and **PyTorch Deep Q-Network (DQN)** Dynamic Difficulty Adjustment inside a real-time 3D WebGL survival arena.

- **Author:** Shivam Kumar (`MTE24ARI000016`)
- **Supervisor:** Ms. Namrata Shrivastava
- **Institution:** SAGE University Bhopal

---

## Project Structure

- `START_GAME.bat` — One-click Windows launcher (starts Python PyTorch server + opens browser)
- `backend/`
  - `dqn_agent.py` — PyTorch `QNetwork` (`5 -> 32 -> 16 -> 3`, `Adam`, `SmoothL1Loss`, `deque(maxlen=700)`), state/reward functions, and rule-based controller
  - `server.py` — Multi-threaded Python HTTP server serving the 3D frontend and `/api/*` endpoints
- `experiments/`
  - `run_experiments.py` — 360-episode benchmark (`3 skill profiles x 4 controllers x 30 episodes`)
  - `run_simulated_participants.py` — 30-participant counterbalanced in-silico cohort (`VP01`–`VP30`)
  - `analyze_results.py`, `analyze_cohort.py` — Welch *t*-tests, 5,000-iteration permutation tests, and SVG figure generation
  - `results/` — Generated CSV datasets, `summary_stats.json`, and SVG plots
- `paper/`
  - `IEEE_Research_Paper.pdf` / `IEEE_Paper_Draft.html` — 4-page IEEE two-column paper draft
  - `Human_Study_Protocol.md` — Blind Latin-square human playtest protocol and 5-item Likert survey
- `docs/`
  - `dissertation_progress_report.html` — Editable source for `Dissertation_Progress_Report.pdf`
- `index.html`, `styles.css`, `js/`, `lib/` — 3D WebGL (Three.js) frontend and Python API client

---

## Quick Start

### 1. Play / Demo the 3D Arena with Python PyTorch AI
Double-click **`START_GAME.bat`**, or run in PowerShell/Command Prompt:

```powershell
python backend/server.py
```

Then open `http://127.0.0.1:8000` in Chrome or Edge.

### 2. Re-run All Python Benchmarks & Generate Figures
```powershell
pip install -r requirements.txt
python experiments/run_experiments.py
python experiments/run_simulated_participants.py
python experiments/analyze_results.py
python experiments/analyze_cohort.py
```
