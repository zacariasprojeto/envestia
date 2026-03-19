@echo off

echo Criando projeto InvestIA...

mkdir investia-app
cd investia-app

mkdir backend
mkdir frontend

:: BACKEND FILES
cd backend

echo from flask import Flask, request, jsonify > app.py
echo import sqlite3 >> app.py
echo from ai import analisar >> app.py
echo. >> app.py
echo app = Flask(__name__) >> app.py
echo. >> app.py
echo def db(): >> app.py
echo     return sqlite3.connect("db.sqlite") >> app.py
echo. >> app.py
echo def init(): >> app.py
echo     c = db().cursor() >> app.py
echo     c.execute("CREATE TABLE IF NOT EXISTS users(id INTEGER PRIMARY KEY, user TEXT, pass TEXT, plano TEXT, valor REAL)") >> app.py
echo     db().commit() >> app.py
echo. >> app.py
echo init() >> app.py
echo. >> app.py
echo @app.route("/register", methods=["POST"]) >> app.py
echo def register(): >> app.py
echo     d = request.json >> app.py
echo     db().cursor().execute("INSERT INTO users(user, pass, plano, valor) VALUES(?,?,?,?)", (d["user"], d["pass"], "free", d["valor"])) >> app.py
echo     db().commit() >> app.py
echo     return {"ok": True} >> app.py
echo. >> app.py
echo @app.route("/login", methods=["POST"]) >> app.py
echo def login(): >> app.py
echo     d = request.json >> app.py
echo     c = db().cursor() >> app.py
echo     u = c.execute("SELECT * FROM users WHERE user=? AND pass=?", (d["user"], d["pass"])).fetchone() >> app.py
echo     return jsonify({"id": u[0]}) if u else jsonify({"erro": True}) >> app.py
echo. >> app.py
echo @app.route("/carteira/^<int:id^>") >> app.py
echo def carteira(id): >> app.py
echo     ativos = ["AAPL","MSFT","NVDA"] >> app.py
echo     dados = [analisar(a) for a in ativos] >> app.py
echo     return jsonify(dados) >> app.py
echo. >> app.py
echo app.run(host="0.0.0.0", port=5000) >> app.py

echo import yfinance as yf > ai.py
echo def analisar(t): >> ai.py
echo     data = yf.download(t, period="6mo") >> ai.py
echo     retorno = (data['Close'].iloc[-1]/data['Close'].iloc[0])-1 >> ai.py
echo     return {"ativo":t,"score":round(retorno*100,2)} >> ai.py

echo > billing.py
echo > db.sqlite

cd ..

:: FRONTEND FILES
cd frontend

echo ^<h2^>InvestIA^</h2^> > index.html
echo ^<input id="user" placeholder="Usuário"^> >> index.html
echo ^<input id="pass" placeholder="Senha"^> >> index.html
echo ^<button onclick="login()"^>Entrar^</button^> >> index.html
echo ^<script^> >> index.html
echo function login(){fetch("http://localhost:5000/login",{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify({user:user.value,pass:pass.value})}).then(r=>r.json()).then(d=>{if(d.id){localStorage.setItem("id",d.id);location="dashboard.html"}})} >> index.html
echo ^</script^> >> index.html

echo ^<div id="dados"^>^</div^> > dashboard.html
echo ^<script src="app.js"^>^</script^> >> dashboard.html

echo fetch("http://localhost:5000/carteira/"+localStorage.getItem("id")).then(r=>r.json()).then(data=>{let h="";data.forEach(a=>{h+=a.ativo+" "+a.score+"^<br^>"});dados.innerHTML=h}) > app.js

echo body{background:#020617;color:white;font-family:Arial} > style.css

echo {"name":"InvestIA","display":"standalone"} > manifest.json

cd ..

echo Projeto criado com sucesso!
pause