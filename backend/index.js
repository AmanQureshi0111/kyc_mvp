// backend/index.js
const express = require('express');
const multer = require('multer');
const fs = require('fs');
const cors = require('cors');
const app = express();
app.use(cors());
app.use(express.json());

const uploadDir = './uploads';
if (!fs.existsSync(uploadDir)) fs.mkdirSync(uploadDir);

// multer storage
const storage = multer.diskStorage({
  destination: function (req, file, cb) {
    cb(null, uploadDir);
  },
  filename: function (req, file, cb) {
    // keep original filename
    cb(null, Date.now() + '-' + file.originalname);
  }
});
const upload = multer({ storage });

// Simple upload endpoint (document)
app.post('/upload', upload.single('doc'), (req, res) => {
  if (!req.file) return res.status(400).json({ error: 'No file' });
  console.log('Received file:', req.file.path);

  // Simulate OCR response
  const ocr = {
    name: 'RAM KUMAR',
    id: 'AAAPL1234C',
    extractedFrom: req.file.originalname
  };
  res.json({ success: true, ocr });
});

// Simple facematch endpoint
app.post('/facematch', upload.fields([{ name: 'selfie' }, { name: 'doc' }]), (req, res) => {
  console.log('Facematch request received. files:', req.files ? Object.keys(req.files) : 'none');

  // This is stub: we always respond positive
  const result = { match: true, confidence: 0.92, message: 'Demo match' };
  res.json({ success: true, result });
});

// Healthcheck
app.get('/health', (req, res) => res.json({ ok: true, ts: Date.now() }));

const PORT = process.env.PORT || 8080;
app.listen(PORT, () => console.log('Backend listening on', PORT));
