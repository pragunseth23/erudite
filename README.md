# Erudite: Proof-of-Concept of an AI-Generated Dynamic Webpage

A single-page web application that dynamically generates its entire UI, HTML structure, CSS styling, and content using AI. Each page is uniquely created with creative, sophisticated designs powered by Ollama or OpenAI. Click the generate button to discover a completely new page every time.

## Features

- Fully AI-generated pages (HTML, CSS, content, layout)
- Dynamic content generation on button click
- Creative, light mode aesthetic with vibrant gradients
- Comprehensive, detailed content (2000-3000+ words per page)
- Local AI support via Ollama
- OpenAI API compatibility
- No build process or dependencies

## Prerequisites

- Ollama (recommended) or OpenAI API key
- Python 3.x or Node.js
- Modern web browser

## Installation

1. Clone the repository:
   ```bash
   git clone <your-repo-url>
   cd experimentation
   ```

2. Install Ollama (if using local AI):
   - Visit https://ollama.ai and install Ollama
   - Pull a model:
     ```bash
     ollama pull gemma3:4b
     ```

3. Start Ollama (if using local AI):
   ```bash
   ollama serve
   ```

## Running the Application

A local server is required to run this application. Opening the HTML file directly will cause CORS errors when connecting to Ollama.

### Option 1: Startup Script
```bash
chmod +x start-server.sh
./start-server.sh
```

### Option 2: Python Server
```bash
python3 server.py
```

### Option 3: Node.js Server
```bash
node server.js
```

### Option 4: Python HTTP Server
```bash
python3 -m http.server 8000
```

Open http://localhost:8000/index.html in your browser.

## Usage

1. Start the local server using one of the options above
2. Open http://localhost:8000/index.html in your browser
3. Click the "Generate" button to create your first AI-generated page
4. Click "Regenerate" (fixed at top right) whenever you want to explore a new topic and design

### Using Ollama

The application automatically detects and uses your local Ollama models. Simply ensure Ollama is running:

```bash
ollama serve
```

### Using OpenAI

Open browser console (F12) and run:

```javascript
localStorage.setItem('openai_api_key', 'your-api-key-here');
localStorage.setItem('use_ollama', 'false');
location.reload();
```

### Changing Models

To use a specific Ollama model, open browser console (F12) and run:

```javascript
localStorage.setItem('ollama_model', 'your-model-name');
location.reload();
```

List available models:
```bash
ollama list
```

## Project Structure

```
.
├── index.html          # Main application file
├── server.py           # Python server script
├── server.js           # Node.js server script
├── start-server.sh     # Startup script
└── README.md          # Documentation
```

## How It Works

1. Model detection: Automatically detects available Ollama models or uses OpenAI
2. User interaction: Click the "Generate" button to begin
3. Topic generation: AI generates a random, fascinating topic
4. Page generation: AI creates a complete HTML page including structure, CSS, and comprehensive content
5. Display: The generated page replaces the loading screen, ready to explore

## Troubleshooting

### Cannot Connect to Ollama

1. Verify Ollama is running:
   ```bash
   ollama serve
   ```

2. Test the connection:
   ```bash
   curl http://localhost:11434/api/tags
   ```

3. Check model availability:
   ```bash
   ollama list
   ```

4. Use a local server (required):
   - Do not open the HTML file directly
   - Always use one of the server options

### CORS Errors

Ensure you are:
- Using a local server (not opening file directly)
- Running server on port 8000
- Accessing via http://localhost:8000/index.html

### Reset Settings

To reset all stored settings:

```javascript
localStorage.clear();
location.reload();
```

## Security

API keys are stored locally in browser localStorage. They are never sent to any server except the API provider (OpenAI or Ollama). No keys are committed to the repository.

## Contributing

Contributions are welcome and appreciated. Please feel free to submit a Pull Request.

## License

This project is open source and available under the MIT License.

## Acknowledgments

- Ollama for local AI generation
- OpenAI API for cloud-based generation
