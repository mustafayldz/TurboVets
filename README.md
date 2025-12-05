# Messaging App & Internal Tools Dashboard

This repository contains two applications that work together:

- **flutter_app/** – Native Flutter messaging interface + WebView  
- **webpage/** – Angular + Tailwind Internal Tools Dashboard  

---

## 📱 Flutter App (Messaging Interface)

### Features
- Native chat UI (bubbles, timestamps, auto-scroll)
- Text input with simulated agent replies
- WebView loading the Angular dashboard

### Setup

```bash
cd flutter_app
flutter pub get
flutter run
```

**Notes**
- Android emulator must use: `http://10.0.2.2:4200`
- iOS simulator can use: `http://localhost:4200`

---

## 🌐 Angular Web Dashboard

### Includes
- Ticket Viewer with status filters  
- Knowledgebase Editor (markdown + preview)  
- Live Logs Panel with auto-updates  
- Simple navigation via Angular routing  

### Setup

```bash
cd webpage
npm install
ng serve --port 4200
```

Open in browser: **http://localhost:4200**

---

## 🔗 Integration Notes

- Flutter WebView loads the Angular dashboard over local HTTP  
- Angular server must be running before opening the Dashboard screen  
- Tailwind is used for styling and mobile responsiveness  

---
