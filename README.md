# Glite AI - Large Action Model (LAM) 🧠⚡

Glite AI is an advanced Large Action Model capabilities engine designed to **architect functional UI interfaces** and **generate specialized AI assistants** on the fly. unlike traditional LLMs, Glite AI focuses on **Action**—generating code, verifying logic, and constructing robust web applications instantly.

## 🚀 Features

-   **Dynamic UI Engine**: Generates stunning, custom HTML/Tailwind interfaces based on prompt (Cyberpunk, Minimalist, etc.).
-   **Strict Logic Injection**: Enforces functional requirements (IDs, JS logic) to ensure generated apps *actually work*.
-   **Image Generation**: Integrated "Tag-Based" image generation for consistent visuals.
-   **Identity Enforcement**: Server-side interceptors to strictly maintain custom persona identity.
-   **Downloadable Output**: Users can download their generated AI assistants as standalone `.html` files.

## 🛠️ Installation & Setup

### Prerequisites
-   Node.js (v18+)
-   Python (v3.10+)
-   Groq API Key

### 1. Backend Setup (The Brain)
The backend is a FastAPI server powered by Llama-3 (via Groq).

```bash
cd backend
python -m venv venv
# Windows:
venv\Scripts\activate
# Mac/Linux:
source venv/bin/activate

pip install -r requirements.txt
```

**Environment Variables:**
Create a `.env` file in the `backend/` folder:
```env
GROQ_API_KEY=your_groq_api_key_here
```

**Run the Backend:**
```bash
uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

### 2. Frontend Setup (The Interface)
The frontend is a React/Vite application.

```bash
# In the root directory
npm install
npm run dev
```
Access the app at `http://localhost:5173`.

## 🧠 Training Your LAM
You can "feed" Glite AI specific knowledge or business rules without retraining a model.

1.  Open `backend/main.py`.
2.  Locate the section: `CUSTOM_KNOWLEDGE_BASE`.
3.  Paste your specific constraints, knowledge, or defining traits there.
    ```python
    CUSTOM_KNOWLEDGE_BASE = """
    - Glite AI specializes in [Your Domain].
    - It always uses [Your Brand Colors].
    """
    ```
4.  The system automatically injects this into the generation context.

## 🔒 Security & GitHub Upload
This repository is configured for security:
-   `.gitignore` excludes all `.env` files and `node_modules`.
-   **NEVER** force-add your `.env` file to git.
-   The backend is currently open (`allow_origins=["*"]`) for local development. For production deployment, update `main.py` to restrict origins to your specific domain.

## 📜 License
[Your License Here]