Free n8n Hosting with Docker, Hugging Face Spaces & Supabase

This guide demonstrates how to host n8n workflow automation for free using:

Supabase → Free PostgreSQL database
Hugging Face Spaces → Free container hosting
Docker → Containerized n8n instance

You’ll have a fully functional n8n instance with webhook workflows accessible publicly.

1️⃣ Prerequisites
Hugging Face account: https://huggingface.co
Supabase account: https://supabase.com
Optional: Git CLI / VS Code
Basic command-line knowledge
2️⃣ Create Supabase Project
Go to Supabase → New Project
Fill in:
Field	Example / Demo
Project Name	n8n-demo-db
Password	demo_password_123
Region	nearest to you
After creation, note database credentials for n8n environment variables:
ENV Variable	Example / Demo
DB_HOST	db.yourproject.supabase.co
DB_PORT	5432
DB_NAME	postgres
DB_USER	postgres
DB_PASSWORD	demo_password_123
3️⃣ Create Hugging Face Space
Go to Spaces → New Space
Fill in:
Field	Suggested Value
Name	n8n
SDK	Gradio (will override with Docker)
Hardware	Free: 1 CPU, 4 GB RAM
Recommended: 2 vCPU, 16 GB RAM
Enable Dockerfile support → we’ll deploy using a custom Dockerfile
4️⃣ Prepare Dockerfile

Create a file called Dockerfile:

# Pull latest n8n image
FROM docker.n8n.io/n8nio/n8n:latest

# Permissions
USER root
RUN chown -R 1000:1000 /home/node/.n8n
USER node

# Environment variables (demo)
ENV N8N_PORT=7860
ENV N8N_HOST=0.0.0.0
ENV N8N_PROTOCOL=https
ENV N8N_ENCRYPTION_KEY="demo_encryption_key_123"

ENV DB_TYPE=postgresdb
ENV DB_POSTGRESDB_HOST=db.yourproject.supabase.co
ENV DB_POSTGRESDB_PORT=5432
ENV DB_POSTGRESDB_DATABASE=postgres
ENV DB_POSTGRESDB_USER=postgres
ENV DB_POSTGRESDB_PASSWORD=demo_password_123
ENV N8N_ENFORCE_SETTINGS_FILE_PERMISSIONS=true

ENV WEBHOOK_URL=https://your-hf-username-n8n.hf.space/
ENV N8N_EDITOR_BASE_URL=https://your-hf-username-n8n.hf.space/

# Keep-alive script
COPY keep_alive.sh /home/node/keep_alive.sh
RUN chmod +x /home/node/keep_alive.sh

# Start n8n + keep-alive
CMD ["sh", "-c", "/home/node/keep_alive.sh & n8n start"]

Replace your-hf-username-n8n with your HF username.

5️⃣ Create Keep-Alive Script

Create keep_alive.sh in the same folder:

#!/bin/bash
# Ping n8n webhook every 5 minutes to keep HF Space awake
while true
do
  curl -s https://your-hf-username-n8n.hf.space/webhook/demo-workflow-id > /dev/null
  echo "$(date) - Ping sent to n8n webhook" >> /home/node/keep_alive.log
  sleep 300
done
Replace demo-workflow-id with your n8n workflow ID
Ensures HF container does not sleep, so webhook triggers respond instantly
6️⃣ Deploy to Hugging Face
Push your files (Dockerfile + keep_alive.sh) to your HF Space repo
HF automatically builds the Docker container (~1–2 min)
Open Space URL:
https://your-hf-username-n8n.hf.space

You should see the n8n UI.

7️⃣ Activate Workflows
Open your workflow in n8n
Click “Activate” for webhook workflows
Use the public webhook URL to trigger automation externally (ElevenLabs, Zapier, etc.)

Example:

https://your-hf-username-n8n.hf.space/webhook/demo-workflow-id
8️⃣ Testing

Test webhook using curl:

curl https://your-hf-username-n8n.hf.space/webhook/demo-workflow-id

If you get a response, your workflow is ready and always active.

9️⃣ Notes / Tips
Always use HF Space URL, not localhost
Keep-alive script prevents HF free container from sleeping
For production-grade automation:
Upgrade HF hardware (2 vCPU, 16 GB RAM)
Use a strong N8N_ENCRYPTION_KEY
References
n8n Documentation
Supabase Documentation
Hugging Face Spaces Documentation