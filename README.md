# 🛡️ AegisAI — FraudShield Platform

### AI-Powered Enterprise Fraud Detection & Cybersecurity Ecosystem

**BUILDFEST 2026 – National Student Hackathon**

<p align="center">

**Intelligent Defense. Proactive Security.**

An integrated AI-powered security platform designed to detect, analyze, and prevent modern digital fraud and cyber threats.

</p>

---

## 🚀 Overview

AegisAI is an AI-powered enterprise fraud detection and cybersecurity platform designed to protect banking organizations against the evolving threats of the digital era.

It combines Machine Learning, Deep Learning, Natural Language Processing, Large Language Models (LLMs), and rule-based security engines within a containerized microservices architecture.

AegisAI addresses multiple attack vectors through a unified security ecosystem, including phishing emails, deepfake voice attacks, prompt injection, credential exposure, sensitive data leakage, malicious attachments, fraudulent websites, and SMTP-based email fraud.

Instead of relying on a single detection mechanism, AegisAI implements a multi-layered defense strategy that combines intelligent threat analysis, risk scoring, automated detection, and human-in-the-loop feedback.

### 🎯 Core Objectives

- Detect sophisticated phishing and social engineering attacks.
- Identify AI-generated and deepfake voice communications.
- Prevent sensitive organizational data from reaching unauthorized external AI platforms.
- Protect LLM applications against prompt injection and jailbreak attacks.
- Identify exposed credentials and confidential information.
- Analyze suspicious attachments and malicious files.
- Detect fraudulent websites and phishing URLs.
- Prevent fraudulent outgoing email delivery.
- Provide centralized security monitoring and analysis.

---

## ✨ Key Features

| Feature | Description |
|---|---|
| AI Email Intelligence | Multilingual phishing and email fraud detection |
| Deepfake Voice Detection | CNN-BiLSTM-based synthetic voice identification |
| Intelligent DLP | 11-layer sensitive information detection engine |
| Prompt Injection Guard | Multi-layer LLM security middleware |
| Credential Intelligence | Hybrid secret and credential detection |
| Malware Analysis | Deep attachment inspection using YARA |
| Website Protection | ML-powered phishing website detection |
| SMTP Fraud Prevention | Intelligent outgoing email inspection |
| AI Security Sandbox | Isolated LLM security testing environment |
| Centralized Dashboard | Unified security monitoring interface |

---

## 🏗️ System Architecture

AegisAI follows a modular, containerized microservices architecture.

NGINX serves as the reverse proxy and frontend gateway. Individual security modules operate as independent services and communicate through a shared Docker network.

```text
                   INTERNET / EMPLOYEE DEVICES
                              |
                              v
                       +-------------+
                       |    NGINX    |
                       | Reverse Proxy|
                       +------+------+
                              |
                       +------v------+
                       |   React     |
                       |  Dashboard  |
                       +------+------+
                              |
                     AEGISAI SERVICE MESH
                              |
       +----------------------+----------------------+
       |                      |                      |
       v                      v                      v
 +-------------+        +-------------+        +-------------+
 |    Email    |        |     DLP     |        |   Prompt    |
 |  Monitoring |        |   Gateway   |        |    Guard    |
 +-------------+        +-------------+        +-------------+
       |                      |                      |
       +----------------------+----------------------+
                              |
       +----------------------+----------------------+
       |                      |                      |
       v                      v                      v
 +-------------+        +-------------+        +-------------+
 |    Voice    |        | Credential  |        | Attachment  |
 |   Scanner   |        |   Scanner   |        |   Scanner   |
 +-------------+        +-------------+        +-------------+
       |                      |                      |
       +----------------------+----------------------+
                              |
       +----------------------+----------------------+
       |                      |                      |
       v                      v                      v
 +-------------+        +-------------+        +-------------+
 |   Website   |        |    SMTP     |        |  Security   |
 |  Spoofing   |        |   Gateway   |        |   Sandbox   |
 +-------------+        +-------------+        +-------------+
                              |
                              v
                    SHARED INFRASTRUCTURE
                 +---------------------------+
                 | PostgreSQL | Redis        |
                 | Ollama     | MailHog      |
                 +---------------------------+
```

---

## 🧩 Core Security Modules

### 1. 📧 Email Monitoring & Intelligence

An automated email security engine that monitors Gmail inboxes through IMAP SSL and processes incoming emails through an eight-stage threat analysis pipeline.

**Capabilities:**
- Multilingual phishing email detection.
- AI-generated content identification.
- Credential and sensitive information scanning.
- Suspicious URL analysis.
- LLM-powered email intelligence.
- Voice attachment deepfake analysis.
- Risk scoring and analyst feedback.
- Automated threat classification.

