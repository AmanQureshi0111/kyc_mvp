🛡️ KYC MVP – Flutter + Backend

This project is a KYC (Know Your Customer) MVP consisting of a Flutter mobile app and a Node.js/Express backend.

It supports:

📱 Document Upload

🤳 Face Authentication

📂 DigiLocker Integration

💾 Local Storage using Sqflite

📂 Project Structure

kyc_mvp/

├── backend/ # Node.js backend server

│ ├── index.js

│ ├── package.json

│ └── ...

│

├── mobile_app/ # Flutter app

│ ├── lib/

│ ├── pubspec.yaml

│ └── ...

│

└── README.md

🚀 Getting Started

1️⃣ Clone the Repository
git clone https://github.com/AmanQureshi0111/kyc_mvp.git
cd kyc_mvp

2️⃣ Backend Setup (Node.js)
Install dependencies:
cd backend
npm install
Start the server:
node index.js
👉 Server will run on http://localhost:8000

3️⃣ Mobile App Setup (Flutter)
Navigate to the Flutter app:
cd ../mobile_app
Install dependencies:
flutter pub get
Run on emulator/device:
flutter run

🔧 Tech Stack
Frontend: Flutter (Dart)
Backend: Node.js + Express
Database (Local): Sqflite
Plugins Used:
- image_picker
- sqflite
- http
- webview_flutter
  
🧪 Features
Upload and store user KYC documents.
Capture live selfies for face authentication.
DigiLocker integration via WebView.
API communication with backend.

🤝 Contributing
Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.
