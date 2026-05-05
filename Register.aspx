<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="AttendanceSystem.Register" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Student Registration — Attendance System</title>
<link href="https://fonts.googleapis.com/css2?family=Space+Mono:wght@400;700&family=Sora:wght@300;400;600;700&display=swap" rel="stylesheet"/>
<style>
:root {
  --bg: #0a0e1a;
  --surface: #111827;
  --card: #1a2235;
  --border: #2a3a55;
  --accent: #00e5ff;
  --accent2: #7c3aed;
  --green: #10b981;
  --red: #ef4444;
  --yellow: #f59e0b;
  --text: #e2e8f0;
  --muted: #64748b;
  --mono: 'Space Mono', monospace;
  --sans: 'Sora', sans-serif;
}
*, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
body {
  background: var(--bg);
  color: var(--text);
  font-family: var(--sans);
  min-height: 100vh;
  display: flex;
  flex-direction: column;
  align-items: center;
  padding: 2rem 1rem;
  background-image:
    radial-gradient(ellipse at 10% 20%, rgba(0,229,255,0.06) 0%, transparent 50%),
    radial-gradient(ellipse at 90% 80%, rgba(124,58,237,0.06) 0%, transparent 50%);
}
header {
  width: 100%; max-width: 900px;
  display: flex; align-items: center; gap: 1rem;
  margin-bottom: 2.5rem;
  border-bottom: 1px solid var(--border);
  padding-bottom: 1.25rem;
}
header .logo {
  width: 44px; height: 44px;
  background: linear-gradient(135deg, var(--accent), var(--accent2));
  border-radius: 10px;
  display: flex; align-items: center; justify-content: center;
  font-size: 1.4rem;
}
header h1 { font-size: 1.3rem; font-weight: 700; letter-spacing: -0.02em; }
header span { font-size: 0.75rem; color: var(--muted); font-family: var(--mono); }
header a {
  margin-left: auto; text-decoration: none;
  background: var(--card); border: 1px solid var(--border);
  color: var(--text); padding: 0.5rem 1rem;
  border-radius: 8px; font-size: 0.85rem; transition: border-color 0.2s;
}
header a:hover { border-color: var(--accent); }

.container { width: 100%; max-width: 900px; }

/* Steps indicator */
.steps {
  display: flex; gap: 0; margin-bottom: 2rem;
  background: var(--card); border: 1px solid var(--border); border-radius: 12px;
  overflow: hidden;
}
.step {
  flex: 1; padding: 0.9rem 1rem; text-align: center;
  font-size: 0.8rem; font-weight: 600; letter-spacing: 0.04em;
  color: var(--muted); border-right: 1px solid var(--border);
  transition: all 0.3s; cursor: default; font-family: var(--mono);
}
.step:last-child { border-right: none; }
.step.active { color: var(--accent); background: rgba(0,229,255,0.06); }
.step.done { color: var(--green); background: rgba(16,185,129,0.05); }
.step span { display: block; font-size: 0.65rem; color: inherit; opacity: 0.7; margin-top: 2px; font-family: var(--sans); font-weight: 400; }

/* Panels */
.panel {
  display: none; background: var(--card);
  border: 1px solid var(--border); border-radius: 16px;
  padding: 2rem; animation: fadeIn 0.3s ease;
}
.panel.active { display: block; }
@keyframes fadeIn { from { opacity:0; transform:translateY(8px); } to { opacity:1; transform:none; } }

.panel h2 { font-size: 1.1rem; font-weight: 700; margin-bottom: 0.4rem; }
.panel p { font-size: 0.85rem; color: var(--muted); margin-bottom: 1.5rem; line-height: 1.6; }

/* Form */
.field { margin-bottom: 1.2rem; }
.field label { display: block; font-size: 0.75rem; font-weight: 600; letter-spacing: 0.06em; color: var(--muted); margin-bottom: 0.4rem; font-family: var(--mono); text-transform: uppercase; }
.field input {
  width: 100%; background: var(--surface);
  border: 1px solid var(--border); border-radius: 8px;
  color: var(--text); font-size: 0.95rem; padding: 0.75rem 1rem;
  font-family: var(--sans); outline: none; transition: border-color 0.2s;
}
.field input:focus { border-color: var(--accent); }

