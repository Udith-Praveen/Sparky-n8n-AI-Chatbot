# Sparky: The AI Car Nerd 🏎️💨

Sparky is a specialized AI chatbot designed for automotive enthusiasts. Unlike generic assistants, Sparky is "tuned" to only discuss cars, racing, and mechanics. It uses a custom **n8n** backend with **Llama 3 (via Groq)** and **Wikipedia** integration to provide passionate, accurate, and up-to-date responses.

## 🚀 Features

*   **Strict Car-Only Policy:** The AI uses a moderation layer to humorously refuse non-automotive topics.
*   **Real-Time Knowledge:** Integrates with the Wikipedia API to fetch specs and history for specific car models.
*   **Distinct Persona:** Speaks like a mechanic/racer—slang-heavy, enthusiastic, and opinionated.
*   **Immersive Frontend:** A "Dark Mode" UI with:
    *   Real engine sound effects (Idle & Nitro).
    *   Dynamic 3D background (Three.js road & rain).
    *   "Nitro" mode that accelerates the visual effects.
*   **Interaction Logging:** All chats are logged to Google Sheets for analytics.

## 🛠️ Tech Stack

*   **Backend:** [n8n](https://n8n.io/) (Workflow Automation)
*   **AI Models:** Llama 3-70b (via [Groq](https://groq.com/))
*   **Frontend:** HTML5, TailwindCSS, Three.js
*   **Integrations:** Wikipedia API, Google Sheets, Custom Webhooks

## 📂 Project Structure

```
├── Supercar Garage AI Workflow (Groq Edition).json  # The n8n workflow file
├── index.html                                       # The frontend user interface
├── n8n_setup_instructions.txt                       # Docker setup guide
├── engine_idle.mp3                                  # Audio asset
├── nitro.mp3                                        # Audio asset
└── start_sparky_tunnel.bat                          # Helper script for ngrok
```

## ⚡ Quick Start

### 1. Backend Setup
1.  Install **Docker Desktop** and **n8n** (see `n8n_setup_instructions.txt`).
2.  Import the `Supercar Garage AI Workflow (Groq Edition).json` into your n8n instance.
3.  Configure your **Groq API Key** and **Google Sheets** credentials in n8n.
4.  Activate the workflow.
5.  Start the persistent tunnel (e.g., using `start_sparky_tunnel.bat` or similar).

### 2. Frontend Setup (Important for Audio)
Because the frontend loads audio files (`engine_idle.mp3`, `nitro.mp3`) dynamically through the browser's `fetch()` API, you **cannot** simply double-click `index.html`. Most modern browsers will block this due to CORS (Cross-Origin Resource Sharing) security policies.

To make the MP3 files work correctly, you must serve this folder using a local web server:

*   **VS Code:** Install the "Live Server" extension, right-click `index.html`, and select *Open with Live Server*.
*   **Python:** Open a terminal in this directory and run `python -m http.server`. Then go to `http://localhost:8000` in your browser.
*   **Node.js:** Open a terminal in this directory, run `npx serve .` and open the provided `http://localhost:3000` link.

The UI will automatically connect to your backend webhook. If your backend tunnel URL changes, you can override it by adding `?backend=https://YOUR_NEW_TUNNEL_URL` to your frontend's browser address, or by updating line 716 in `index.html`.

## 🎥 Video Demo
https://drive.google.com/drive/folders/1R4VpiJacLxyXEO0iRXZZKBkPwiOcnii1

## 📝 License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
