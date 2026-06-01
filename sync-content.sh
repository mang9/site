#!/bin/bash
# Synapse vault → Astro site 콘텐츠 동기화
# 사이트 디렉토리(synapse-site)에서 실행. vault는 형제 폴더로 가정.
set -euo pipefail

VAULT="${VAULT:-../my-team-vault}"
CONTENT="${CONTENT:-./src/content}"

mkdir -p "$CONTENT/gallery" "$CONTENT/insights" "$CONTENT/tools" "$CONTENT/analysis" "$CONTENT/proposals"

# 미션(00_missions)은 이미지 참조가 많아 직접 sync하지 않음.
# 대신 /analyze가 생성한 90_analysis 데이터가 'AI 분석' 탭에 표시됨.

# vault 공개 폴더 → 사이트 컬렉션 매핑
find "$VAULT/01_gallery/"        -name "*.md" -exec cp {} "$CONTENT/gallery/"   \; 2>/dev/null || true
find "$VAULT/02_skill_insight/"  -name "*.md" -exec cp {} "$CONTENT/insights/"  \; 2>/dev/null || true
find "$VAULT/90_analysis/weekly/" -name "*.md" -exec cp {} "$CONTENT/analysis/"  \; 2>/dev/null || true
find "$VAULT/91_proposals/"      -name "*.md" -exec cp {} "$CONTENT/proposals/" \; 2>/dev/null || true

echo "동기화 완료: $(find "$CONTENT" -name '*.md' | wc -l | tr -d ' ')개 파일"
