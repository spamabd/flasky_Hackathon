#!/bin/bash

# Web application ki health check karne ke liye Curl ka istemal karein
# Port 80 (NGINX) par check bhejenge kyunki user yahan se aata hai
STATUS_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost/)

if [ "$STATUS_CODE" -ne 200 ]; then
    echo "$(date): ALERT! Application is down with status code $STATUS_CODE. Auto-healing triggered..." >> /home/ubuntu/app_health.log
    
    # Project folder ke andar jaakar containers ko restart karein
    cd /home/ubuntu/DEVOPS_PHASE_1_HACKATHON/flasky_Hackathon
    docker compose restart
else
    echo "$(date): SUCCESS! Application is running perfectly (200 OK)." >> /home/ubuntu/app_health.log
fi

