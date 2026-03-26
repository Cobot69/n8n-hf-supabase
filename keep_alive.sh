#!/bin/bash
# Keep HF Space awake by pinging n8n webhook every 5 minutes
while true
do
  curl -s https://your-hf-username-n8n.hf.space/webhook/demo-workflow-id > /dev/null
  echo "$(date) - Ping sent to n8n webhook" >> /home/node/keep_alive.log
  sleep 300
done