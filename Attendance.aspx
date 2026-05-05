<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Attendance.aspx.cs" Inherits="AttendanceSystem.Attendance" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"/>
<meta name="viewport" content="width=device-width, initial-scale=1.0"/>
<title>Attendance — QR & Face Login</title>
<link href="https://fonts.googleapis.com/css2?family=Space+Mono:wght@400;700&family=Sora:wght@300;400;600;700&display=swap" rel="stylesheet"/>
<style>
:root {
  --bg:#0a0e1a; --surface:#111827; --card:#1a2235; --border:#2a3a55;
  --accent:#00e5ff; --accent2:#7c3aed; --green:#10b981; --red:#ef4444;
  --yellow:#f59e0b; --text:#e2e8f0; --muted:#64748b;
  --mono:'Space Mono',monospace; --sans:'Sora',sans-serif;
}
*,*::before,*::after{box-sizing:border-box;margin:0;padding:0;}
body{
  background:var(--bg); color:var(--text); font-family:var(--sans);
  min-height:100vh; overflow-x:hidden;
  background-image:
    radial-gradient(ellipse at 15% 10%,rgba(0,229,255,.07) 0%,transparent 45%),
    radial-gradient(ellipse at 85% 90%,rgba(124,58,237,.07) 0%,transparent 45%);
}

/* ── HEADER ── */
header{
  display:flex; align-items:center; gap:1rem;
  padding:1rem 2rem; border-bottom:1px solid var(--border);
  background:rgba(17,24,39,.8); backdrop-filter:blur(8px);
  position:sticky; top:0; z-index:100;
}
.logo{width:38px;height:38px;background:linear-gradient(135deg,var(--accent),var(--accent2));border-radius:8px;display:flex;align-items:center;justify-content:center;font-size:1.1rem;flex-shrink:0;}
header h1{font-size:1.1rem;font-weight:700;letter-spacing:-.02em;}
.hdate{font-size:.75rem;color:var(--muted);font-family:var(--mono);}
header a{margin-left:auto;text-decoration:none;background:var(--card);border:1px solid var(--border);color:var(--text);padding:.45rem .9rem;border-radius:8px;font-size:.8rem;transition:border-color .2s;}
header a:hover{border-color:var(--accent);}
#hclock{font-family:var(--mono);font-size:.85rem;color:var(--accent);background:rgba(0,229,255,.08);padding:.3rem .7rem;border-radius:6px;}

/* ── MAIN LAYOUT ── */
.main{display:grid;grid-template-columns:1fr 420px;min-height:calc(100vh - 61px);}

/* ── LEFT PANEL (Login) ── */
.login-panel{padding:2rem;border-right:1px solid var(--border);display:flex;flex-direction:column;gap:1.5rem;}

.id-section{background:var(--card);border:1px solid var(--border);border-radius:14px;padding:1.5rem;}
.id-section h2{font-size:.95rem;font-weight:700;margin-bottom:.25rem;}
.id-section p{font-size:.8rem;color:var(--muted);margin-bottom:1rem;line-height:1.5;}
.id-input-wrap{display:flex;gap:.5rem;}
.id-input-wrap input{
  flex:1;background:var(--surface);border:1px solid var(--border);border-radius:8px;
  color:var(--text);font-size:1rem;padding:.7rem 1rem;font-family:var(--mono);
  outline:none;transition:border-color .2s;
}
.id-input-wrap input:focus{border-color:var(--accent);}
.id-input-wrap button{
  background:var(--accent);color:#000;border:none;border-radius:8px;
  padding:.7rem 1.2rem;font-size:.85rem;font-weight:700;cursor:pointer;transition:filter .2s;white-space:nowrap;
}
.id-input-wrap button:hover{filter:brightness(1.1);}