**Technology:** RoBERTa, DeBERTa, DistilBERT, XGBoost, Ollama, FastAPI.

### 2. 🔒 Data Loss Prevention (DLP) Gateway

An 11-layer asynchronous detection engine that identifies sensitive information before it reaches external AI platforms such as ChatGPT and Gemini.

**Detection Layers:**

1. Regex-based secret detection.
2. Credit card and financial identifier detection.
3. PII detection using GLiNER NER.
4. Confidential document detection.
5. Employee and HR data detection.
6. Business strategy and intellectual property detection.
7. Shannon entropy analysis.
8. Fuzzy keyword matching using RapidFuzz.
9. Unicode and Base64 obfuscation detection.
10. Data exfiltration intent detection.
11. Semantic analysis using Mistral 7B.

**Risk Decisions:**

| Decision | Risk Score |
|---|---|
| PASS | Below 30 |
| WARN | 30–54 |
| BLOCK | 55 or above |

### 3. 💉 Prompt Injection Guard

A five-layer security middleware designed to protect LLM applications against malicious prompts, jailbreaks, and system instruction extraction.

**Detection Mechanisms:**
- Regex-based injection detection.
- YARA signature scanning.
- Transformer-based classification.
- Canary token detection.
- ProtectAI DeBERTa prompt injection classifier.
- Multi-turn attack detection.
- Suspicious prompt sanitization.

### 4. 🎙️ Deepfake Voice Scanner

An AI-powered voice security engine designed to identify synthetic and manipulated audio.

**Model Architecture:**
- Custom CNN-BiLSTM deep learning model.
- MFCC audio feature extraction.
- Random Forest ensemble.
- SHAP-based explainability.
- Ollama-powered detection explanations.
- Real-time WebSocket analysis.

**Processing Pipeline:**

```text
Audio Input
    |
    v
Librosa Preprocessing
    |
    v
MFCC Feature Extraction
    |
    v
CNN + BiLSTM Model
    |
    v
Random Forest Ensemble
    |
    v
Score Calibration
    |
    v
Risk Classification
    |
    v
SHAP Explainability
```

### 5. 🔑 Credential Scanner

A hybrid credential intelligence system that identifies exposed secrets and sensitive information across text, emails, and documents.

**Capabilities:**
- API key and password detection.
- AWS and GitHub token detection.
- Shannon entropy-based secret identification.
- Named Entity Recognition.
- LLM-powered contextual analysis.
- PDF, DOCX, EML, and image scanning.
- Risk-based classification.

### 6. 📎 Attachment Malware Scanner

A multi-phase attachment analysis engine designed to identify malicious files and suspicious embedded content.

**Analysis Capabilities:**
- File signature and MIME validation.
- PDF object and stream inspection.
- Office macro and DDE injection detection.
- Executable file analysis.
- Archive extraction and path traversal detection.
- YARA-based malware signature matching.
- File hash reputation analysis.
- Risk scoring and threat classification.

### 7. 🌐 Website Spoofing Detection — PhishGuard v3

An ML-powered phishing website detection system combining XGBoost classification with six security analysis modules.

**Detection Components:**
- XGBoost URL classification using 27 structural features.
- SSL certificate validation.
- WHOIS and DNS analysis.
- Domain age verification.
- Cookie security inspection.
- URL encoding and obfuscation detection.
- HTML analysis for suspicious login forms and redirects.
- Chrome Extension using Manifest V3.

### 8. 📨 SMTP Fraud Gateway

An intelligent SMTP security proxy that intercepts outgoing emails and analyzes them before delivery.

**Capabilities:**
- Multilingual fraud detection.
- Language identification.
- Rule-based fraud analysis.
- XGBoost classification.
- LLM-powered content analysis.
- Homograph attack detection.
- Suspicious domain identification.
- PASS, REJECT, and QUARANTINE decisions.

### 9. 🧪 AI Security Sandbox

An isolated environment for evaluating LLM security and testing data leakage and prompt injection scenarios.

**Capabilities:**
- Local Ollama LLM runtime.
- Prompt injection testing.
- DLP benchmark execution.
- Security payload testing.
- Automated benchmark report generation.
- Test result persistence.

### 10. 📊 Enterprise Security Dashboard

A centralized React-based interface that integrates the platform's security services.

**Capabilities:**
- Email threat monitoring.
- Security analysis interfaces.
- Fraud detection results.
- Module-specific dashboards.
- API-driven security workflows.

---

## 🤖 AI & Machine Learning

AegisAI combines traditional machine learning algorithms, deep learning architectures, transformer models, and locally hosted LLMs.

