import os
import pickle

import pandas as pd
from flask import Flask, jsonify, request
from sklearn.neighbors import KNeighborsClassifier

BASE = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(BASE, "knn.pkl"), "rb") as f:
    saved = pickle.load(f)

# knn.pkl was trained with the answer (LeaveOrNot) as an input column.
# Refit on the same training rows without that column.
FEATURES = [c for c in saved.feature_names_in_ if c != "LeaveOrNot"]
train = pd.DataFrame(saved._fit_X, columns=saved.feature_names_in_)[FEATURES]
model = KNeighborsClassifier(n_neighbors=saved.n_neighbors)
model.fit(train, saved.classes_[saved._y])

# Allowed values for each field (the range seen in training)
LIMITS = {c: (int(train[c].min()), int(train[c].max())) for c in FEATURES}

PAGE = r"""<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Will they stay?</title>
<link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,400;12..96,700&display=swap" rel="stylesheet">
<style>
:root{--ink:#17204a;--bg:#dfe6ff;--card:#fff;--stay:#0b8f7a;--leave:#e0456b;--blue:#3b4fd8}
*{box-sizing:border-box;margin:0}
body{font:1rem/1.5 "Bricolage Grotesque",system-ui,sans-serif;color:var(--ink);background:var(--bg);padding:2rem 1rem}
main{max-width:62rem;margin:auto;display:grid;grid-template-columns:1.2fr 1fr;gap:2rem;align-items:start}
h1{font-size:clamp(2.5rem,7vw,4.5rem);line-height:1;grid-column:1/-1}
form{background:var(--card);padding:1.5rem;border-radius:1.25rem;display:grid;grid-template-columns:1fr 1fr;gap:1rem}
label{display:grid;gap:.3rem;font-weight:700}
select,input{font:inherit;color:inherit;padding:.6rem;border:2px solid #c5cdf0;border-radius:.5rem;width:100%;background:#fff}
button{grid-column:1/-1;font:700 1.1rem inherit;font-family:inherit;padding:.9rem;border:0;border-radius:3rem;background:var(--blue);color:#fff;cursor:pointer;transition:transform .15s}
button:hover{transform:translateY(-2px)} button:disabled{opacity:.6}
:focus-visible{outline:3px solid var(--leave);outline-offset:2px}
.result{position:sticky;top:1rem;text-align:center}
.orbit{position:relative;width:min(100%,20rem);aspect-ratio:1;margin:auto;border:2px dashed #9aa6e0;border-radius:50%}
.dot,.me{position:absolute;border-radius:50%;translate:-50% -50%}
.me{left:50%;top:50%;width:5rem;height:5rem;background:var(--ink);color:#fff;display:grid;place-items:center;font-weight:700}
.dot{width:2.8rem;height:2.8rem;background:#9aa6e0;transition:left .7s,top .7s,background .5s,scale .5s}
.loading .dot{animation:pulse .6s alternate infinite}
@keyframes pulse{to{scale:.6}}
#verdict{font-size:1.8rem;font-weight:700;margin-top:1.5rem;line-height:1.2}
@media(max-width:46rem){main{grid-template-columns:1fr}.result{position:static}}
@media(max-width:24rem){form{grid-template-columns:1fr}}
@media(prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important}}
</style>
</head>
<body>
<main>
<h1>Will they stay?</h1>
<form id="f">
<label>Education<select name="Education"><option value="0">Bachelors</option><option value="1">Masters</option><option value="2">PhD</option></select></label>
<label>City<select name="City"><option value="0">Bangalore</option><option value="1">New Delhi</option><option value="2">Pune</option></select></label>
<label>Joining year<input name="JoiningYear" type="number" min="2012" max="2018" value="2016" required></label>
<label>Payment tier<select name="PaymentTier"><option>1</option><option>2</option><option selected>3</option></select></label>
<label>Age<input name="Age" type="number" min="22" max="41" value="28" required></label>
<label>Gender<select name="Gender"><option value="0">Female</option><option value="1">Male</option></select></label>
<label>Ever benched<select name="EverBenched"><option value="0">No</option><option value="1">Yes</option></select></label>
<label>Experience in domain (years)<input name="ExperienceInCurrentDomain" type="number" min="0" max="7" value="3" required></label>
<button>Predict</button>
</form>
<section class="result">
<div class="orbit" id="o"><div class="me">Them</div></div>
<p id="verdict" aria-live="polite">Fill in the details, then press Predict.</p>
<p id="detail">The model compares this employee with the 7 most similar ones.</p>
</section>
</main>
<script>
const o=document.getElementById('o'),f=document.getElementById('f'),btn=f.querySelector('button');
const dots=Array.from({length:7},()=>o.appendChild(Object.assign(document.createElement('div'),{className:'dot'})));
function place(r){dots.forEach((d,i)=>{const a=i/7*2*Math.PI-Math.PI/2,q=Array.isArray(r)?r[i]:r;d.style.left=50+q*Math.cos(a)+'%';d.style.top=50+q*Math.sin(a)+'%'})}
place(50);
f.onsubmit=async e=>{
  e.preventDefault();btn.disabled=true;o.classList.add('loading');place(50);
  dots.forEach(d=>d.style.background='');
  try{
    const res=await fetch('/predict',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(Object.fromEntries(new FormData(f)))});
    const j=await res.json();
    if(!res.ok)throw new Error(j.error);
    place(31);
    dots.forEach((d,i)=>d.style.background=i<j.leave?'var(--leave)':'var(--stay)');
    const leaves=j.leave>j.total/2;
    verdict.textContent=leaves?'Likely to leave':'Likely to stay';
    verdict.style.color=leaves?'var(--leave)':'var(--stay)';
    detail.textContent=`${j.leave} of ${j.total} similar employees left (red), ${j.total-j.leave} stayed (green).`;
  }catch(err){verdict.textContent='No prediction';detail.textContent=err.message||'Check your connection and try again.'}
  btn.disabled=false;o.classList.remove('loading');
};
</script>
</body>
</html>
"""

app = Flask(__name__)


@app.get("/")
def home():
    return PAGE


@app.post("/predict")
def predict():
    data = request.get_json(silent=True) or {}
    row = {}
    for name in FEATURES:
        low, high = LIMITS[name]
        try:
            value = int(data[name])
        except (KeyError, TypeError, ValueError):
            return jsonify(error=f"Enter a whole number for {name}."), 400
        if not low <= value <= high:
            return jsonify(error=f"{name} must be between {low} and {high}."), 400
        row[name] = value

    share = model.predict_proba(pd.DataFrame([row]))[0][1]
    return jsonify(leave=int(round(share * model.n_neighbors)), total=model.n_neighbors)


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 5000)))