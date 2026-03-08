#!/usr/bin/env bash
set -euo pipefail

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI is required" >&2
  exit 1
fi

if ! command -v node >/dev/null 2>&1; then
  echo "node is required" >&2
  exit 1
fi

REPO="${1:-}"
if [[ -z "$REPO" ]]; then
  echo "Usage: scripts/sync-labels.sh <owner/repo>" >&2
  exit 1
fi

node - <<'NODE' "$REPO"
const fs = require('fs');
const cp = require('child_process');
const path = require('path');
const repo = process.argv[2];
const file = path.join(process.cwd(), '.github', 'labels.yml');
const text = fs.readFileSync(file, 'utf8');
const items = [];
let current = null;
for (const raw of text.split(/\r?\n/)) {
  const line = raw.trimEnd();
  if (!line.trim()) continue;
  if (line.startsWith('- name:')) {
    if (current) items.push(current);
    current = { name: line.replace(/^- name:\s*/, '').replace(/^"|"$/g, '') };
  } else if (current && line.trimStart().startsWith('color:')) {
    current.color = line.split(':').slice(1).join(':').trim().replace(/^"|"$/g, '');
  } else if (current && line.trimStart().startsWith('description:')) {
    current.description = line.split(':').slice(1).join(':').trim().replace(/^"|"$/g, '');
  }
}
if (current) items.push(current);
for (const item of items) {
  try {
    cp.execFileSync('gh', ['label', 'edit', item.name, '--repo', repo, '--color', item.color, '--description', item.description], { stdio: 'inherit' });
  } catch {
    cp.execFileSync('gh', ['label', 'create', item.name, '--repo', repo, '--color', item.color, '--description', item.description], { stdio: 'inherit' });
  }
}
NODE

echo "Label sync complete for $REPO"