| Model / Technology | Application |
|---|---|
| ProtectAI DeBERTa v3 | Prompt injection detection |
| XGBoost | Website phishing detection |
| CNN-BiLSTM | Deepfake voice detection |
| Random Forest | Voice classification |
| GLiNER | Sensitive information detection |
| RoBERTa | Email phishing detection |
| DistilBERT | Email classification |
| Mistral 7B | Semantic DLP analysis |
| Qwen 3 8B | Email intelligence |
| Llama 3 | Prompt Guard chatbot |
| TinyLlama | Sandbox and fallback explanations |
| YARA | Malware pattern detection |

### LLM Infrastructure

AegisAI uses Ollama for local LLM inference with models including:

- Mistral 7B
- Qwen 3 8B
- Llama 3 / Llama 3.2
- TinyLlama

Local inference supports privacy-conscious processing in supported workflows.

---

## 🛠️ Technology Stack

| Category | Technologies |
|---|---|
| Frontend | React 18, Vite, Tailwind CSS |
| Backend | Python, FastAPI, Flask, Uvicorn |
| Machine Learning | PyTorch, Scikit-learn, XGBoost |
| Deep Learning | CNN, BiLSTM, Transformers |
| Generative AI | Ollama, Mistral, Qwen, Llama |
| NLP | Hugging Face, GLiNER, NLTK |
| Audio Processing | Librosa, MFCC |
| Security | YARA, Shannon Entropy, RapidFuzz |
| Database | PostgreSQL 16 |
| Caching | Redis 7 |
| Infrastructure | Docker, Docker Compose |
| Reverse Proxy | NGINX |
| Email Infrastructure | IMAP, SMTP, MailHog |

---

## 📁 Project Structure

```text
AegisAI-/
│
├── attachment_scanner/             # Attachment Malware Scanner
│
├── Credential_Scanner-main/        # Credential Scanner
│
├── dlp-gateway/                    # 11-Layer DLP Gateway
│
├── email_monitoring/               # Email Intelligence
│
├── fraudshield-prompt-guard/       # Prompt Injection Protection
│
├── fraudshield-voice/              # Deepfake Voice Detection
│
├── Frontend/                       # React Dashboard
│
├── nginx/                          # Reverse Proxy Configuration
│
├── outlook-plugin/                 # Outlook Integration
│
├── prompt-injection/               # Prompt Injection Model
│
├── retrain-scheduler/              # Model Retraining Support
│
├── sandbox/                        # AI Security Sandbox
│
├── smtp-fraud-gateway/             # SMTP Fraud Prevention
│
├── website_spoofing_model-main/    # PhishGuard
│
├── docker-compose.yml
├── seed_dlp.ps1
├── start-dev.ps1
├── smtp_demo.py
├── test_gateway.py
├── .gitignore
└── README.md
```

---

## ⚙️ Getting Started

### Prerequisites

| Requirement | Version |
|---|---|
| Docker Desktop | Latest |
| Docker Compose | v2+ |
| Git | Latest |
| Python | 3.10+ |
| Node.js | Compatible with frontend dependencies |

**Recommended Hardware:** 16 GB RAM or higher. Smaller configurations may work with reduced LLM models.

### 1. Clone the Repository

```bash
git clone https://github.com/adityarandive10/AegisAI-.git

cd AegisAI-
```

### 2. Configure Environment Variables

Create the DLP Gateway environment file:

```bash
cp dlp-gateway/.env.example dlp-gateway/.env
```

Configure the required environment variables:

```env
POSTGRES_URL=postgresql+asyncpg://dlp:dlp@postgres:5432/dlp
REDIS_URL=redis://redis:6379
OLLAMA_URL=http://sandbox-ollama:11434
SMTP_HOST=mailhog
SMTP_PORT=1025
```

For Gmail integration, configure the appropriate environment variables in the Docker Compose configuration:

```env
IMAP_USER=your-email@gmail.com
IMAP_PASSWORD=your-gmail-app-password
```

Use a Gmail App Password where supported. Never commit real credentials, passwords, tokens, or `.env` files to GitHub.

### 3. Build and Start the Platform

```bash
docker compose up --build
```

Docker Compose orchestrates the platform's backend services, frontend, databases, and supporting infrastructure.

The initial build may take 10–20 minutes or longer because of machine learning dependencies and model downloads.

### 4. Access the Platform

