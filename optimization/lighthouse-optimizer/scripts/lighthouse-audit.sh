#!/bin/bash
# Lighthouse Audit Script
# Runs comprehensive audits on both mobile and desktop

set -e

URL=$1
OUTPUT_DIR="${2:-./lighthouse-reports}"
THRESHOLD="${3:-95}"

if [ -z "$URL" ]; then
    echo "Usage: ./lighthouse-audit.sh <URL> [output-dir] [score-threshold]"
    echo "Example: ./lighthouse-audit.sh https://example.com ./reports 90"
    exit 1
fi

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo ""
echo "========================================"
echo "  Lighthouse Performance Audit"
echo "========================================"
echo ""
echo "URL: $URL"
echo "Output: $OUTPUT_DIR"
echo "Target Score: $THRESHOLD"
echo ""

mkdir -p "$OUTPUT_DIR"

# Check if lighthouse is installed
if ! command -v lighthouse &> /dev/null; then
    echo -e "${RED}Error: Lighthouse CLI not found${NC}"
    echo "Install with: npm install -g lighthouse"
    exit 1
fi

# Run Mobile Audit
echo "Running Mobile Audit..."
lighthouse "$URL" \
    --output=json \
    --output=html \
    --form-factor=mobile \
    --throttling-method=simulate \
    --quiet \
    --output-path="$OUTPUT_DIR/mobile" 2>/dev/null || true

# Run Desktop Audit
echo "Running Desktop Audit..."
lighthouse "$URL" \
    --output=json \
    --output=html \
    --form-factor=desktop \
    --throttling-method=simulate \
    --screenEmulation.disabled \
    --quiet \
    --output-path="$OUTPUT_DIR/desktop" 2>/dev/null || true

echo ""
echo "========================================"
echo "  RESULTS"
echo "========================================"

# Function to get score and color it
get_score() {
    local file=$1
    local category=$2
    local score=$(cat "$file" | jq -r ".categories.\"$category\".score * 100 | floor" 2>/dev/null || echo "N/A")
    echo "$score"
}

print_score() {
    local score=$1
    local threshold=$2

    if [ "$score" = "N/A" ]; then
        echo -e "${YELLOW}N/A${NC}"
    elif [ "$score" -ge 100 ]; then
        echo -e "${GREEN}100 ✓${NC}"
    elif [ "$score" -ge "$threshold" ]; then
        echo -e "${GREEN}$score${NC}"
    elif [ "$score" -ge 50 ]; then
        echo -e "${YELLOW}$score${NC}"
    else
        echo -e "${RED}$score${NC}"
    fi
}

# Mobile Scores
echo ""
echo "=== MOBILE SCORES ==="
if [ -f "$OUTPUT_DIR/mobile.json" ]; then
    PERF=$(get_score "$OUTPUT_DIR/mobile.json" "performance")
    ACC=$(get_score "$OUTPUT_DIR/mobile.json" "accessibility")
    BP=$(get_score "$OUTPUT_DIR/mobile.json" "best-practices")
    SEO=$(get_score "$OUTPUT_DIR/mobile.json" "seo")

    echo -n "Performance:    "; print_score "$PERF" "$THRESHOLD"
    echo -n "Accessibility:  "; print_score "$ACC" "$THRESHOLD"
    echo -n "Best Practices: "; print_score "$BP" "$THRESHOLD"
    echo -n "SEO:            "; print_score "$SEO" "$THRESHOLD"
else
    echo -e "${RED}Mobile report not found${NC}"
fi

# Desktop Scores
echo ""
echo "=== DESKTOP SCORES ==="
if [ -f "$OUTPUT_DIR/desktop.json" ]; then
    PERF=$(get_score "$OUTPUT_DIR/desktop.json" "performance")
    ACC=$(get_score "$OUTPUT_DIR/desktop.json" "accessibility")
    BP=$(get_score "$OUTPUT_DIR/desktop.json" "best-practices")
    SEO=$(get_score "$OUTPUT_DIR/desktop.json" "seo")

    echo -n "Performance:    "; print_score "$PERF" "$THRESHOLD"
    echo -n "Accessibility:  "; print_score "$ACC" "$THRESHOLD"
    echo -n "Best Practices: "; print_score "$BP" "$THRESHOLD"
    echo -n "SEO:            "; print_score "$SEO" "$THRESHOLD"
else
    echo -e "${RED}Desktop report not found${NC}"
fi

echo ""
echo "========================================"
echo "  HTML Reports saved to:"
echo "  - $OUTPUT_DIR/mobile.html"
echo "  - $OUTPUT_DIR/desktop.html"
echo "========================================"
echo ""

# Check if all scores meet threshold
ALL_PASS=true
for file in "$OUTPUT_DIR/mobile.json" "$OUTPUT_DIR/desktop.json"; do
    if [ -f "$file" ]; then
        for cat in "performance" "accessibility" "best-practices" "seo"; do
            score=$(get_score "$file" "$cat")
            if [ "$score" != "N/A" ] && [ "$score" -lt "$THRESHOLD" ]; then
                ALL_PASS=false
            fi
        done
    fi
done

if [ "$ALL_PASS" = true ]; then
    echo -e "${GREEN}All scores meet the threshold of $THRESHOLD!${NC}"
    exit 0
else
    echo -e "${YELLOW}Some scores are below the threshold of $THRESHOLD.${NC}"
    echo "Review the HTML reports for detailed recommendations."
    exit 1
fi