/* Student Card (shown after ID recognized) */
.student-card{
  background:var(--surface);border:1px solid var(--border);border-radius:12px;
  padding:1.25rem 1.5rem;display:flex;align-items:center;gap:1rem;
  animation:slideIn .3s ease; display:none;
}
@keyframes slideIn{from{opacity:0;transform:translateX(-10px)}to{opacity:1;transform:none}}
.student-avatar{
  width:50px;height:50px;border-radius:50%;flex-shrink:0;
  background:linear-gradient(135deg,var(--accent),var(--accent2));
  display:flex;align-items:center;justify-content:center;font-size:1.4rem;
}
.student-info .sname{font-weight:700;font-size:1rem;}
.student-info .sid{font-family:var(--mono);font-size:.8rem;color:var(--accent);margin-top:2px;}
.student-info .sbadge{
  display:inline-block;margin-top:.3rem;font-size:.7rem;
  padding:.15rem .5rem;border-radius:99px;font-weight:600;
}
.sbadge.absent{background:rgba(239,68,68,.15);color:#fca5a5;border:1px solid rgba(239,68,68,.3);}
.sbadge.present{background:rgba(16,185,129,.15);color:#6ee7b7;border:1px solid rgba(16,185,129,.3);}

/* ── SCANNER ── */
.scanner-section{background:var(--card);border:1px solid var(--border);border-radius:14px;padding:1.5rem;display:none;}
.scanner-section h2{font-size:.95rem;font-weight:700;margin-bottom:.25rem;}
.scanner-section p{font-size:.8rem;color:var(--muted);margin-bottom:1rem;line-height:1.5;}

/* Phase tabs */
.phase-tabs{display:flex;gap:.5rem;margin-bottom:1rem;}
.ptab{
  flex:1;text-align:center;padding:.5rem;border-radius:8px;font-size:.75rem;font-weight:600;
  border:1px solid var(--border);color:var(--muted);font-family:var(--mono);
  letter-spacing:.04em;transition:all .2s;
}
.ptab.active{color:var(--accent);border-color:var(--accent);background:rgba(0,229,255,.07);}
.ptab.done{color:var(--green);border-color:rgba(16,185,129,.4);background:rgba(16,185,129,.05);}

/* Camera */
.cam-wrap{
  position:relative;border-radius:12px;overflow:hidden;
  background:#000;border:2px solid var(--border);width:100%;aspect-ratio:4/3;
}
#scanVideo{width:100%;height:100%;object-fit:cover;display:block;}
.scan-overlay{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;pointer-events:none;}
.scan-box{
  width:200px;height:200px;border:3px solid var(--accent);border-radius:12px;
  box-shadow:0 0 0 2000px rgba(0,0,0,.4);
  animation:scanpulse 1.5s ease-in-out infinite;
}
@keyframes scanpulse{0%,100%{border-color:var(--accent);}50%{border-color:#fff;box-shadow:0 0 12px rgba(0,229,255,.6),0 0 0 2000px rgba(0,0,0,.4);}}
.scan-line{
  position:absolute;width:100%;height:2px;
  background:linear-gradient(90deg,transparent,var(--accent),transparent);
  animation:scanmove 1.5s ease-in-out infinite;
}
@keyframes scanmove{0%{top:15%}100%{top:85%}}

.face-guide-wrap{width:150px;height:180px;border:3px solid rgba(0,229,255,.6);border-radius:50%;box-shadow:0 0 0 2000px rgba(0,0,0,.45);animation:fpulse 2s ease-in-out infinite;}
@keyframes fpulse{0%,100%{border-color:rgba(0,229,255,.6);}50%{border-color:rgba(0,229,255,1);box-shadow:0 0 15px rgba(0,229,255,.5),0 0 0 2000px rgba(0,0,0,.45);}}

.cam-status{
  position:absolute;bottom:0;left:0;right:0;
  background:linear-gradient(transparent,rgba(0,0,0,.85));
  padding:1.25rem 1rem .65rem;
  text-align:center;font-size:.75rem;color:var(--text);font-family:var(--mono);
}

/* Alerts */
.alert{padding:.7rem 1rem;border-radius:8px;font-size:.82rem;margin-top:.75rem;display:none;}
.alert-error{background:rgba(239,68,68,.1);border:1px solid rgba(239,68,68,.3);color:#fca5a5;}
.alert-success{background:rgba(16,185,129,.1);border:1px solid rgba(16,185,129,.3);color:#6ee7b7;}
.alert-warn{background:rgba(245,158,11,.1);border:1px solid rgba(245,158,11,.3);color:#fcd34d;}
.alert.show{display:block;}

/* Success overlay */
.success-banner{
  background:rgba(16,185,129,.1);border:2px solid var(--green);border-radius:12px;
  padding:1.5rem;text-align:center;display:none;animation:fadeIn .4s ease;
}
.success-banner h3{color:var(--green);font-size:1.1rem;margin-bottom:.5rem;}
.success-banner p{font-size:.85rem;color:var(--muted);}
@keyframes fadeIn{from{opacity:0}to{opacity:1}}

canvas#procCanvas{display:none;}

/* ── RIGHT PANEL (Attendance List) ── */
.list-panel{padding:1.5rem;overflow-y:auto;max-height:calc(100vh - 61px);}
.list-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:1rem;}
.list-header h2{font-size:.95rem;font-weight:700;}
.list-meta{font-size:.75rem;color:var(--muted);font-family:var(--mono);}
.filter-row{display:flex;gap:.5rem;margin-bottom:1rem;}
.fbtn{
  padding:.35rem .75rem;border-radius:6px;border:1px solid var(--border);
  background:var(--card);color:var(--muted);font-size:.75rem;cursor:pointer;
  font-family:var(--mono);transition:all .2s;
}
.fbtn.active{border-color:var(--accent);color:var(--accent);background:rgba(0,229,255,.07);}

.att-table{width:100%;border-collapse:collapse;}
.att-table th{
  font-size:.7rem;font-family:var(--mono);text-transform:uppercase;letter-spacing:.06em;
  color:var(--muted);padding:.6rem .75rem;text-align:left;
  border-bottom:1px solid var(--border);
}
.att-table td{
  padding:.65rem .75rem;font-size:.85rem;
  border-bottom:1px solid rgba(42,58,85,.6);
  transition:background .15s;
}
.att-table tr:hover td{background:rgba(255,255,255,.02);}
.att-table tr.just-marked td{animation:highlight .8s ease;}
@keyframes highlight{0%{background:rgba(16,185,129,.2);}100%{background:transparent;}}
.status-badge{
  display:inline-block;padding:.2rem .6rem;border-radius:99px;
  font-size:.7rem;font-weight:700;font-family:var(--mono);letter-spacing:.04em;
}
.status-badge.Present{background:rgba(16,185,129,.15);color:#6ee7b7;border:1px solid rgba(16,185,129,.3);}
.status-badge.Absent{background:rgba(239,68,68,.1);color:#fca5a5;border:1px solid rgba(239,68,68,.2);}
.timein{font-family:var(--mono);font-size:.75rem;color:var(--muted);}
.no-data{text-align:center;padding:3rem;color:var(--muted);font-size:.85rem;}

/* Summary bar */
.summary-bar{
  display:flex;gap:.75rem;margin-bottom:1.25rem;
}
.scard{
  flex:1;background:var(--card);border:1px solid var(--border);border-radius:10px;
  padding:.75rem 1rem;
}
.scard .label{font-size:.65rem;color:var(--muted);font-family:var(--mono);text-transform:uppercase;letter-spacing:.05em;}
.scard .val{font-size:1.4rem;font-weight:700;font-family:var(--mono);margin-top:.2rem;}
.scard.present .val{color:var(--green);}
.scard.absent .val{color:var(--red);}
.scard.total .val{color:var(--accent);}

/* Spinner */
.spinner{width:14px;height:14px;border:2px solid rgba(0,0,0,.25);border-top-color:#000;border-radius:50%;animation:spin .6s linear infinite;display:none;}
@keyframes spin{to{transform:rotate(360deg)}}

@media(max-width:768px){.main{grid-template-columns:1fr;}.list-panel{max-height:none;}}
</style>
</head>
<body>
<header>
  <div class="logo">🎓</div>
  <div>
    <h1>Attendance System</h1>
    <span class="hdate" id="hdate"></span>
  </div>
  <span id="hclock">00:00:00</span>
  <a href="Register.aspx">+ Register Student</a>
</header>

<div class="main">
  <!-- ══ LEFT: LOGIN PANEL ══════════════════════════════════════════ -->
  <div class="login-panel">

    <!-- 1. ID Input -->
    <div class="id-section">
      <h2>🪪 Student Time-In</h2>
      <p>Enter your Student ID to begin the check-in process.</p>
      <div class="id-input-wrap">
        <input type="text" id="inputId" placeholder="Student ID..." autocomplete="off"
               onkeydown="if(event.key==='Enter')lookupStudent()"/>
        <button onclick="lookupStudent()">Lookup →</button>
      </div>
      <div class="alert alert-error" id="idAlert"></div>
    </div>

    <!-- 2. Student Card (side info) -->
    <div class="student-card" id="studentCard">
      <div class="student-avatar" id="stuAvatar">👤</div>
      <div class="student-info">
        <div class="sname" id="stuName"></div>
        <div class="sid"   id="stuId"></div>
        <span class="sbadge absent" id="stuBadge">Absent</span>
      </div>
    </div>

    <!-- 3. Scanner Section -->
    <div class="scanner-section" id="scannerSection">
      <h2>📷 Verification</h2>
      <p>Complete both steps to mark your attendance.</p>

      <div class="phase-tabs">
        <div class="ptab active" id="tab1">① QR Scan</div>
        <div class="ptab"       id="tab2">② Face Verify</div>
      </div>

      <div class="cam-wrap">
        <video id="scanVideo" autoplay playsinline muted></video>
        <div class="scan-overlay" id="scanOverlay">
          <div class="scan-box"><div class="scan-line"></div></div>
        </div>
        <div class="cam-status" id="scanStatus">📷 Point QR code at camera...</div>
      </div>
      <canvas id="procCanvas"></canvas>

      <div class="alert alert-error"   id="scanAlert"></div>
      <div class="alert alert-warn"    id="scanWarn"></div>
      <div class="alert alert-success" id="scanOk"></div>

      <div class="success-banner" id="successBanner">
        <h3>✅ Attendance Marked!</h3>
        <p id="successMsg"></p>
      </div>
    </div>
  </div>

  <!-- ══ RIGHT: ATTENDANCE LIST ════════════════════════════════════ -->
  <div class="list-panel">
    <div class="list-header">
      <h2>📋 Today's Attendance</h2>
      <span class="list-meta" id="listDate"></span>
    </div>

    <div class="summary-bar">
      <div class="scard total"><div class="label">Total</div><div class="val" id="cntTotal">0</div></div>
      <div class="scard present"><div class="label">Present</div><div class="val" id="cntPresent">0</div></div>
      <div class="scard absent"><div class="label">Absent</div><div class="val" id="cntAbsent">0</div></div>
    </div>

    <div class="filter-row">
      <button class="fbtn active" onclick="filterList('all',this)">All</button>
      <button class="fbtn" onclick="filterList('Present',this)">Present</button>
      <button class="fbtn" onclick="filterList('Absent',this)">Absent</button>
    </div>

    <table class="att-table">
      <thead>
        <tr>
          <th>#</th>
          <th>Student ID</th>
          <th>Name</th>
          <th>Status</th>
          <th>Time In</th>
        </tr>
      </thead>
      <tbody id="attBody">
        <tr><td colspan="5" class="no-data">Loading attendance...</td></tr>
      </tbody>
    </table>
  </div>
</div>

<!-- face-api.js -->
<script src="https://cdn.jsdelivr.net/npm/face-api.js@0.22.2/dist/face-api.min.js"></script>
<!-- jsQR for QR scanning -->
<script src="https://cdn.jsdelivr.net/npm/jsqr@1.4.0/dist/jsQR.js"></script>

<script>
// ── Global State ──────────────────────────────────────────────────
let currentStudent  = null;   // { student_id, full_name, qr_code, face_descriptor }
let videoStream     = null;
let scanLoop        = null;
let phase           = 'qr';   // 'qr' | 'face'
let faceModels      = false;
let attendanceData  = [];
let currentFilter   = 'all';
let lastResetCheck  = -1;

const MODEL_URL = 'https://cdn.jsdelivr.net/npm/face-api.js@0.22.2/weights';

// ── Clock & Date ─────────────────────────────────────────────────
function tick() {
  const now  = new Date();
  const hh   = String(now.getHours()).padStart(2,'0');
  const mm   = String(now.getMinutes()).padStart(2,'0');
  const ss   = String(now.getSeconds()).padStart(2,'0');
  document.getElementById('hclock').textContent = `${hh}:${mm}:${ss}`;

  const dateStr = now.toLocaleDateString('en-PH',{weekday:'long',year:'numeric',month:'long',day:'numeric'});
  document.getElementById('hdate').textContent    = dateStr;
  document.getElementById('listDate').textContent = now.toLocaleDateString('en-PH');

  // 10PM reset check
  if (now.getHours() === 22 && now.getMinutes() === 0 && now.getSeconds() < 5) {
    if (lastResetCheck !== now.getDate()) {
      lastResetCheck = now.getDate();
      triggerReset();
    }
  }
}
setInterval(tick, 1000); tick();

async function triggerReset() {
  try {
    await fetch('Handlers/ResetHandler.ashx', {method:'POST'});
    loadAttendance();
  } catch(e) { console.warn('Reset failed:', e); }
}

// ── Attendance List ───────────────────────────────────────────────
async function loadAttendance() {
  try {
    const res  = await fetch('Handlers/AttendanceHandler.ashx?action=get_attendance');
    const data = await res.json();
    if (!data.success) return;
    attendanceData = data.data;
    renderList();
  } catch(e) { console.warn('Load attendance error:', e); }
}

function renderList(filter) {
  if (filter !== undefined) currentFilter = filter;
  const body = document.getElementById('attBody');
  let rows = attendanceData;
  if (currentFilter !== 'all') rows = rows.filter(r => r.status === currentFilter);

  const total   = attendanceData.length;
  const present = attendanceData.filter(r => r.status === 'Present').length;
  document.getElementById('cntTotal').textContent   = total;
  document.getElementById('cntPresent').textContent = present;
  document.getElementById('cntAbsent').textContent  = total - present;

  if (!rows.length) {
    body.innerHTML = `<tr><td colspan="5" class="no-data">No students found.</td></tr>`;
    return;
  }

  body.innerHTML = rows.map((r, i) => `
    <tr id="row_${r.student_id}">
      <td style="color:var(--muted);font-family:var(--mono);font-size:.75rem;">${i+1}</td>
      <td style="font-family:var(--mono);font-size:.8rem;color:var(--accent);">${esc(r.student_id)}</td>
      <td style="font-weight:500;">${esc(r.full_name)}</td>
      <td><span class="status-badge ${esc(r.status)}">${esc(r.status)}</span></td>
      <td class="timein">${esc(r.time_in)}</td>
    </tr>`).join('');
}

function filterList(f, btn) {
  document.querySelectorAll('.fbtn').forEach(b => b.classList.remove('active'));
  btn.classList.add('active');
  renderList(f);
}

function esc(s){ return String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;'); }

// Auto-refresh attendance every 30s
setInterval(loadAttendance, 30000);
loadAttendance();

// ── ID Lookup ─────────────────────────────────────────────────────
async function lookupStudent() {
  const sid   = document.getElementById('inputId').value.trim();
  const alert = document.getElementById('idAlert');
  clearAlert(alert);
  if (!sid) { showAlert(alert,'alert-error','Please enter a Student ID.'); return; }

  try {
    const res  = await fetch(`Handlers/AttendanceHandler.ashx?action=lookup_student&student_id=${encodeURIComponent(sid)}`);
    const data = await res.json();

    if (!data.found) {
      showAlert(alert,'alert-error','Student not found. Please register first.');
      hideStudentCard(); return;
    }

    currentStudent = data;
    showStudentCard(data);
    showScannerSection();
    startCamera();
    loadFaceModels();

  } catch(e) {
    showAlert(alert,'alert-error','Error: '+e.message);
  }
}

function showStudentCard(s) {
  document.getElementById('stuName').textContent = s.full_name;
  document.getElementById('stuId').textContent   = s.student_id;
  // Check current status
  const row = attendanceData.find(r => r.student_id === s.student_id);
  const status = row ? row.status : 'Absent';
  const badge  = document.getElementById('stuBadge');
  badge.textContent = status;
  badge.className   = 'sbadge ' + status.toLowerCase();
  document.getElementById('studentCard').style.display = 'flex';
}

function hideStudentCard() {
  document.getElementById('studentCard').style.display = 'none';
  document.getElementById('scannerSection').style.display = 'none';
}

function showScannerSection() {
  const sec = document.getElementById('scannerSection');
  sec.style.display = 'block';
  document.getElementById('successBanner').style.display = 'none';
  ['scanAlert','scanWarn','scanOk'].forEach(id => clearAlert(document.getElementById(id)));
  setPhase('qr');
}

// ── Camera ────────────────────────────────────────────────────────
async function startCamera() {
  stopCamera();
  try {
    videoStream = await navigator.mediaDevices.getUserMedia({ video:{width:640,height:480,facingMode:'user'} });
    document.getElementById('scanVideo').srcObject = videoStream;
    document.getElementById('scanVideo').onloadedmetadata = () => {
      if (phase === 'qr') startQRScan();
    };
  } catch(e) {
    showAlert(document.getElementById('scanAlert'),'alert-error','Camera error: '+e.message);
  }
}

function stopCamera() {
  stopQRScan();
  if (videoStream) { videoStream.getTracks().forEach(t=>t.stop()); videoStream=null; }
}

// ── QR Scanning ───────────────────────────────────────────────────
function startQRScan() {
  stopQRScan();
  const video   = document.getElementById('scanVideo');
  const canvas  = document.getElementById('procCanvas');
  const ctx     = canvas.getContext('2d');
  const status  = document.getElementById('scanStatus');
  status.textContent = '📷 Show your QR code to the camera...';

  scanLoop = setInterval(() => {
    if (video.readyState < 2) return;
    canvas.width  = video.videoWidth;
    canvas.height = video.videoHeight;
    ctx.drawImage(video, 0, 0);
    const img  = ctx.getImageData(0, 0, canvas.width, canvas.height);
    const code = jsQR(img.data, img.width, img.height, {inversionAttempts:'dontInvert'});
    if (code) {
      stopQRScan();
      verifyQR(code.data);
    }
  }, 200);
}

function stopQRScan() {
  if (scanLoop) { clearInterval(scanLoop); scanLoop = null; }
}

function verifyQR(rawData) {
  const status = document.getElementById('scanStatus');
  const alert  = document.getElementById('scanAlert');
  clearAlert(alert);

  try {
    const parsed = JSON.parse(rawData);
    if (parsed.student_id !== currentStudent.student_id) {
      showAlert(alert,'alert-error','❌ Wrong QR code! This QR belongs to a different student.');
      status.textContent = '🔄 Try again with the correct QR code.';
      setTimeout(() => startQRScan(), 2500);
      return;
    }

    // QR matched!
    showAlert(document.getElementById('scanOk'),'alert-success','✅ QR verified! Now scan your face.');
    status.textContent = '✅ QR matched!';
    document.getElementById('tab1').classList.remove('active');
    document.getElementById('tab1').classList.add('done');
    setTimeout(() => setPhase('face'), 1000);

  } catch(e) {
    showAlert(alert,'alert-error','⚠️ Invalid QR code format. Use the generated QR only.');
    setTimeout(() => startQRScan(), 2500);
  }
}

// ── Face Verification ─────────────────────────────────────────────
function setPhase(p) {
  phase = p;
  const overlay = document.getElementById('scanOverlay');
  const status  = document.getElementById('scanStatus');
  const tab2    = document.getElementById('tab2');

  if (p === 'qr') {
    overlay.innerHTML = '<div class="scan-box"><div class="scan-line"></div></div>';
    tab2.classList.remove('active','done');
    document.getElementById('tab1').classList.remove('done');
    document.getElementById('tab1').classList.add('active');
    startQRScan();
  } else {
    overlay.innerHTML = '<div class="face-guide-wrap"></div>';
    tab2.classList.add('active');
    status.textContent = '👤 Position your face in the oval...';
    startFaceScan();
  }
}

async function loadFaceModels() {
  if (faceModels) return;
  try {
    await faceapi.nets.tinyFaceDetector.loadFromUri(MODEL_URL);
    await faceapi.nets.faceLandmark68Net.loadFromUri(MODEL_URL);
    await faceapi.nets.faceRecognitionNet.loadFromUri(MODEL_URL);
    faceModels = true;
  } catch(e) { console.warn('Face model load error:', e); }
}

async function startFaceScan() {
  const status = document.getElementById('scanStatus');
  const alert  = document.getElementById('scanAlert');
  clearAlert(alert); clearAlert(document.getElementById('scanOk'));

  if (!faceModels) {
    status.textContent = '⏳ Loading face models...';
    await loadFaceModels();
  }

  const video  = document.getElementById('scanVideo');
  const canvas = document.getElementById('procCanvas');
  const ctx    = canvas.getContext('2d');

  let attempts = 0;
  const maxAttempts = 30;

  const faceLoop = setInterval(async () => {
    if (phase !== 'face') { clearInterval(faceLoop); return; }
    if (video.readyState < 2) return;
    attempts++;
    if (attempts > maxAttempts) {
      clearInterval(faceLoop);
      showAlert(alert,'alert-error','⚠️ Face not recognized. Please try again.');
      setTimeout(() => setPhase('qr'), 2000);
      return;
    }

    canvas.width  = video.videoWidth;
    canvas.height = video.videoHeight;
    ctx.drawImage(video, 0, 0);

    const detection = await faceapi
      .detectSingleFace(canvas, new faceapi.TinyFaceDetectorOptions())
      .withFaceLandmarks()
      .withFaceDescriptor()
      .catch(() => null);

    if (!detection) {
      status.textContent = `👤 Looking for face... (${attempts}/${maxAttempts})`;
      return;
    }

    // Compare with stored descriptor
    const stored   = JSON.parse(currentStudent.face_descriptor);
    const storedF  = new Float32Array(stored);
    const scanned  = detection.descriptor;
    const dist     = faceapi.euclideanDistance(storedF, scanned);

    status.textContent = `🔍 Matching... distance: ${dist.toFixed(3)}`;

    if (dist < 0.5) {   // threshold — lower = stricter
      clearInterval(faceLoop);
      faceVerified();
    } else if (attempts >= maxAttempts) {
      clearInterval(faceLoop);
      showAlert(alert,'alert-error','❌ Face did not match. Please try again.');
      setTimeout(() => setPhase('qr'), 2500);
    }
  }, 400);
}

async function faceVerified() {
  const status = document.getElementById('scanStatus');
  status.textContent = '✅ Face verified! Marking attendance...';

  document.getElementById('tab2').classList.remove('active');
  document.getElementById('tab2').classList.add('done');

  try {
    const fd = new FormData();
    fd.append('action', 'mark_present');
    fd.append('student_id', currentStudent.student_id);
    const res  = await fetch('Handlers/AttendanceHandler.ashx', {method:'POST', body:fd});
    const data = await res.json();
    if (!data.success) throw new Error(data.error);

    // Update UI
    const banner = document.getElementById('successBanner');
    document.getElementById('successMsg').textContent =
      `${currentStudent.full_name} is now marked PRESENT at ${new Date().toLocaleTimeString('en-PH',{hour:'2-digit',minute:'2-digit'})}.`;
    banner.style.display = 'block';
    status.textContent = '✅ Done!';

    // Update badge
    const badge = document.getElementById('stuBadge');
    badge.textContent = 'Present'; badge.className = 'sbadge present';

    // Refresh list & highlight row
    await loadAttendance();
    const row = document.getElementById('row_'+currentStudent.student_id);
    if (row) row.classList.add('just-marked');

    stopCamera();
    // Reset after 5 seconds
    setTimeout(resetLogin, 5000);

  } catch(e) {
    showAlert(document.getElementById('scanAlert'),'alert-error','Error marking attendance: '+e.message);
  }
}

function resetLogin() {
  stopCamera();
  currentStudent = null; phase = 'qr';
  document.getElementById('inputId').value = '';
  document.getElementById('studentCard').style.display = 'none';
  document.getElementById('scannerSection').style.display = 'none';
  ['scanAlert','scanWarn','scanOk','idAlert'].forEach(id => clearAlert(document.getElementById(id)));
  document.getElementById('tab1').className = 'ptab active';
  document.getElementById('tab2').className = 'ptab';
}

// ── Helpers ───────────────────────────────────────────────────────
function showAlert(el, cls, msg) {
  el.className = 'alert ' + cls + ' show';
  el.textContent = msg;
}
function clearAlert(el) {
  if(el){el.classList.remove('show');}
}
</script>
</body>
</html>
