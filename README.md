# n8n Local Portable Workflow for Video 🎬

Run your own automation platform on your computer — optimized for **video and audio processing**! This project helps you set up [n8n](https://n8n.io) with FFmpeg so you can automate video editing tasks without writing code.

## What Does This Project Do?

This starter kit runs n8n on your own computer using Docker. It's specifically designed for **video and file manipulation**:

- 🎥 **FFmpeg included** — Convert, trim, merge, and process video/audio files directly in your workflows
- 📁 **Local file access** — Read and write files to the `.n8n_files/` folder from your workflows
- 💾 **Portable data** — All your n8n settings, workflows, and credentials are stored in `.n8n_docker/`
- 🔄 **Easy to swap** — Manage multiple n8n instances by simply swapping out the `.n8n_docker/` folder
- 🔒 **Private & secure** — Everything runs locally on your computer

---

## Video Processing with FFmpeg

Since this starter includes FFmpeg, you can use the **Execute Command** node in n8n to run video commands. Some examples:

| Task | FFmpeg Command |
|------|---------------|
| Convert video to MP4 | `ffmpeg -i input.mov -c:v libx264 output.mp4` |
| Extract audio | `ffmpeg -i video.mp4 -vn -acodec mp3 audio.mp3` |
| Trim a clip | `ffmpeg -i input.mp4 -ss 00:00:10 -to 00:00:30 -c copy clip.mp4` |
| Create thumbnail | `ffmpeg -i video.mp4 -ss 00:00:05 -frames:v 1 thumb.jpg` |

Files in `.n8n_files/` are accessible at `/home/node/.n8n-files` inside your workflows.

---

## Getting Started

### Step 1: Install Docker

Docker is a tool that runs apps in a container (like a mini virtual computer). You need it to run n8n.

**Download Docker Desktop:**
- 🍎 **Mac**: [Download for Mac](https://docs.docker.com/desktop/setup/install/mac-install/)
- 🪟 **Windows**: [Download for Windows](https://docs.docker.com/desktop/setup/install/windows-install/)
- 🐧 **Linux**: [Download for Linux](https://docs.docker.com/desktop/setup/install/linux/)

> **Note:** Docker Desktop includes Docker Compose, which you'll need to run this project.

After downloading, install it and make sure Docker Desktop is running (you'll see a whale icon 🐳 in your menu bar/taskbar).

---

### Step 2: Download This Project

If you haven't already, download or clone this project to your computer.

---

### Step 3: Create Your Environment File

1. Open the project folder in your file explorer
2. Create a new file called `.env` (just the letters "dot env")
3. You can leave it empty for now, or add any API keys you need later

---

### Step 4: Run n8n

1. Open **Terminal** (Mac/Linux) or **Command Prompt** (Windows)
2. Navigate to this project folder:
   ```bash
   cd path/to/n8n-local-video-starter
   ```
3. Start n8n with this command:
   ```bash
   docker compose up
   ```

You'll see some text scrolling — that's n8n starting up! ☕

---

### Step 5: Open n8n

Once you see messages about n8n being ready, open your web browser and go to:

🌐 **http://localhost:5678**

That's it! You should see the n8n setup screen. Create your account and start automating!

---

## Useful Commands

| What you want to do | Command |
|---------------------|---------|
| Start n8n | `docker compose up` |
| Start n8n in the background | `docker compose up -d` |
| Stop n8n | `docker compose down` |
| See if n8n is running | `docker compose ps` |
| View logs | `docker compose logs` |

---

## Where Is My Data Stored?

Your data is saved in two important folders:

### 📁 `.n8n_files/` — Your Working Files
This is where your workflows can **read and write files**. Use this folder to:
- Drop in videos you want to process
- Find your processed/converted files
- Store any files your workflows create

In your n8n workflows, this folder is accessible at `/home/node/.n8n-files`

### 💾 `.n8n_docker/` — Your n8n Instance Data
This folder contains **everything** about your n8n setup:
- All your workflows
- Your credentials and settings
- Your user account

**Pro tip:** Want to run multiple n8n setups? Simply:
1. Stop n8n (`docker compose down`)
2. Rename `.n8n_docker/` to something like `.n8n_docker_project1/`
3. Start n8n again — it'll create a fresh `.n8n_docker/` folder
4. Swap folders anytime to switch between different n8n instances!

These folders are created automatically when you first run n8n.

---

## Troubleshooting

**"Docker is not running"**
- Make sure Docker Desktop is open and running

**"Port 5678 is already in use"**
- Another app is using that port. Close it or change the port in `docker-compose.yml`

**Can't access http://localhost:5678**
- Wait a minute for n8n to fully start
- Check the terminal for any error messages

---

## Need Help?

- 📖 [n8n Documentation](https://docs.n8n.io)
- 💬 [n8n Community Forum](https://community.n8n.io)
- 🐙 [n8n GitHub](https://github.com/n8n-io/n8n)

---

Happy automating! 🎬🎉
