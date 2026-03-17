<h1 align="center">👾 PAC-MAN in x86 Assembly</h1>

<p align="center">
  <strong>Classic Pac-Man game written entirely in x86 Assembly — ghosts, pellets and all</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/x86%20Assembly-6E4C13?style=for-the-badge&logo=assemblyscript&logoColor=white"/>
  <img src="https://img.shields.io/badge/MASM-Microsoft-blue?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/BIOS%20Interrupts-Low%20Level-red?style=for-the-badge"/>
</p>

---

## 📖 About

A fully functional **Pac-Man** game implemented in **x86 Assembly** as a Computer Organization and Assembly Language (COAL) project. The game uses BIOS/DOS interrupts for keyboard input, screen rendering and timing — no high-level language abstractions.

## ✨ Features

- 🟡 Pac-Man player with directional movement
- 👻 Ghost enemies with basic chase logic
- 💊 Pellets and power-ups on a grid map
- ⌨️ Real-time keyboard input via BIOS interrupt 16h
- 🖥️ Direct video memory rendering

## 🛠️ Tech Stack

| | |
|---|---|
| Language | x86 Assembly (MASM syntax) |
| Assembler | MASM (Microsoft Macro Assembler) |
| Platform | DOS / DOSBox |
| I/O | BIOS Interrupts (Int 10h, Int 16h, Int 21h) |

## 🚀 Getting Started

### Option 1 — Visual Studio with MASM

```
1. Open Project.sln in Visual Studio
2. Build → Build Solution
3. Run the executable
```

### Option 2 — DOSBox

```bash
# Assemble
ml /c /Zi pacman.asm

# Link
link pacman.obj

# Run in DOSBox
dosbox pacman.exe
```

## 📁 Files

| File | Description |
|---|---|
| `pacman.asm` | Main game logic |
| `21i-0671_Project_C.asm` | Submission version |
| `Project.sln` | Visual Studio solution |
