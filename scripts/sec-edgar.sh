#!/bin/bash
# SEC Edgar Helper - Fetch company filings (10-K, 10-Q, 8-K)

if [ -z "$1" ]; then
    echo "Usage: ./sec-edgar.sh <TICKER> [filing-type]"
    echo "Example: ./sec-edgar.sh AAPL 10-K"
    echo "Filing types: 10-K (annual), 10-Q (quarterly), 8-K (material events)"
    exit 1
fi

TICKER=$(echo "$1" | tr '[:lower:]' '[:upper:]')
FILING_TYPE="${2:-10-K}"

echo "📄 Fetching SEC filings for $TICKER ($FILING_TYPE)..."
echo ""

# SEC Edgar API (free, no key required)
# First, get CIK number
CIK_URL="https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=${TICKER}&type=${FILING_TYPE}&dateb=&owner=exclude&count=10&search_text="

echo "🔍 Searching SEC Edgar..."
echo "URL: $CIK_URL"
echo ""

# Fetch recent filings
curl -s -A "Mozilla/5.0" "$CIK_URL" | \
    grep -o 'Archives/edgar/data/[0-9]*/[0-9]*-[0-9]*-[0-9]*.txt' | \
    head -n 5 | \
    while read -r path; do
        echo "📎 https://www.sec.gov/$path"
    done

echo ""
echo "✅ Use these URLs to read full filings"
echo ""
echo "💡 Quick view: https://www.sec.gov/cgi-bin/browse-edgar?action=getcompany&CIK=${TICKER}&type=${FILING_TYPE}"
