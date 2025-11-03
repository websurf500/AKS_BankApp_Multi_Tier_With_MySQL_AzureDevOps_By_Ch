cat > __cacert_entrypoint.sh <<'EOF'
#!/bin/sh
set -e

# debug: print a small header so you can see the container started
echo "=== ENTRYPOINT: starting app, SPRING_DATASOURCE_URL=${SPRING_DATASOURCE_URL:-<unset>} ==="

# Execute CMD (preserves signals)
exec "$@"
EOF

# ensure Unix line endings and make executable
dos2unix __cacert_entrypoint.sh 2>/dev/null || sed -i 's/\r$//' __cacert_entrypoint.sh
chmod +x __cacert_entrypoint.sh

# quick check
sed -n '1,20p' __cacert_entrypoint.sh

