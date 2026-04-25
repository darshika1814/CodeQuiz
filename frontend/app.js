// ── API base URL ──────────────────────────────────────────
const BASE = 'http://127.0.0.1:8000';
 
const api = {
 
  async getLanguages() {
    const res = await fetch(`${BASE}/languages/`);
    if (!res.ok) throw new Error('getLanguages failed');
    return res.json();
  },
 
  async startQuiz(userId, language, numQuestions = 10) {
    const res = await fetch(`${BASE}/quiz/start`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ user_id: userId, language, num_questions: numQuestions })
    });
    if (!res.ok) {
      const err = await res.json().catch(() => ({}));
      throw new Error(err.detail || 'startQuiz failed');
    }
    return res.json();
  },
 
  async submitQuiz(quizId, answers) {
    const res = await fetch(`${BASE}/quiz/submit`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ quiz_id: quizId, answers })
    });
    if (!res.ok) throw new Error('submitQuiz failed');
    return res.json();
  }
 
};
 
// ── Toast helper ──────────────────────────────────────────
function showToast(msg, duration = 3000) {
  const t = document.getElementById('toast');
  if (!t) return;
  t.textContent = msg;
  t.classList.add('show');
  setTimeout(() => t.classList.remove('show'), duration);
}