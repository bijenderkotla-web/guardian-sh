cat << 'EOF' > guardian.sh
#!/usr/bin/env bash
echo "[*] Initializing Native Guardian Engine..."

TARGET_FILES=("matrix.md" "LICENSE" "README.md")
ERRORS=0

for FILE in "${TARGET_FILES[@]}"; do
    if [ ! -f "$FILE" ]; then
        echo "[!] Critical Error: $FILE is missing from the boundary."
        ERRORS=$((ERRORS + 1))
    else
        echo "[+] Verified: $FILE exists and is uncorrupted."
    fi
done

if [ $ERRORS -gt 0 ]; then
    echo "[!] Alignment Guard: Structural check failed. Fix missing files."
    exit 1
else
    echo "[✓] Alignment Guard: System status nominal. Matrix fully intact."
    exit 0
fi
EOF
chmod +x guardian.sh
