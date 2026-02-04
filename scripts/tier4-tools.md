# Tier 4 Investment Research Tools

*Added: 2026-02-03*

---

## 1. SEC Edgar (Company Filings) 🔥 CRITICAL

### What It Does
- Read 10-K (annual reports)
- Read 10-Q (quarterly reports)
- Read 8-K (material events)
- FREE, no API key

### Quick Access

**Via Browser:**
```
https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=<TICKER>&type=10-K
```

**Examples:**
- INTC: https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=INTC&type=10-K
- BAC: https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=BAC&type=10-K
- GOOGL: https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=GOOGL&type=10-K

### What to Read

**10-K (Annual Report) - Most Important:**
- Item 1: Business overview
- Item 1A: Risk factors
- Item 7: MD&A (Management Discussion & Analysis)
- Item 8: Financial statements
- Item 9A: Controls and procedures

**10-Q (Quarterly):**
- Quick updates between annuals
- Check for changes in trends

**8-K (Breaking News):**
- Acquisitions, CEO changes, etc.

### How to Use
Ask me: "Get latest 10-K for INTC" and I'll fetch + summarize

---

## 2. Yahoo Finance API (Backup Data)

### What It Does
- Stock prices (real-time-ish)
- Historical data
- FREE, no key required

### Direct API Call

```bash
curl -s "https://query1.finance.yahoo.com/v8/finance/chart/INTC?interval=1d&range=1d"
```

### How to Use
Ask me: "Get Yahoo Finance data for BAC"

---

## 3. NewsAPI (News Aggregator) ⭐ HIGH PRIORITY

### Setup Required
1. Go to: https://newsapi.org/
2. Sign up (free tier: 100 requests/day)
3. Get API key
4. Give me the key to configure

### What You Get (Free Tier)
- 100 requests/day
- Top headlines
- Search by keyword
- Filter by source

### Example Searches
```
"Intel earnings"
"Bank of America upgrade"
"Bitcoin regulation"
"Federal Reserve rate"
```

### How to Use
After setup: "Search news for INTC earnings"

---

## 4. Alternative Data Sources

### Polygon.io (Real-time Market Data)
- Free tier: delayed data
- Paid: real-time
- Setup: https://polygon.io/
- Need API key

### TradingView (Charts & Technicals)
- Web-based, no API needed
- Use browser tool to access
- Great for technical analysis

### Binance API (Crypto Data)
- You already have Binance account
- Can get API key for free
- Better crypto data than CoinGecko

---

## 📋 Priority Setup Order

### Done ✅
- [x] FMP (stock fundamentals)
- [x] CoinGecko (crypto)
- [x] Brave Search (general research)
- [x] Twitter/bird (FinTwit monitoring)

### Next Steps

**High Priority:**
1. [ ] NewsAPI - Get API key
2. [ ] Start using SEC Edgar (no setup needed)
3. [ ] Binance API key (optional, for better crypto data)

**Medium Priority:**
4. [ ] Polygon.io (if need real-time data)
5. [ ] TradingView (use via browser)

---

## 🎯 Recommended Workflow

### Daily Research Routine

**Morning (5 min):**
1. Twitter: `./scripts/fintwit-monitor.sh`
2. FMP: Update portfolio prices
3. NewsAPI: Check stock-specific news

**Stock Research (30-60 min):**
1. FMP: Get fundamentals (P/E, ROE, margins)
2. SEC Edgar: Read latest 10-K
3. Twitter: Search stock mentions
4. NewsAPI: Recent news
5. Brave Search: Analyst ratings

**Weekly Review (15 min):**
1. Update tracker.md
2. Review portfolio vs S&P 500
3. Scan watchlist for opportunities

---

## 💡 Next Action

**For Miguel:**

Get NewsAPI key here: https://newsapi.org/register

Then give me the key and I'll configure it.

---

*Scripts location: `~/.openclaw/workspace/scripts/`*
