#!/bin/bash
# FinTwit Monitor - Track financial Twitter for investment signals

AUTH_TOKEN="fc6fc1defe8d6a2cd511550bbf063996e2ce8943"
CT0="2cffaac1becc6d75a46d98086e4578b7c0602c879a66d69d433ad9ece72b7ec05365fd48dcd7aaa1af3c8c408f7543e4b02d298e722764f574e170bc1704100f24fd4c4657134cd08f9a4d178df7d874"

# Key FinTwit accounts to monitor
ACCOUNTS=(
    "wallstreetwolv"
    "chamath"
    "elonmusk"
    "jimcramer"
    "ARKInvest"
    "GRDecter"
    "markets"
    "unusual_whales"
    "Fxhedgers"
    "DeItaone"
)

echo "📊 FinTwit Monitor - $(date)"
echo "================================"
echo ""

# Search for specific stocks you're tracking
TICKERS=("INTC" "BAC" "PEP" "BTC" "ETH" "GOOGL")

for ticker in "${TICKERS[@]}"; do
    echo "🔍 Searching \$$ticker..."
    bird search "\$$ticker" -n 5 --auth-token "$AUTH_TOKEN" --ct0 "$CT0" --plain 2>/dev/null | head -n 20
    echo ""
done

# Get latest from key accounts
echo "👥 Key Account Updates:"
echo "----------------------"
for account in "${ACCOUNTS[@]}"; do
    echo ""
    echo "📍 @$account:"
    bird user-tweets "@$account" -n 3 --auth-token "$AUTH_TOKEN" --ct0 "$CT0" --plain 2>/dev/null | head -n 15
done

echo ""
echo "✅ Monitor complete - $(date)"
