# Automated Swing Trading Bot

**Owner:** Miguel Wagner  
**Created:** 2026-02-03  
**Capital:** $950 USD  
**Status:** 🚧 In Development

---

## 🎯 Objective

Build a self-improving swing trading **SIGNAL SYSTEM** that:
- **Generates buy/sell signals** for crypto + US stocks
- **YOU execute manually** (no auto-trading)
- Reviews performance every 12 hours
- Adjusts strategy based on your results
- Target: 10-20% monthly returns
- Max drawdown: <15%

**MODE: SEMI-AUTOMATED (SIGNALS ONLY)**

---

## 📊 System Specs

| Parameter | Value |
|-----------|-------|
| Trading Style | Swing (2-7 day holds) |
| Markets | Crypto (Binance) + Stocks (Interactive Brokers) |
| Capital | $950 USD |
| Review Cycle | Every 12 hours (9am & 9pm) |
| Risk per Trade | 2% ($19 max loss) |
| Max Positions | 5-8 concurrent |

---

## 🏗️ Architecture

```
trading-bot/
├── data/
│   ├── market_data.py       # Fetch prices (Binance, FMP)
│   ├── indicators.py         # RSI, MACD, Bollinger, etc.
│   └── historical/           # Cached historical data
├── strategy/
│   ├── mean_reversion.py     # Crypto oversold/overbought
│   ├── momentum.py           # Stock momentum + volume
│   ├── breakout.py           # Resistance breakouts
│   └── signal_generator.py   # Unified signal interface
├── execution/
│   ├── binance_trader.py     # Crypto order execution
│   ├── ib_trader.py          # Stock order execution (future)
│   └── position_manager.py   # Track open positions
├── learning/
│   ├── performance_analyzer.py  # Calculate metrics
│   ├── hypothesis_validator.py  # Test assumptions
│   ├── parameter_optimizer.py   # Adjust parameters
│   └── learning_loop.py         # Main 12h cycle
├── monitoring/
│   ├── telegram_alerts.py    # Notifications
│   ├── dashboard.py          # Performance tracking
│   └── logs/                 # Trade logs, errors
├── backtest/
│   ├── backtester.py         # Historical simulation
│   └── results/              # Backtest reports
├── config/
│   ├── strategies.json       # Strategy parameters
│   ├── risk_rules.json       # Risk management
│   └── api_keys.json         # API credentials
└── main.py                   # Entry point
```

---

## 🚀 Development Phases

### Phase 1: Foundation (Week 1) 🚧 IN PROGRESS
- [x] Project structure
- [ ] Binance API connection
- [ ] Data pipeline (fetch prices, indicators)
- [ ] Basic signal generation (mean reversion)
- [ ] Backtest framework

### Phase 2: Strategy Implementation (Week 2)
- [ ] Code all 3 strategies (mean reversion, momentum, breakout)
- [ ] Backtest each (2023-2024 data)
- [ ] Optimize parameters
- [ ] Calculate expected returns

### Phase 3: Signal Generation & Alerts (Week 3)
- [ ] Real-time signal detection
- [ ] Position tracking (manual entry logging)
- [ ] Risk calculations (position size, stop loss recommendations)
- [ ] Telegram signal alerts
- [ ] Manual trade confirmation system

### Phase 4: Learning Loop (Week 4)
- [ ] Performance analyzer
- [ ] Hypothesis validator
- [ ] Parameter optimizer
- [ ] 12h cron job setup

### Phase 5: Paper Trading (Week 5)
- [ ] Test with fake money
- [ ] Monitor 12h cycles
- [ ] Validate learning loop
- [ ] Fix bugs

### Phase 6: Live Trading (Week 6+)
- [ ] Start with $100-200
- [ ] Scale gradually to $950
- [ ] Monitor closely
- [ ] Iterate

---

## 📈 Initial Strategies

### 1. Crypto Mean Reversion (40% - $380)

