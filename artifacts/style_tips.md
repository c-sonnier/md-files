IMPORTANT:
This project intentionally uses a retro, Windows 95 / early-web aesthetic.
Do NOT modernize the design.
Do NOT add rounded corners, gradients, Tailwind, frameworks, or JS libraries.
The design should feel “ugly-cool” and system-UI inspired.

## Goal
Create a static landing page for md-files.com where users can:
- Understand what the site is
- Browse subdomains like:
  - claude.md-files.com
  - agents.md-files.com
  - system.md-files.com
- Be encouraged to contribute their own markdown files

The site is a community archive of reusable markdown files used by Claude and AI agents
(e.g. claude.md, agent.md, system prompts, tool instructions).

## Design Constraints (MANDATORY)
- Pure HTML + CSS only
- No JS frameworks
- No Tailwind / Bootstrap / modern UI kits
- Zero border-radius everywhere
- Hard black borders
- Beveled Win95-style buttons and panels
- System fonts:
  - Headers: Arial Black
  - Body: MS Sans Serif (fallbacks OK)
  - Code: Courier New
- Color palette inspired by Windows 95:
  - #C0C0C0 (window gray)
  - #000080 (title bar blue)
  - #0000FF (links)
  - #FF0000 (danger)
  - #00FF00 (success)
  - #FFFF00 (warning)
- Use window chrome:
  - Title bars
  - Min / Max / Close buttons
  - Panel shadows (inset / outset)

## Layout Requirements
The page must include the following “windows”:

### 1. Hero Window
Title: “Welcome to md-files.com”
Content:
- Big heading: “MD-FILES.COM”
- Subtitle: “The community archive for agent & Claude markdown files.”
- Buttons:
  - BROWSE FILES
  - SUBMIT YOUR FILE
- A scrolling ticker with retro messaging
- A large `.md` icon or floppy-disk style icon

### 2. README Window
Title: “README.txt”
Monospace content explaining:
- What md-files.com is
- What claude.md and agent.md are
- Emphasis on reuse and sharing

### 3. Directory Listing Window
Title: “Directory Listing”
Clickable folder-style entries:
- claude.md-files.com
- agents.md-files.com
- system.md-files.com (coming soon)
- tools.md-files.com (coming soon)

Each entry should look like a classic folder icon + description.

### 4. Control Panel Window
Title: “Control Panel”
Contains:
- Button states (DEFAULT, PRIMARY, DANGER, SUCCESS)
- Fake form fields (username, favorite file)
- Checkboxes and radio buttons (dial-up joke is fine)
- Bullet list of reasons to use md-files.com

### 5. Notepad Preview Window
Title: “claude.md — Notepad”
Shows a realistic example of a claude.md file in markdown.

### 6. Warning / Contribution Window
Title: “WARNING: COOL ZONE”
Uses black/yellow hazard stripes.
Encourages users to upload their markdown files.

### 7. Footer / Navigation Window
Title: “Netscape Navigator”
Contains:
- Old-school navigation links
- “Best viewed in your favorite LLM”
- Joke links like “Under Construction”

## Output Instructions
- Start by creating a single `index.html` file with embedded CSS
- Make the page visually complete before adding any backend logic
- Favor authenticity over polish
- If unsure, choose the more retro / ugly-cool option

## Hard Rules
- Do NOT simplify the layout
- Do NOT remove windows
- Do NOT re-interpret the design as “modern retro”
- Do NOT use emojis
- Do NOT use SVG icons unless they look pixelated

Begin by generating the full `index.html` file.
