# 👋 Start Here

Welcome. This little package gets you from **"I have an idea"** to **"I'm building it
with an AI agent"** with as little friction as possible. You do **not** need to know
how to code. You need to be curious and willing to type answers to some questions.

Total time to get going: about **10-15 minutes**, most of it waiting on a download.

---

## What is an "AI coding agent"?

It's an AI that lives on your computer and can actually *build software* — not just
chat about it. You describe what you want in plain English, and it writes the code,
sets things up, fixes errors, and shows you the result. Think of it as a tireless
technical co-founder who works for pennies and never gets annoyed at your questions.

The agent runs in a **terminal** — the plain text window where you type commands. Don't
worry: **you won't be typing commands.** The *agent* does that. You just talk to it in
normal sentences. The terminal is simply the room it lives in.

---

## Step 1 — Pick your agent

There are a few good ones. They're all similar to use; the real differences are
**cost** and **who can help you when you're stuck.** Here's the honest rundown:

| Agent | Made by | Cost to start | Notes |
|---|---|---|---|
| **Claude Code** ⭐ | Anthropic | Paid plan required (no free tier) | The most capable today, and the one this guide is tuned for. Best pick if you're serious. |
| **Codex CLI** | OpenAI | Paid plan or pay-as-you-go | Very similar feel and quality. A great choice if you already pay for ChatGPT. |
| **Antigravity CLI** (`agy`) | Google | **Free** — just a Google account | Google's free terminal agent (the successor to the old Gemini CLI). The best way to try this for **$0**: no payment, nothing extra to install. A notch behind the top two on the hardest tasks, but more than enough to start and to fall in love with the idea. |

**Not sure? Two simple rules:**
- **Want it free to start?** → Use **Antigravity CLI** (Google's free agent). You can
  always upgrade later — your project carries over with zero changes.
- **Ready to invest in the best?** → Use **Claude Code**. It needs a paid Claude plan
  (the free Claude.ai account does *not* include it).

> **Allergic to the terminal?** Claude Code also has a **Desktop app** with a normal
> point-and-click window — same agent, no command line. Grab it from
> claude.com/download if you'd rather start there. Everything in this guide still
> applies; you'll just be clicking instead of in a terminal.

The setup script in Step 2 will ask which one you chose and install it for you.

---

## Step 2 — Run the setup

You don't install anything by hand. One script does it all — it installs your chosen
agent, gets your computer ready, and launches the agent right into this project folder.

### On a Mac
1. Open the **Finder** and find this folder.
2. **Double-click `bootstrap-mac.command`.**
   - The first time, your Mac may say *"cannot be opened because it is from an
     unidentified developer."* If so: **right-click the file → Open → Open.** You only
     do this once.
3. A terminal window opens and walks you through everything. Just follow the prompts.

> **If double-clicking just opens the file as text** (this can happen if you
> downloaded the folder from GitHub), do this instead — it always works:
> 1. Open the **Terminal** app (press `Cmd+Space`, type `Terminal`, hit Return).
> 2. In the Terminal window, type `bash ` (the word bash and a space) — **don't press
>    Return yet.**
> 3. **Drag `bootstrap-mac.command` from Finder into the Terminal window** and let go.
>    It pastes the file's location for you.
> 4. Now press **Return.** You're off.

### On Windows
1. Open this folder in **File Explorer**.
2. **Right-click `bootstrap-windows.ps1` → Run with PowerShell.**
   - If Windows blocks it, open **PowerShell** (search for it in the Start menu), and
     the script's first line will tell you exactly what to paste. (You can also just
     copy the install command for your agent from Step 1's links — but the script is
     easier.)
3. Follow the prompts in the window that opens.

That's it. When the script finishes, **your agent is running and ready to talk.**

---

## Step 3 — Talk to your agent

The moment the agent starts, it will **introduce itself and start asking you about your
idea.** This is the fun part. It will:

1. Ask you a handful of plain-English questions about what you want to build.
2. Set up everything your computer needs (asking permission as it goes).
3. Get a first small piece working — something you can actually *see* — so you know
   this is real.

Just answer like you're talking to a person. There are no wrong answers.

---

## How to be good at this (a few tips)

- **Talk normally.** "I want a page that shows today's stock prices in a clean table"
  is a perfect instruction. You don't need technical words.
- **Go one step at a time.** Let it finish a small thing and show you, then ask for the
  next. Don't ask for the whole app in one breath.
- **When something breaks, just say so.** "That didn't work, the page is blank." The
  agent will figure it out. Breaking things is normal and nothing is ever lost.
- **Ask "why" whenever you're curious.** A good agent will explain anything in plain
  English. That's how you'll slowly become dangerous on your own.
- **Your project remembers itself.** Everything you decide gets written into a file
  called `PROJECT.md`. You can open and read it any time to see your project's story.

---

## If you get stuck

- **Re-read the agent's last message.** It usually tells you exactly what it needs.
- **Tell the agent you're confused.** Literally type "I don't understand, can you
  explain that more simply?" — it will.
- **Close and reopen.** If the agent itself seems stuck, close the terminal window and
  re-run the setup script (or just type the agent's command — `claude`, `codex`, or
  `agy` — in a terminal opened in this folder). Your work is saved; nothing is lost.

You've got this. Double-click the setup script and say hi to your new co-founder. 🚀
