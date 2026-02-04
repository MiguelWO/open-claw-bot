# Trading Signal System - MANUAL EXECUTION MODE

**Owner:** Miguel Wagner  
**Mode:** Semi-automated (Signals Only)  
**Status:** 🚧 In Development

---

## 🎯 How It Works

### 1. Bot Generates Signals

System monitors markets 24/7 and sends you **Telegram alerts** when it finds opportunities:

```
🟢 BUY SIGNAL

Asset: BTC/USDT
Strategy: Mean Reversion
Price: $77,500
Signal: RSI(14) = 28 (oversold)

Recommendation:
- Entry: $77,500 (market order)
- Stop Loss: $75,850 (-2.1%)
- Take Profit: $81,125 (+4.7%)
- Position Size: 0.0025 BTC ($193.75)
- Risk: $19 (2% of capital)

Reason: RSI oversold on 4h chart, high volume
Confidence: 8/10

Reply YES to log this trade
```

---

### 2. You Execute Manually

- Open Binance/IB
- Place the order yourself
- Reply to the signal with your fill price

```
You: "Bought 0.0025 BTC @ $77,600"
```

---

### 3. Bot Tracks Performance

I log your trade and monitor:
- Entry price
- Stop loss / Take profit levels
- Current P&L
- Exit signals

```
📊 POSITION UPDATE

BTC/USDT
Entry: $77,600 (2 hours ago)
Current: $78,200 (+0.77%)
P&L: +$1.50
Stop: $75,850
Target: $81,125

Status: ✅ Green, on track
```

---

### 4. Exit Signals

When it's time to close:

```
🔴 EXIT SIGNAL

Asset: BTC/USDT
Reason: Take profit hit ($81,125)
Current: $81,200
Action: SELL 0.0025 BTC

Expected profit: +$90 (+4.6%)

Reply with your exit price when done
```

---

### 5. Learning Loop (Every 12h)

After you execute trades, I analyze:
- What worked
- What didn't
- How to improve signals
- Better entry/exit levels

```
📊 LEARNING CYCLE REPORT

Last 12h trades:
- 3 signals sent
- 2 executed by you
- Win: 1, Loss: 1 (50% win rate)
- Net P&L: +$25 (+2.6%)

Insights:
- BTC mean reversion worked well
- ETH signal was too early (adjust RSI to 25)

Adjustments made:
- RSI oversold threshold: 30 → 25
- Stop loss distance: 2% → 2.5%

Next cycle: Watch for SOL breakout setup
```

---

## 📱 Telegram Workflow

### Signal Notification
```
🟢 [BUY] BTC @ $77,500
Stop: $75,850 | Target: $81,125
Size: 0.0025 BTC (~$194)
Strategy: Mean Reversion (RSI=28)
```

### Your Response Options

**Execute:**
```
You: "Bought @ $77,620"
Bot: ✅ Logged. Tracking position.
```

**Skip:**
```
You: "Skip"
Bot: 👍 Noted. Won't affect learning.
```

**Question:**
```
You: "Why this signal?"
Bot: [Detailed explanation]
```

---

## 🎯 Advantages of Manual Mode

### ✅ Pros
- **Full control** — you decide every trade
- **Learn faster** — you understand each setup
- **Lower risk** — no algo errors
- **Sleep better** — no surprise trades
- **Easy to stop** — just ignore signals
- **Legal/Safe** — no API trading permissions needed

### ⚠️ Cons
- **Need to be available** — signals come 24/7 (crypto)
- **Execution delay** — might miss quick moves
- **Discipline required** — must follow signals consistently

---

## 🔔 Signal Frequency

**Expected:**
- 1-3 signals per day
- Not all require immediate action
- Crypto signals: 24/7
- Stock signals: Market hours only

**You can:**
- Set quiet hours (no alerts 11pm-7am)
- Filter by strategy (only mean reversion, etc.)
- Set minimum confidence threshold

---

## 📊 Performance Tracking

### Trade Log Format

```json
{
  "date": "2026-02-03",
  "asset": "BTC/USDT",
  "strategy": "mean_reversion",
  "signal_price": 77500,
  "your_entry": 77620,
  "stop_loss": 75850,
  "take_profit": 81125,
  "size": 0.0025,
  "outcome": "win",
  "exit_price": 81150,
  "profit_usd": 88.25,
  "roi": 4.54,
  "hold_time_hours": 18
}
```

### Monthly Report

```
📊 FEBRUARY TRADING SUMMARY

Total Signals: 42
Executed by you: 28 (67%)
Skipped: 14

Performance (28 trades):
- Wins: 16 (57% win rate)
- Losses: 12
- Total P&L: +$284 (+29.9% ROI)
- Best trade: SOL +$45
- Worst trade: ETH -$22
- Avg win: $28
- Avg loss: $15

Strategy breakdown:
- Mean Reversion: 60% win rate
- Momentum: 50% win rate
- Breakout: 55% win rate

Top assets:
1. BTC: +$120 (8 trades)
2. ETH: +$85 (7 trades)
3. SOL: +$65 (5 trades)
```

---

## ⚙️ Configuration

### Signal Preferences

```json
{
  "quiet_hours": {
    "start": "23:00",
    "end": "07:00",
    "enabled": true
  },
  "filters": {
    "min_confidence": 6,
    "strategies": ["mean_reversion", "momentum"],
    "max_signals_per_day": 5
  },
  "alerts": {
    "entry_signals": true,
    "exit_reminders": true,
    "position_updates": false,
    "learning_reports": true
  }
}
```

---

## 🚀 Getting Started

### Week 1: Observe
- Get signals
- Don't trade yet
- Learn the patterns
- Ask questions

### Week 2: Paper Trade
- Execute signals on paper
- Track fake P&L
- Build confidence

### Week 3: Small Live
- Start with $100-200
- Execute 1-2 signals
- See how it feels

### Week 4+: Scale
- Increase to full $950
- Follow signals consistently
- Let learning loop optimize

---

## 💡 Best Practices

### DO:
- ✅ Follow signals consistently (don't cherry-pick)
- ✅ Log your actual fill prices
- ✅ Set stop losses immediately
- ✅ Take profits when signaled
- ✅ Review learning reports

### DON'T:
- ❌ Execute half the position
- ❌ Move stop losses (unless signaled)
- ❌ Hold past exit signal
- ❌ Skip logging trades
- ❌ Trade emotionally

---

## 🎯 Success Metrics

**System is working if:**
- Win rate >45%
- You execute >70% of signals
- Monthly ROI >10%
- Signals improving over time
- You understand each trade

---

## 🔄 Migration to Full Auto (Future)

If after 3 months:
- ✅ System is profitable
- ✅ You trust the signals
- ✅ Win rate >50%
- ✅ You're comfortable

**Then we can add:**
- Auto-execution option
- Binance API trading
- Full automation

**But manual is better for learning!**

---

*Updated: 2026-02-03 - MANUAL EXECUTION MODE*
