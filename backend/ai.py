import yfinance as yf 
def analisar(t): 
    data = yf.download(t, period="6mo") 
    retorno = (data['Close'].iloc[-1]/data['Close'].iloc[0])-1 
    return {"ativo":t,"score":round(retorno*100,2)} 
