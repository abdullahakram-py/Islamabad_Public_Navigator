ISLAMABAD PUBLIC NAVIGATOR

Files:
- Navigator.h / Navigator.cpp: C++ route engine and data management
- testserver.cpp: HTTP API and server
- frontend/index.html: responsive passenger/admin website
- stops.txt: 30 stop records
- routes.txt: 40 route connections
- httplib.h and json.hpp: keep your existing external header libraries in this folder

BUILD (MSYS2 UCRT64 terminal, from this project folder):
g++ -std=c++17 -O2 -pthread testserver.cpp Navigator.cpp -o testserver.exe -lws2_32

RUN:
./testserver.exe

Open:
http://127.0.0.1:8080

Demo admin password:
ChangeMe-Admin-2026

Before sharing beyond a classroom demo, set IPN_ADMIN_PASSWORD to a strong private password.
This project uses the supplied sample stop/connection data. It is NOT connected to an official
CDA live vehicle-location, service-alert, or verified fare feed. Distances/fares/times are estimates.
The map requires an internet connection for OpenStreetMap tiles and Leaflet CDN assets.

ALWAYS-ON HOSTING (Render):
- Push this project to a GitHub repository.
- In Render, choose New > Blueprint, connect the repository, and deploy render.yaml.
- When prompted, set IPN_ADMIN_PASSWORD to a strong, unique password. Never commit it.
- Render creates an always-on paid web service and a persistent disk for feedback and admin edits.
- After deployment, open the *.onrender.com URL shown in the Render dashboard.
- The app uses Render's PORT setting automatically. IPN_DATA_DIR points saved data to the disk.
- Free hosting may sleep when idle and does not provide the always-on behavior requested.

The Dockerfile can also be deployed to another Docker-compatible always-on server. Configure
IPN_ADMIN_PASSWORD, set IPN_DATA_DIR to a writable persistent directory, and expose the PORT
environment variable (defaults to 8080).
