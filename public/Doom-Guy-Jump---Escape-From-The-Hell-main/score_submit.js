// Doom Guy Jump: Secure Score Submit
// Production: ไม่ต้องใช้ signature แล้ว ให้ backend ตรวจสอบ score เอง

// ไม่ใช้แล้ว (ใช้ CryptoJS HMAC SHA256 แทน)
// async function sha256(message) {
//   ...existing code...
// }

async function submitScoreToServer(score) {
  const csrfToken = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content');
  fetch('/claim_score', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      ...(csrfToken ? { 'X-CSRF-Token': csrfToken } : {})
    },
    body: JSON.stringify({ score }),
    credentials: 'same-origin'
  })
    .then(res => res.json())
    .then(data => {
      if (data.success) {
        showToast('เหรียญของคุณเพิ่มเป็น ' + data.new_balance, 'success');
      } else {
        showToast('เกิดข้อผิดพลาด: ' + (data.error || 'ไม่สามารถบันทึกคะแนนได้'), 'error');
      }
    });
}
window.submitScoreToServer = submitScoreToServer;

// Toast popup function
function showToast(message, type = 'success') {
  let toast = document.createElement('div');
  toast.className = 'custom-toast ' + type;
  toast.innerHTML = `<span>${message}</span>`;
  Object.assign(toast.style, {
    position: 'fixed',
    bottom: '32px',
    left: '50%',
    transform: 'translateX(-50%)',
    background: type === 'success' ? '#222' : '#ff4444',
    color: type === 'success' ? '#00ff99' : '#fff',
    padding: '16px 32px',
    borderRadius: '12px',
    fontSize: '1.2em',
    boxShadow: '0 4px 24px #0008',
    zIndex: 9999,
    opacity: 0,
    transition: 'opacity 0.3s',
  });
  document.body.appendChild(toast);
  setTimeout(() => { toast.style.opacity = 1; }, 10);
  setTimeout(() => {
    toast.style.opacity = 0;
    setTimeout(() => { toast.remove(); }, 400);
  }, 2500);
}
