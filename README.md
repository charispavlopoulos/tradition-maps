# Tradition Maps — Παράδοση στην Ελλάδα

An interactive web application that maps the musical and cultural traditions of Greece — dances, songs, customs, festivals, local products, museums and religious landmarks — onto an interactive map, together with the place each tradition belongs to.

> **MSc thesis application**
> **Author:** Charalampos Pavlopoulos (Χαράλαμπος Παυλόπουλος)
> **Programme:** MSc «Ψηφιακός Πολιτισμός, Έξυπνες Πόλεις, IoT και Προηγμένες Ψηφιακές Τεχνολογίες»
> **Department:** Department of Informatics (Τμήμα Πληροφορικής)
> **University:** University of Piraeus (Πανεπιστήμιο Πειραιώς)

| | |
|---|---|
| Source code | <https://github.com/charispavlopoulos/tradition-maps> |
| Docker image | <https://hub.docker.com/r/charispav/tradition-maps> (`latest`, `1.0` · amd64 + arm64) |

---

## Contents

1. [What the app is about](#1-what-the-app-is-about)
2. [What the app is for](#2-what-the-app-is-for)
3. [Features by user role](#3-features-by-user-role)
4. [Current content](#4-current-content)
5. [Architecture and tech stack](#5-architecture-and-tech-stack)
6. [Running the app](#6-running-the-app)
7. [Configuration](#7-configuration)
8. [Managing an installation](#8-managing-an-installation)
9. [Backing up and moving content](#9-backing-up-and-moving-content)
10. [Data model](#10-data-model)
11. [Project structure](#11-project-structure)
12. [Development without Docker](#12-development-without-docker)
13. [Troubleshooting](#13-troubleshooting)
14. [Known limitations](#14-known-limitations)
15. [Sources and licences of the content](#15-sources-and-licences-of-the-content)

---

## 1. What the app is about

**Tradition Maps** («Παράδοση στην Ελλάδα») is a web application for recording and presenting elements of Greece's intangible cultural heritage geographically. Every tradition is attached to a **place** (e.g. Σουφλί, Κοζάνη, Μαστιχοχώρια Χίου), and every place is shown as a marker on a map of Greece. Clicking a marker shows the place's traditions; each tradition has a short and a detailed description, a photo gallery, its sources, and links to YouTube, Google and Visit Greece.

Behind the public site there is an **admin panel** where the person responsible for the content adds and edits places, texts and photos through simple forms. No programming knowledge is needed.

The interface is in Greek.

## 2. What the app is for

The app was built as the practical part of my MSc thesis at the University of Piraeus. Its goals are:

- **Digital documentation:** to record traditions in a structured way (name, category, description, history, sources, photos) instead of scattered texts.
- **Highlighting the link to place:** intangible heritage is by definition tied to specific communities and places. A map makes that link visible and lets visitors compare regions.
- **Open access:** anyone can explore the content without an account, on a computer, tablet or phone.
- **Sustainable curation:** non-technical curators can keep the content up to date through the admin panel.
- **Reproducibility:** the whole system runs in Docker, so it can be installed on any computer with one command and behaves the same everywhere.

## 3. Features by user role

There are two roles. There is no user registration. The public site is open to everyone, and the admin panel uses a single admin account defined in the configuration. Permissions are enforced **on the server**: all read requests are public, while every create, update, delete or upload request needs a valid JWT.

### Visitor (public user, no login)

- **Interactive map** (Leaflet + OpenStreetMap): pan and zoom; one marker per place showing how many traditions it has; nearby places are clustered at small zoom levels, coloured by their dominant category.
- **Side panel** with the selected place's description and its traditions.
- **Category filters** (Φεστιβάλ, Μουσείο, Εκκλησία, Μουσική, Χορός, Φαγητό, Άλλο); the map auto-fits to the matching places.
- **Search** by place name, region or tradition.
- **"Κοντά μου"** (near me): centres the map on the visitor's location, if they allow it in the browser.
- **Place page:** description, region, mini-map and a card for every tradition.
- **Tradition details:** full text with sources, a photo gallery with a full-screen lightbox, photographer credits, and external links.
- **«Μέρη» list:** all places as cards, with search and sorting (alphabetical, by region, by number of traditions).
- **«Σχετικά» page:** the purpose of the app, with statistics computed live from the database.
- Responsive layout, and custom 404/500 pages in Greek.

### Administrator (login at `/admin`)

- **Login** with username and password; the session lasts up to 24 hours (JWT).
- **Dashboard:** total places, traditions and categories in use, plus the number of traditions per category.
- **Places:** list, add, edit and delete. Deleting a place also deletes all of its traditions, after a confirmation.
- **Traditions:** add, edit and delete within each place.
- **Rich-text editor** (Quill) for the detailed description: headings, bold text, lists and links.
- **Images:** upload one or more files, or add an image by URL. Uploads are resized to at most 1200 px wide and converted to WebP. The first image is the main one.
- **Validation:** required fields, coordinate ranges and URL formats are checked on the server.
- **Preview:** opens the public page of a place directly.

| Function | Visitor | Admin |
|---|:---:|:---:|
| Map, filters, search, "near me" | ✓ | ✓ |
| Place pages and tradition details | ✓ | ✓ |
| Place list with sorting, About page | ✓ | ✓ |
| Admin login and dashboard | — | ✓ |
| Create / edit / delete places and traditions | — | ✓ |
| Upload and manage photos | — | ✓ |

## 4. Current content

The repository and the Docker image ship with the content entered so far. It is loaded **automatically** on first start (see [6.3](#63-how-the-content-is-loaded-automatically)).

| Place | Region | Traditions |
|---|---|---|
| Πωγώνι | Ήπειρος | Ηπειρώτικο Πολυφωνικό Τραγούδι · Πωγωνίσιος Χορός · Μονή Παναγίας Μολυβδοσκεπάστου |
| Καλαμάτα | Πελοπόννησος | Καλαματιανός Χορός · Καλαματιανό Μαντήλι · Ελιά Καλαμάτας |
| Μαστιχοχώρια Χίου | Βόρειο Αιγαίο | Καλλιέργεια της Μαστίχας · Μουσείο Μαστίχας Χίου · Τα Ξυστά του Πυργίου |
| Κοζάνη | Δυτική Μακεδονία | Μωμόγεροι (Μωμοέρια) · Ιστορικό-Λαογραφικό Μουσείο Κοζάνης · Φανοί της Κοζάνης |
| Πάτρα | Πελοπόννησος | Πατρινό Καρναβάλι · Ναός Αγίου Ανδρέα |
| Σουφλί | Ανατολική Μακεδονία και Θράκη (Έβρος) | Σηροτροφία και Μετάξι του Σουφλίου · Μουσείο Μετάξης (ΠΙΟΠ) · Ζωναράδικος Χορός |

**6 places, 17 traditions**, covering all 7 categories. Every place has a cover photo, and 10 traditions have photo galleries (20 photos in total).

## 5. Architecture and tech stack

The app uses a classic three-tier architecture: the browser (presentation), a Node.js/Express server (application) and PostgreSQL plus a file store for photos (data). A single server serves the public site, the REST API and the admin SPA, all on one port (default **3000**).

```
 Browser (visitor)      Browser (admin)          OpenStreetMap tiles
        │                      │                          ▲
        ▼                      ▼                          │
 ┌──────────────── Docker Compose ─────────────────────────────────┐
 │  app  (Node.js 20 · Express)                                     │
 │   ├─ EJS public pages   (/ /map /info /about /place/:id)         │
 │   ├─ REST API           (/api/places …)  ← JWT for writes        │
 │   ├─ Auth               (/auth/login → JWT, 24 h)                │
 │   ├─ Upload             (multer + sharp → WebP)                  │
 │   ├─ Admin SPA          (/admin, React build)                    │
 │   └─ autoseed           (loads bundled content into an empty DB) │
 │            │                                │                    │
 │            ▼                                ▼                    │
 │  postgres (PostgreSQL 16)          volume: uploads_data (photos) │
 │  volume: postgres_data                                           │
 └──────────────────────────────────────────────────────────────────┘
```

| Layer | Technology |
|---|---|
| Server | Node.js 20, Express 4, EJS 3, dotenv |
| Database | PostgreSQL 16, Sequelize 6, pg |
| Map | Leaflet 1.9.4, Leaflet.markercluster 1.4.1, OpenStreetMap tiles |
| Admin panel | React 18, React Router 6, Vite 5, Quill 2 |
| Styling | Bootstrap 5.3, Bootstrap Icons |
| Images | multer, sharp (WebP, max width 1200 px) |
| Security / validation | JWT (jsonwebtoken), express-validator |
| Containers | Docker, Docker Compose, multi-stage Dockerfile |

## 6. Running the app

You can install the app in two ways. **Both start with the full content already loaded.**

| | A. From source (GitHub) | B. Ready-made image (Docker Hub) |
|---|---|---|
| Requires | Docker + Git (or a ZIP download) | Docker only |
| First start | a few minutes (local build) | faster (download only) |
| Access to the code | yes; you can modify and rebuild | no |
| Backup/transfer scripts | included | not included |
| Best for | studying the code, development | quick evaluation and demos |

### Prerequisite: Docker

- **Windows / macOS:** install [Docker Desktop](https://www.docker.com/products/docker-desktop/) and start it. It must be running whenever you use the app.
- **Linux:** install Docker Engine and the Docker Compose plugin.

Run the commands below in a terminal: PowerShell on Windows, Terminal on macOS or Linux.

### 6.1 Option A — from source (GitHub)

```bash
git clone https://github.com/charispavlopoulos/tradition-maps.git
cd tradition-maps

# optional but recommended: set your own passwords (see section 7)
cp .env.example .env        # Windows PowerShell: copy .env.example .env

docker compose up -d --build
```

Without Git: on the repository page, click **Code → Download ZIP**, unzip the file, open a terminal in the folder and run `docker compose up -d --build`.

### 6.2 Option B — ready-made image (Docker Hub)

You only need the file `docker-compose.hub.yml`. It runs the image `charispav/tradition-maps:latest` next to the official `postgres:16-alpine` image.

```bash
mkdir tradition-maps && cd tradition-maps
curl -O https://raw.githubusercontent.com/charispavlopoulos/tradition-maps/main/docker-compose.hub.yml
docker compose -f docker-compose.hub.yml up -d
```

If you'd rather not use Compose, you can run the two containers with plain `docker run`:

```bash
docker network create tradition-net
docker run -d --name tm-db --network tradition-net \
  -e POSTGRES_USER=admin -e POSTGRES_PASSWORD=secret -e POSTGRES_DB=tradition_maps \
  -v tm_pg:/var/lib/postgresql/data postgres:16-alpine
docker run -d --name tm-app --network tradition-net -p 3000:3000 \
  -e DATABASE_URL=postgres://admin:secret@tm-db:5432/tradition_maps \
  -e JWT_SECRET=change_me -e ADMIN_USER=admin -e ADMIN_PASS=admin123 \
  -v tm_uploads:/app/public/uploads charispav/tradition-maps:latest
```

(Wait a few seconds for the database to start before you run the second command.)

### 6.3 How the content is loaded automatically

The image contains the `data-export/` folder, which holds a `pg_dump` of the database and the photos. On every start, `backend/autoseed.js` checks whether the database is empty:

- **Empty database:** it inserts all places and traditions, resets the ID sequences and copies the photos into the uploads volume.
- **Database that already has data:** it does nothing, so the admin's changes survive restarts.

This works for both options. To turn it off, add `AUTO_SEED=false` to the `environment:` section of the `app` service in the compose file.

### 6.4 Open the app

- Public site: <http://localhost:3000>
- Admin panel: <http://localhost:3000/admin>. Default credentials are `admin` / `admin123`; change them as described in section 7.

If the map shows six places, the installation worked.

## 7. Configuration

Put your settings in a `.env` file next to the compose file. Start from `.env.example`. If there is no `.env`, the defaults below apply. They are fine for local testing only.

| Variable | Meaning | Default |
|---|---|---|
| `ADMIN_USER` | Admin username | `admin` |
| `ADMIN_PASS` | Admin password; **change it** for any real use | `admin123` |
| `JWT_SECRET` | Secret used to sign admin tokens (a long random string) | `change_me_in_production` |
| `PORT` | Port on your computer where the app is served | `3000` |
| `DB_USER`, `DB_PASS` | Database credentials, applied when the database is first created | `admin`, `secret` |

The compose files build `DATABASE_URL` from `DB_USER` and `DB_PASS` themselves. The `DATABASE_URL` line in `.env.example` is only needed when you run the app without Docker.

## 8. Managing an installation

Run these commands in the installation folder. For **Option B**, add `-f docker-compose.hub.yml` after `docker compose`.

| Command | Effect |
|---|---|
| `docker compose ps` | Show container status |
| `docker compose up -d` | Start the app |
| `docker compose down` | Stop the app (data is kept) |
| `docker compose logs app --tail 50` | Show the latest app log lines |
| `docker compose up -d --build` | *(Option A)* rebuild after code changes; data is kept |
| `docker compose pull` then `up -d` | *(Option B)* update to the newest image; data is kept |
| `docker compose down -v` | Stop and **permanently delete** the database and photos; the bundled content is reloaded on the next start |

Both containers use a restart policy, so the app comes back up automatically when Docker Desktop starts.

`docker compose exec app node seed.js` loads a small set of demo data and **wipes all existing content first**. You don't need it in normal use.

## 9. Backing up and moving content

The content lives in two places: the texts in PostgreSQL and the photos in the `uploads_data` volume. Always move the two together. Option A includes two Windows scripts you can run with a double-click:

- **`export-data.bat`** checks that the app is running, asks before overwriting an existing export, writes the database to `data-export/tradition_maps.sql` (`pg_dump`) and copies the photos to `data-export/uploads/`. It changes nothing in the app, so you can use it for regular backups.
- **`import-data.bat`** finds `data-export` (or a folder passed as an argument), asks for confirmation, starts the app if needed, waits for the database, loads the SQL (**this replaces the existing content**), restarts the app and copies the photos.

Because the same `data-export/` folder is used by the automatic loader, committing a fresh export also updates the initial content of new installations. For a first installation you don't need to import anything.

**macOS / Linux** (the .bat files are Windows-only). Replace `admin` with your `DB_USER` if you changed it:

```bash
# export
docker compose exec -T postgres pg_dump -U admin -d tradition_maps --clean --if-exists --no-owner --no-privileges > data-export/tradition_maps.sql
docker compose cp app:/app/public/uploads/. data-export/uploads

# import
docker compose cp data-export/tradition_maps.sql postgres:/tmp/tradition_maps.sql
docker compose exec postgres psql -U admin -d tradition_maps -f /tmp/tradition_maps.sql
docker compose cp data-export/uploads/. app:/app/public/uploads
```

Run the scripts from the project folder where the app is running, because Docker Compose identifies the containers by the folder name.

## 10. Data model

Two entities with a one-to-many relationship and cascade delete:

```
Place                                   Tradition  (belongs to Place)
  id                                      id
  name           (required)               placeId            (required, FK)
  region         (wider area)             name               (required)
  description                             category           festival | museum | church |
  latitude       (required, −90…90)                          music | dance | food | custom
  longitude      (required, −180…180)     description        (short)
  image                                   detailedDescription (HTML)
  createdAt, updatedAt                    image, images      (JSONB array)
                                          youtube, google, visitgreece (URLs)
                                          createdAt, updatedAt
```

Photos are stored as files and the database keeps only their paths, e.g. `/uploads/1729….webp`.

### REST API

| Method | Endpoint | Auth |
|---|---|---|
| GET | `/api/places` (with traditions) | public |
| GET | `/api/places/:id` | public |
| POST / PUT / DELETE | `/api/places`, `/api/places/:id` | JWT |
| POST / PUT / DELETE | `/api/places/:id/traditions`, `/api/places/:id/traditions/:tid` | JWT |
| POST | `/api/upload` (field `image`, max 10 MB) | JWT |
| POST | `/auth/login` → `{ token }` | — |

## 11. Project structure

```
tradition-maps/
├── backend/
│   ├── server.js            # entry point (Express, routes, autoseed, error pages)
│   ├── autoseed.js          # loads data-export into an empty database
│   ├── db.js                # Sequelize connection
│   ├── models/              # Place, Tradition
│   ├── routes/              # api, auth, upload, pages
│   ├── middleware/          # JWT check
│   ├── views/               # EJS pages and partials
│   ├── public/              # static assets (+ uploads at runtime)
│   └── seed.js              # demo data (wipes the database)
├── admin/                   # React + Vite admin SPA (served at /admin)
│   └── src/{pages,components}
├── data-export/             # bundled content: tradition_maps.sql + uploads/
├── Dockerfile               # multi-stage: build admin → server image
├── docker-compose.yml       # Option A (build from source)
├── docker-compose.hub.yml   # Option B (image from Docker Hub)
├── export-data.bat          # content export (Windows)
├── import-data.bat          # content import (Windows)
└── .env.example
```

## 12. Development without Docker

You need Node.js 20+ and a running PostgreSQL server.

```bash
# server
cd backend
npm install
# set DATABASE_URL, JWT_SECRET, ADMIN_USER, ADMIN_PASS (e.g. in backend/.env)
node server.js

# admin panel, in a second terminal (Vite dev server, proxies the API to :3000)
cd admin
npm install
npm run dev
```

## 13. Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| "Cannot connect to the Docker daemon" / pipe error | Docker Desktop is not running | Start it and retry |
| The browser cannot reach localhost:3000 | The app is not running | `docker compose up -d` in the project folder |
| Port 3000 already in use | Another program uses the port | Set `PORT=8080` in `.env` and open <http://localhost:8080> |
| The app starts with no content | The DB was not empty, or `data-export/` is missing | Check `docker compose logs app`; or import with `import-data.bat` |
| Photos are missing | The photos were not copied | Repeat the import (section 9) |
| The .bat files can't find the containers | The app was started from another folder | Always run the commands from the same project folder |

## 14. Known limitations

- There is a single admin account, defined in the configuration. Multiple users and roles stored in the database would be a natural extension.
- The admin token is kept in memory, so refreshing the admin page requires logging in again.
- The detailed description is stored and shown as HTML without server-side sanitisation. This is acceptable with a single trusted admin, but it would need to change for a multi-user setup.
- The default credentials are only meant for local testing. A public deployment should also use HTTPS.
- The interface is Greek only. Audio and video are linked externally rather than embedded.

## 15. Sources and licences of the content

The texts are based on official sources: the UNESCO Lists of Intangible Cultural Heritage, the Greek Ministry of Culture's National Inventory of Intangible Cultural Heritage, the Piraeus Bank Group Cultural Foundation (PIOP) and Visit Greece. The photos come from [Wikimedia Commons](https://commons.wikimedia.org/) under Creative Commons licences, and each photographer is credited in the tradition's detailed description. The map data is © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors (ODbL).

---

© 2026 Charalampos Pavlopoulos — MSc thesis, Department of Informatics, University of Piraeus.
