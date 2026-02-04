# Twitter (FinTwit) Helper Scripts

## Quick Commands

All commands need credentials (handled automatically in scripts):

```bash
AUTH="--auth-token fc6fc1defe8d6a2cd511550bbf063996e2ce8943 --ct0 2cffaac1becc6d75a46d98086e4578b7c0602c879a66d69d433ad9ece72b7ec05365fd48dcd7aaa1af3c8c408f7543e4b02d298e722764f574e170bc1704100f24fd4c4657134cd08f9a4d178df7d874"
```

### Search for Stock Mentions

```bash
# Search $INTC mentions
bird search "\$INTC" -n 10 $AUTH

# Search BTC news
bird search "BTC OR Bitcoin" -n 20 $AUTH

# Search from specific user
bird search "from:chamath INTC" $AUTH
```

### Monitor Key Accounts

```bash
# Latest from Cathie Wood (ARK Invest)
bird user-tweets @ARKInvest -n 10 $AUTH

# Latest from Elon
bird user-tweets @elonmusk -n 5 $AUTH

# Unusual Whales (options flow)
bird user-tweets @unusual_whales -n 10 $AUTH
```

### Your Feed

```bash
# Home timeline
bird home -n 20 $AUTH

# Following only
bird home --following -n 20 $AUTH

# Mentions of you
bird mentions $AUTH
```

### News & Trending

```bash
# Trending topics
bird trending $AUTH

# AI-curated news
bird news --ai-only -n 10 $AUTH

# Financial news
bird search "stocks OR market OR fed" -n 10 $AUTH
```

## Automated Monitor Script

Run the FinTwit monitor:

```bash
./scripts/fintwit-monitor.sh
```

This checks:
- Mentions of your portfolio stocks (INTC, BAC, PEP, BTC, ETH)
- Latest from key FinTwit accounts
- Market sentiment

## Key FinTwit Accounts

| Account | Focus | Why Follow |
|---------|-------|------------|
| @wallstreetwolv | General market | Sentiment, memes |
| @chamath | Tech, VC | Macro, tech trends |
| @ARKInvest | Disruptive tech | Innovation plays |
| @unusual_whales | Options flow | Smart money moves |
| @Fxhedgers | Breaking news | Fast market-moving news |
| @DeItaone | Breaking news | Bloomberg terminal feed |
| @GRDecter | Energy/Commodities | Sector-specific |
| @markets | Bloomberg | Official Bloomberg |
| @jimcramer | CNBC | Contrarian indicator 😂 |

## Use Cases

### Daily Morning Check
```bash
bird search "\$INTC OR \$BAC OR \$PEP" -n 10 $AUTH
```

### Breaking News Alert
```bash
bird search "BREAKING OR ALERT" -n 5 $AUTH
```

### Earnings Season
```bash
bird search "earnings beat OR earnings miss" -n 10 $AUTH
```

### Sentiment Analysis
Count bullish vs bearish mentions:
```bash
bird search "\$INTC bullish" -n 20 $AUTH | wc -l
bird search "\$INTC bearish" -n 20 $AUTH | wc -l
```

---

*Update this as you discover useful accounts/searches*
