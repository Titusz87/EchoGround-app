# EchoGround


<!-- ABOUT THE PROJECT -->
### About The Project

An offline-first platform for community information sharing and emergency preparedness, designed to support remote and underserved communities in preparing for and responding to local emergencies. 

### Features
* Offline-first application architecture
* Household and Community Leader dashboards
* Community incident reporting and information sharing
* Community plans and emergency announcements
* Household emergency preparedness checklists
* Offline access to essential community information
* Low-data and power-saving functionality
* Interactive map displaying community information
* Household and community management

### Built With

Backend

* Python
* FastAPI
* postrgresql


Frontend

* Flutter
* Dart
* SQLite

<!-- GETTING STARTED -->
## Getting Started

deployed-application

### Prerequisites

* Flutter SDK
* Dart SDK
* Python
* pip

### Installation

Clone the repository:
   ```sh
git clone https://github.com/Titusz87/EchoGround-app.git
cd /EchoGround-app
   ```
Install the backend dependencies:
```sh
cd backend
pip install -r requirements.txt
```

Start the backend:
```sh
uvicorn app.main:app --reload
```
Start the frontend:
```sh
cd client
flutter pub get
flutter run
```
## Application Services

| Service | Port | Purpose |
|----------|----------|----------|
| Frontend (Flutter) | 58940 | Customer-facing web application |
| Backend  (FastApi) | 8000 | API endpoints and backend operations
| Database (SQLite)  Local | Local application data storage

### Usage

## Access the Application

Open the deployed application through the following link:

Launch EchoGround

## Application Workflow

1. Open the application and access the available user dashboard.
2. Select the Household or Community Leader dashboard.
3. Household users can view active incidents, community announcements and emergency preparedness checklists.
4. Submit local emergency reports to share relevant information with the community.
5. Community Leaders can review community information and publish announcements.
6. Access previously available information and supported application features when offline.

### Future improvements

## Tier 2 Features

* Retain pending reports locally while connectivity is unavailable.
* Synchronise pending reports with the backend once connectivity is restored.
* Transport assistance requests
* SMS-based fallback notifications

### Additional Improvements

* Expanded testing across older mobile devices
* Further accessibility and usability improvements

