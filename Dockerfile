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