| Service | Local URL |
|---|---|
| Main Dashboard | http://localhost |
| DLP Gateway | http://localhost/api/dlp/docs |
| Prompt Guard | http://localhost/api/prompt-guard/docs |
| Voice Scanner | http://localhost/api/voice-scan/docs |
| Credential Scanner | http://localhost/api/cred-scan/ |
| Attachment Scanner | http://localhost/api/attachment-scan/docs |
| Website Spoofing | http://localhost/api/website-spoofing/ |
| SMTP Gateway | http://localhost/api/smtp-gateway/docs |
| Email Monitor | http://localhost/api/email/docs |
| Sandbox Harness | http://localhost/api/sandbox/docs |
| MailHog | http://localhost:8025 |

### 5. Stop the Platform

```bash
docker compose down
```

To remove associated Docker volumes:

```bash
docker compose down -v
```

**Warning:** Removing volumes can permanently delete locally persisted database and service data.

---

## 📡 API Reference

The platform exposes REST APIs through NGINX.

| Module | Endpoint | Method | Purpose |
|---|---|---|---|
| Email Monitor | `/emails` | GET | Retrieve monitored emails |
| Email Monitor | `/emails/{id}/analyze` | POST | Analyze an email |
| DLP Gateway | `/scan` | POST | Scan sensitive information |
| DLP Gateway | `/policies` | GET | Retrieve DLP policies |
| Prompt Guard | `/guard/check` | POST | Detect prompt injection |
| Prompt Guard | `/guard/sanitize` | POST | Sanitize suspicious prompts |
| Voice Scanner | `/analyze/voice` | POST | Analyze voice recordings |
| Credential Scanner | `/scan/text` | POST | Scan exposed credentials |
| Credential Scanner | `/scan/file` | POST | Scan uploaded documents |
| Attachment Scanner | `/analyze` | POST | Analyze attachments |
| Website Spoofing | `/analyze` | POST | Analyze suspicious URLs |
| SMTP Gateway | `/analyze` | POST | Analyze email fraud |

Interactive Swagger documentation is available through the respective API `/docs` routes.

---

## 🧠 Key Architectural Decisions

### 1. Defense in Depth
Multiple independent detection mechanisms protect against different threat categories.

### 2. Hybrid AI Detection
Combines traditional rule-based engines, machine learning classifiers, deep learning models, and LLM-powered semantic analysis.

### 3. Local LLM Infrastructure
Ollama provides locally hosted inference to support privacy-conscious AI processing.

### 4. Microservices Architecture
Independent services improve modularity, separation of concerns, and maintainability.

### 5. Human-in-the-Loop Intelligence
Analyst feedback and correction workflows support continuous improvement of detection systems.

### 6. Asynchronous Processing
The DLP engine uses asynchronous parallel scanning to execute multiple detection layers efficiently.

### 7. Explainable Security Decisions
Risk scores, detection indicators, and SHAP-based explanations help analysts understand suspicious activity.

---

## 📊 Performance Characteristics

The following are approximate timings documented for individual detection pipelines. Actual performance depends on hardware, model availability, input size, and network conditions.

| Module | Approximate Latency |
|---|---|
| Email Monitor | 5–15 seconds |
| DLP Gateway (L1–L10) | 50–200 ms |
| DLP Gateway (LLM Layer) | 5–60 seconds |
| Prompt Guard | 100–300 ms |
| Voice Scanner | 1–5 seconds |
| Credential Scanner | 200 ms–5 seconds |
| Attachment Scanner | 500 ms–10 seconds |
| Website Spoofing | 1–10 seconds |

---

## 🔮 Future Scope

- Advanced behavioral fraud analytics.
- Enterprise-wide security intelligence and correlation.
- Improved real-time fraud detection.
- Advanced threat intelligence integration.
- Distributed deployment and orchestration.
- Enhanced model evaluation and monitoring.
- Additional enterprise integrations.

---

## 🏆 BUILDFEST 2026 – National Student Hackathon

**AegisAI – FraudShield Platform** is developed for BUILDFEST 2026 – National Student Hackathon.

The project demonstrates an integrated approach to modern cybersecurity by combining Artificial Intelligence, Machine Learning, Deep Learning, Generative AI, and enterprise security engineering.

Our objective is to build a unified, intelligent security ecosystem capable of identifying emerging digital threats and strengthening the security of modern financial and enterprise systems.

---

## 👨‍💻 Contributors

Developed by a team passionate about:

- Artificial Intelligence and Machine Learning
- Cybersecurity and Threat Intelligence
- Backend Engineering and Distributed Systems
- Generative AI and LLM Applications

---

## 📜 License

This project is licensed under the MIT License. See the `LICENSE` file for details.

---

<p align="center">

# 🛡️ AegisAI

### Intelligent Defense. Proactive Security.

*Securing the future of digital banking with AI.*

**BUILDFEST 2026 – National Student Hackathon**

</p>
