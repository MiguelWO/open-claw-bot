#!/bin/bash
# Yahoo Finance Helper - Backup stock data source

if [ -z "$1" ]; then
    echo "Usage: ./yahoo-finance.sh <TICKER>"
    echo "Example: ./yahoo-finance.sh AAPL"
    exit 1
fi

TICKER=$(echo "$1" | tr '[:lower:]' '[:upper:]')

echo "📊 Fetching Yahoo Finance data for $TICKER..."
echo ""

# Yahoo Finance API v8 (unofficial but works)
URL="https://query1.finance.yahoo.com/v8/finance/chart/${TICKER}?interval=1d&range=1d"

DATA=$(curl -s "$URL")

if echo "$DATA" | grep -q "error"; then
    echo "❌ Error fetching data"
    exit 1
fi

# Parse JSON (basic extraction)
PRICE=$(echo "$DATA" | grep -oP '"regularMarketPrice":\K[0-9.]+' | head -n 1)
PREV_CLOSE=$(echo "$DATA" | grep -oP '"previousClose":\K[0-9.]+' | head -n 1)
OPEN=$(echo "$DATA" | grep -oP '"regularMarketOpen":\K[0-9.]+' | head -n 1)
HIGH=$(echo "$DATA" | grep -oP '"regularMarketDayHigh":\K[0-9.]+' | head -n 1)
LOW=$(echo "$DATA" | grep -oP '"regularMarketDayLow":\K[0-9.]+' | head -n 1)
VOLUME=$(echo "$DATA" | grep -oP '"regularMarketVolume":\K[0-9]+' | head -n 1)

if [ -n "$PRICE" ]; then
    CHANGE=$(echo "$PRICE - $PREV_CLOSE" | bc)
    CHANGE_PCT=$(echo "scale=2; ($CHANGE / $PREV_CLOSE) * 100" | bc)
    
    echo "💰 Price: \$$PRICE"
    echo "📊 Change: \$$CHANGE ($CHANGE_PCT%)"
    echo "📈 Open: \$$OPEN"
    echo "🔼 High: \$$HIGH"
    echo "🔽 Low: \$$LOW"
    echo "📦 Volume: $VOLUME"
else
    echo "❌ Could not parse price data"
fi

echo ""
echo "🔗 Full data: https://finance.yahoo.com/quote/$TICKER"
