#!/bin/bash
# AI Resume Maker Launcher

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Iniciando Creador de Currículums..."
echo ""

pkill -f "backend.main" 2>/dev/null

cd "$SCRIPT_DIR"
nohup python3 backend/main.py > /tmp/resume-maker.log 2>&1 &
PID=$!

echo -n "Esperando servidor"
for i in $(seq 1 10); do
    sleep 1
    echo -n "."
    if curl -s -o /dev/null http://localhost:8002/ 2>/dev/null; then
        echo " listo!"
        echo ""
        echo "✅ Abriendo en: http://localhost:8002"
        echo "   PID: $PID"
        echo ""
        powershell.exe start "http://localhost:8002" 2>/dev/null || true
        exit 0
    fi
done

echo ""
echo "❌ Error al iniciar. Revisa /tmp/resume-maker.log"
exit 1
