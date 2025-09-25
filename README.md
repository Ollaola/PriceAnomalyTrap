<@1001166910748110919> 

# 📈 Price Anomaly Trap

A Drosera Trap that monitors a token’s price feed and detects sudden abnormal swings.  
It compares the latest price to a rolling average, and if the deviation exceeds a threshold (e.g. 20%), it triggers a response.

---

## 🔹 Features
- Uses an oracle (e.g., Chainlink) for price data.
- Computes rolling average from collected samples.
- Triggers when the latest price deviates from the average by more than the set threshold.
- Encodes useful response data: average price, latest price, and deviation.

---

## ⚙️ How It Works
1. **Collect:** Each block, the trap fetches the latest price from the oracle.  
2. **Analyze:** Compares the most recent price with the average of previous samples.  
3. **Detect:** If deviation ≥ `THRESHOLD_BPS` (default: 2000 = 20%), it signals anomaly.  
4. **Respond:** Calls your response contract function with `(average, latest, deviation)`.

---