.btn {
  display: inline-flex; align-items: center; gap: 0.5rem;
  padding: 0.75rem 1.5rem; border-radius: 10px; border: none;
  font-size: 0.9rem; font-weight: 600; cursor: pointer;
  transition: all 0.2s; font-family: var(--sans);
}
.btn-primary { background: var(--accent); color: #000; }
.btn-primary:hover { filter: brightness(1.1); transform: translateY(-1px); }
.btn-primary:disabled { opacity: 0.5; cursor: not-allowed; transform: none; }
.btn-outline { background: transparent; color: var(--text); border: 1px solid var(--border); }
.btn-outline:hover { border-color: var(--accent); color: var(--accent); }
.btn-purple { background: var(--accent2); color: #fff; }
.btn-green { background: var(--green); color: #fff; }

/* QR Panel */
.qr-area {
  display: flex; flex-direction: column; align-items: center; gap: 1.5rem;
}
#qrImage {
  width: 200px; height: 200px;
  border: 2px solid var(--border); border-radius: 12px;
  background: #fff; padding: 8px;
  box-shadow: 0 0 30px rgba(0,229,255,0.15);
}
.qr-info {
  background: var(--surface); border: 1px solid var(--border);
  border-radius: 10px; padding: 1rem 1.5rem;
  text-align: center; min-width: 200px;
}
.qr-info .sid { font-family: var(--mono); font-size: 1rem; color: var(--accent); }
.qr-info .sname { font-size: 0.9rem; color: var(--muted); margin-top: 4px; }
.qr-actions { display: flex; gap: 0.75rem; flex-wrap: wrap; justify-content: center; }

/* Camera */
.cam-wrap {
  position: relative; border-radius: 12px; overflow: hidden;
  background: #000; border: 2px solid var(--border);
  width: 100%; max-width: 480px; margin: 0 auto;
  aspect-ratio: 4/3;
}
#faceVideo { width: 100%; height: 100%; object-fit: cover; display: block; }
.cam-overlay {
  position: absolute; inset: 0;
  display: flex; align-items: center; justify-content: center;
}
.face-guide {
  width: 180px; height: 220px;
  border: 3px solid rgba(0,229,255,0.6);
  border-radius: 50%;
  box-shadow: 0 0 0 2000px rgba(0,0,0,0.45);
  animation: pulse-guide 2s ease-in-out infinite;
}
@keyframes pulse-guide {
  0%,100% { border-color: rgba(0,229,255,0.6); }
  50% { border-color: rgba(0,229,255,1); box-shadow: 0 0 20px rgba(0,229,255,0.4), 0 0 0 2000px rgba(0,0,0,0.45); }
}
.cam-status {
  position: absolute; bottom: 0; left: 0; right: 0;
  background: linear-gradient(transparent, rgba(0,0,0,0.8));
  padding: 1.5rem 1rem 0.75rem;
  text-align: center; font-size: 0.8rem; color: var(--text);
  font-family: var(--mono);
}

/* Alert */
.alert {
  padding: 0.75rem 1rem; border-radius: 8px; font-size: 0.85rem;
  margin-top: 1rem; display: none;
}
.alert-error { background: rgba(239,68,68,0.12); border: 1px solid rgba(239,68,68,0.3); color: #fca5a5; }
.alert-success { background: rgba(16,185,129,0.12); border: 1px solid rgba(16,185,129,0.3); color: #6ee7b7; }
.alert.show { display: block; }

/* Loading */
.spinner {
  width: 18px; height: 18px;
  border: 2px solid rgba(0,0,0,0.3); border-top-color: #000;
  border-radius: 50%; animation: spin 0.6s linear infinite; display: none;
}
@keyframes spin { to { transform: rotate(360deg); } }

canvas#faceCanvas { display: none; }
</style>
</head>
<body>
<header>
  <div class="logo">🎓</div>
  <div>
    <h1>Attendance System</h1>
    <span>Student Registration</span>
  </div>
  <a href="Attendance.aspx">← Back to Attendance</a>
</header>

<div class="container">
  <!-- Step Indicators -->
  <div class="steps">
    <div class="step active" id="step1tab">01 <span>Info</span></div>
    <div class="step" id="step2tab">02 <span>QR Code</span></div>
    <div class="step" id="step3tab">03 <span>Face Scan</span></div>
    <div class="step" id="step4tab">04 <span>Done</span></div>
  </div>

  <!-- STEP 1: Basic Info -->
  <div class="panel active" id="panel1">
    <h2>Student Information</h2>
    <p>Enter your Student ID and full name. A unique QR code will be generated for you.</p>
    <div class="field">
      <label>Student ID</label>
      <input type="text" id="inputStudentId" placeholder="e.g. 2024-00001" autocomplete="off"/>
    </div>
    <div class="field">
      <label>Full Name</label>
      <input type="text" id="inputFullName" placeholder="e.g. Juan Dela Cruz"/>
    </div>
    <div class="alert alert-error" id="infoAlert"></div>
    <button class="btn btn-primary" id="btnNext1" onclick="goStep2()">
      <span class="spinner" id="spin1"></span>
      Generate QR Code →
    </button>
  </div>

  <!-- STEP 2: QR Code -->
  <div class="panel" id="panel2">
    <h2>Your QR Code</h2>
    <p>This QR code is uniquely tied to your student account. You can print it or save a photo.</p>
    <div class="qr-area">
      <img id="qrImage" src="" alt="QR Code"/>
      <div class="qr-info">
        <div class="sid" id="qrStudentId"></div>
        <div class="sname" id="qrStudentName"></div>
      </div>
      <div class="qr-actions">
        <button class="btn btn-outline" onclick="printQR()">🖨️ Print QR</button>
        <button class="btn btn-outline" onclick="downloadQR()">💾 Save Image</button>
        <button class="btn btn-primary" onclick="goStep3()">Scan Face →</button>
      </div>
    </div>
  </div>

  <!-- STEP 3: Face Registration -->
  <div class="panel" id="panel3">
    <h2>Face Registration</h2>
    <p>Position your face inside the oval guide. Stay still while scanning. Good lighting helps!</p>
    <div class="cam-wrap">
      <video id="faceVideo" autoplay playsinline muted></video>
      <div class="cam-overlay"><div class="face-guide"></div></div>
      <div class="cam-status" id="camStatus">⏳ Loading face detection models...</div>
    </div>
    <canvas id="faceCanvas"></canvas>
    <div class="alert alert-error" id="faceAlert"></div>
    <div style="display:flex;gap:0.75rem;margin-top:1.25rem;flex-wrap:wrap;">
      <button class="btn btn-outline" onclick="goBack2()">← Back</button>
      <button class="btn btn-purple" id="btnCaptureFace" onclick="captureFace()" disabled>
        <span class="spinner" id="spinFace"></span>
        📷 Capture Face
      </button>
      <button class="btn btn-green" id="btnFinish" onclick="finishRegistration()" style="display:none;">
        <span class="spinner" id="spinFinish"></span>
        ✅ Complete Registration
      </button>
    </div>
  </div>

  <!-- STEP 4: Done -->
  <div class="panel" id="panel4">
    <h2 style="color:var(--green);">✅ Registration Complete!</h2>
    <p>Your student account, QR code, and face data have been saved successfully.</p>
    <div style="background:var(--surface);border:1px solid var(--border);border-radius:10px;padding:1.25rem;margin:1rem 0;">
      <div style="font-size:0.75rem;color:var(--muted);font-family:var(--mono);text-transform:uppercase;margin-bottom:0.5rem;">Registered Student</div>
      <div id="doneId" style="font-family:var(--mono);color:var(--accent);font-size:1.1rem;"></div>
      <div id="doneName" style="color:var(--text);margin-top:4px;"></div>
    </div>
    <div style="display:flex;gap:0.75rem;flex-wrap:wrap;margin-top:1.5rem;">
      <a href="Attendance.aspx" class="btn btn-primary">Go to Attendance →</a>
      <button class="btn btn-outline" onclick="registerAnother()">Register Another</button>
    </div>
  </div>
</div>

<!-- face-api.js CDN -->
<script src="https://cdn.jsdelivr.net/npm/face-api.js@0.22.2/dist/face-api.min.js"></script>
<!-- qrcode.js for client-side QR generation -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>

<script>
// ── State ─────────────────────────────────────────────────────────
let currentStudentId   = '';
let currentFullName    = '';
let currentQrBase64    = '';
let capturedFaceDesc   = null;
let videoStream        = null;
let faceModelsLoaded   = false;

// ── Step Navigation ───────────────────────────────────────────────
function setStep(n) {
  [1,2,3,4].forEach(i => {
    document.getElementById('panel'+i).classList.toggle('active', i===n);
    const tab = document.getElementById('step'+i+'tab');
    tab.classList.remove('active','done');
    if (i < n) tab.classList.add('done');
    if (i === n) tab.classList.add('active');
  });
}

// ── Step 1 → Step 2 (Generate QR) ─────────────────────────────────
async function goStep2() {
  const sid  = document.getElementById('inputStudentId').value.trim();
  const name = document.getElementById('inputFullName').value.trim();
  const alert1 = document.getElementById('infoAlert');
  alert1.className = 'alert alert-error';
  alert1.classList.remove('show');

  if (!sid || !name) { showAlert(alert1, 'Please fill in all fields.'); return; }

  currentStudentId = sid;
  currentFullName  = name;

  // Generate QR as data URL using qrcodejs
  const tempDiv = document.createElement('div');
  tempDiv.style.display = 'none';
  document.body.appendChild(tempDiv);

  try {
    const qrPayload = JSON.stringify({ student_id: sid, name: name, ts: Date.now() });
    const qr = new QRCode(tempDiv, {
      text: qrPayload, width: 300, height: 300,
      colorDark: '#000000', colorLight: '#ffffff',
      correctLevel: QRCode.CorrectLevel.H
    });

    await new Promise(r => setTimeout(r, 200)); // let QR render

    const canvas = tempDiv.querySelector('canvas');
    if (!canvas) throw new Error('QR generation failed.');
    currentQrBase64 = canvas.toDataURL('image/png');
    document.body.removeChild(tempDiv);
  } catch(e) {
    document.body.removeChild(tempDiv);
    showAlert(alert1, 'QR generation error: ' + e.message);
    return;
  }

  document.getElementById('qrImage').src = currentQrBase64;
  document.getElementById('qrStudentId').textContent = sid;
  document.getElementById('qrStudentName').textContent = name;
  setStep(2);
}

function printQR() {
  const win = window.open('', '_blank');
  win.document.write(`<html><body style="display:flex;flex-direction:column;align-items:center;padding:40px;font-family:monospace;">
    <h2 style="margin-bottom:8px;">Student QR Code</h2>
    <p style="color:#666;margin-bottom:16px;">${currentStudentId} — ${currentFullName}</p>
    <img src="${currentQrBase64}" style="width:280px;height:280px;"/>
    <p style="margin-top:12px;color:#999;font-size:12px;">Attendance System</p>
  </body></html>`);
  win.document.close();
  win.print();
}

function downloadQR() {
  const a = document.createElement('a');
  a.href = currentQrBase64;
  a.download = `QR_${currentStudentId}.png`;
  a.click();
}

// ── Step 2 → Step 3 (Face Scan) ──────────────────────────────────
async function goStep3() {
  setStep(3);
  await startCamera();
  if (!faceModelsLoaded) await loadFaceModels();
}

function goBack2() {
  stopCamera();
  setStep(2);
}

async function loadFaceModels() {
  const status = document.getElementById('camStatus');
  const MODEL_URL = 'https://cdn.jsdelivr.net/npm/face-api.js@0.22.2/weights';
  try {
    status.textContent = '⏳ Loading face detection models...';
    await faceapi.nets.tinyFaceDetector.loadFromUri(MODEL_URL);
    await faceapi.nets.faceLandmark68Net.loadFromUri(MODEL_URL);
    await faceapi.nets.faceRecognitionNet.loadFromUri(MODEL_URL);
    faceModelsLoaded = true;
    status.textContent = '✅ Ready — position your face in the oval';
    document.getElementById('btnCaptureFace').disabled = false;
  } catch(e) {
    status.textContent = '❌ Error loading models: ' + e.message;
  }
}

async function startCamera() {
  try {
    videoStream = await navigator.mediaDevices.getUserMedia({ video: { width: 640, height: 480 } });
    document.getElementById('faceVideo').srcObject = videoStream;
  } catch(e) {
    showAlert(document.getElementById('faceAlert'), 'Camera error: ' + e.message);
  }
}

function stopCamera() {
  if (videoStream) { videoStream.getTracks().forEach(t => t.stop()); videoStream = null; }
}

async function captureFace() {
  const video  = document.getElementById('faceVideo');
  const canvas = document.getElementById('faceCanvas');
  const status = document.getElementById('camStatus');
  const fAlert = document.getElementById('faceAlert');
  const btn    = document.getElementById('btnCaptureFace');
  fAlert.classList.remove('show');

  status.textContent = '🔍 Detecting face...';
  btn.disabled = true;
  document.getElementById('spinFace').style.display = 'inline-block';

  try {
    canvas.width  = video.videoWidth;
    canvas.height = video.videoHeight;
    const ctx = canvas.getContext('2d');
    ctx.drawImage(video, 0, 0);

    const detection = await faceapi
      .detectSingleFace(canvas, new faceapi.TinyFaceDetectorOptions())
      .withFaceLandmarks()
      .withFaceDescriptor();

    document.getElementById('spinFace').style.display = 'none';

    if (!detection) {
      status.textContent = '⚠️ No face detected — try again';
      showAlert(fAlert, 'No face was detected. Make sure your face is clearly visible and well-lit.');
      btn.disabled = false;
      return;
    }

    capturedFaceDesc = Array.from(detection.descriptor);
    status.textContent = '✅ Face captured successfully!';
    btn.style.display = 'none';
    document.getElementById('btnFinish').style.display = 'inline-flex';

  } catch(e) {
    document.getElementById('spinFace').style.display = 'none';
    showAlert(fAlert, 'Face detection error: ' + e.message);
    btn.disabled = false;
  }
}

// ── Step 3 → Save & Step 4 ───────────────────────────────────────
async function finishRegistration() {
  const btn    = document.getElementById('btnFinish');
  const fAlert = document.getElementById('faceAlert');
  btn.disabled = true;
  document.getElementById('spinFinish').style.display = 'inline-block';
  fAlert.classList.remove('show');

  try {
    const fd = new FormData();
    fd.append('action',          'register');
    fd.append('student_id',      currentStudentId);
    fd.append('full_name',       currentFullName);
    fd.append('qr_code',         currentQrBase64);
    fd.append('face_descriptor', JSON.stringify(capturedFaceDesc));

    const res  = await fetch('Handlers/RegisterHandler.ashx', { method:'POST', body: fd });
    const data = await res.json();

    document.getElementById('spinFinish').style.display = 'none';

    if (!data.success) throw new Error(data.error || 'Registration failed.');

    stopCamera();
    document.getElementById('doneId').textContent   = currentStudentId;
    document.getElementById('doneName').textContent  = currentFullName;
    setStep(4);

  } catch(e) {
    document.getElementById('spinFinish').style.display = 'none';
    showAlert(fAlert, 'Error: ' + e.message);
    btn.disabled = false;
  }
}

function registerAnother() {
  currentStudentId = ''; currentFullName = ''; currentQrBase64 = ''; capturedFaceDesc = null;
  document.getElementById('inputStudentId').value = '';
  document.getElementById('inputFullName').value  = '';
  document.getElementById('btnCaptureFace').disabled = false;
  document.getElementById('btnCaptureFace').style.display = 'inline-flex';
  document.getElementById('btnFinish').style.display = 'none';
  setStep(1);
}

function showAlert(el, msg) { el.textContent = msg; el.classList.add('show'); }
</script>
</body>
</html>