**Assets:** BTC, ETH, SOL, BNB  
**Entry:** RSI(14) < 30 on 4h chart  
**Exit:** RSI > 70 OR +5% profit OR -2% stop  
**Max positions:** 2 concurrent  
**Expected:** 55% win rate, 2:1 reward/risk

### 2. Stock Momentum (40% - $380)

**Assets:** Hot Stocks Scanner output (top volume + sentiment)  
**Entry:** Price > 20MA + Volume > 1.5x avg + Positive sentiment  
**Exit:** Price < 20MA OR +8% profit OR -3% stop  
**Max positions:** 2 concurrent  
**Expected:** 45% win rate, 2.5:1 reward/risk

### 3. Breakout (20% - $190)

**Assets:** High volatility crypto/stocks  
**Entry:** Break resistance + Volume spike  
**Exit:** Retest support OR +10% profit OR -2% stop  
**Max positions:** 1-2 concurrent  
**Expected:** 40% win rate, 3:1 reward/risk

---

## 🔄 Learning Loop (Every 12h)

**Runs:** 9:00 AM & 9:00 PM Colombia time

**Process:**
1. **Collect** all trades since last review
2. **Calculate** performance metrics (win rate, avg profit/loss, Sharpe)
3. **Validate** current hypotheses (are RSI levels optimal?)
4. **Adjust** parameters (tighten/loosen entry, adjust stops)
5. **Learn** from mistakes (pattern recognition)
6. **Report** to Telegram (summary + changes)

**Key Questions Asked:**
- Is win rate improving?
- Are stop losses too tight/loose?
- Which timeframe works best?
- Are we over/under-trading?
- Which assets perform best?

---

## 📊 Performance Targets

| Metric | Target | Acceptable | Poor |
|--------|--------|------------|------|
| Win Rate | >50% | 45-50% | <45% |
| Profit Factor | >1.5 | 1.2-1.5 | <1.2 |
| Monthly Return | 15-25% | 10-15% | <10% |
| Max Drawdown | <10% | 10-15% | >15% |
| Sharpe Ratio | >1.5 | 1.0-1.5 | <1.0 |

---

## ⚠️ Risk Management

### Position Sizing
```python
position_size = (account_balance * risk_per_trade) / (entry_price - stop_loss)
max_position = account_balance * 0.20  # Max 20% per position
```

### Stop Losses
- Always set on entry
- Trail stops on profitable trades
- Never risk > 2% per trade

### Max Exposure
- Max 10 concurrent positions
- Max 50% capital deployed
- Keep 50% cash for opportunities

---

## 📱 Monitoring

### Telegram Alerts

**Real-time:**
- Entry signal detected
- Order filled
- Stop loss hit
- Take profit reached
- Error/warning

**Every 12h:**
- Performance summary
- Learning loop results
- Parameter changes
- Next actions

---

## 📝 Trade Log

All trades logged to: `monitoring/logs/trades.jsonl`

Format:
```json
{
  "timestamp": "2026-02-03T16:00:00Z",
  "strategy": "mean_reversion",
  "asset": "BTC",
  "action": "BUY",
  "entry_price": 77500,
  "quantity": 0.005,
  "stop_loss": 75850,
  "take_profit": 81125,
  "reason": "RSI(14) = 28, oversold",
  "sentiment": "neutral"
}
```

---

## 🔑 API Keys Needed

### Binance
- API Key
- Secret Key
- Permissions: Spot Trading

### FMP (Already have)
- API Key: x8Zt5xm07yjVRZUlgfKR4B1wZarM9iJc

### Interactive Brokers (Future)
- TWS API setup
- Account permissions

---

## 🎯 Success Criteria

Bot is considered successful if after 3 months:
- ✅ Win rate >45%
- ✅ Profitable (positive total return)
- ✅ Max drawdown <15%
- ✅ Learning loop shows improvement
- ✅ No catastrophic errors

---

## 📚 Resources

- [Binance API Docs](https://binance-docs.github.io/apidocs/)
- [TA-Lib Indicators](https://mrjbq7.github.io/ta-lib/)
- [Backtrader Framework](https://www.backtrader.com/)

---

*Last updated: 2026-02-03*
