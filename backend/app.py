from flask import Flask, request, jsonify 
import sqlite3 
from ai import analisar 
 
app = Flask(__name__) 
 
def db(): 
    return sqlite3.connect("db.sqlite") 
 
def init(): 
    c = db().cursor() 
    c.execute("CREATE TABLE IF NOT EXISTS users(id INTEGER PRIMARY KEY, user TEXT, pass TEXT, plano TEXT, valor REAL)") 
    db().commit() 
 
init() 
 
@app.route("/register", methods=["POST"]) 
def register(): 
    d = request.json 
    db().cursor().execute("INSERT INTO users(user, pass, plano, valor) VALUES(?,?,?,?)", (d["user"], d["pass"], "free", d["valor"])) 
    db().commit() 
    return {"ok": True} 
 
@app.route("/login", methods=["POST"]) 
def login(): 
    d = request.json 
    c = db().cursor() 
    u = c.execute("SELECT * FROM users WHERE user=? AND pass=?", (d["user"], d["pass"])).fetchone() 
    return jsonify({"id": u[0]}) if u else jsonify({"erro": True}) 
 
@app.route("/carteira/^<int:id^>") 
def carteira(id): 
    ativos = ["AAPL","MSFT","NVDA"] 
    dados = [analisar(a) for a in ativos] 
    return jsonify(dados) 
 
app.run(host="0.0.0.0", port=5000) 
