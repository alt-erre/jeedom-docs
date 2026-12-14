#!/usr/bin/env bash
# ------------------------------------------------------------------------------
# Synchronise les fichiers README.md, CHANGELOG_STABLE.md et CHANGELOG_BETA.md
# des plugins privés alt* vers le dépôt public jeedom-docs :
# - <plugin>/README.md           -> jeedom-docs/<plugin>/index.md
# - <plugin>/CHANGELOG_STABLE.md -> jeedom-docs/<plugin>/changelog.md (Stable)
# - <plugin>/CHANGELOG_BETA.md   -> jeedom-docs/<plugin>/changelog_beta.md (Beta)
# Note : <plugin>/CHANGELOG.md (verbeux/technique) reste strictement privé.
# ------------------------------------------------------------------------------
set -euo pipefail

DOCS_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
WORKSPACE_ROOT="$(cd "$DOCS_ROOT/.." && pwd)"

PLUGINS=(
  "altAirCast"
  "altAirMedia"
  "altArlo"
  "altBambuLab"
  "altCambridgeAudio"
  "altCellular"
  "altDenon"
  "altEducartable"
  "altGovee"
  "altHue"
  "altIos"
  "altJvcProjector"
  "altNetgear"
  "altNetGuard"
  "altNuki"
  "altPlaystation"
  "altPronote"
  "altRoborock"
  "altSamsungTv"
  "altSiemens"
  "altSocial"
  "altSonos"
  "altSportEasy"
  "altSwitch"
  "altSystemGuard"
  "altTesla"
  "altTransit"
  "altTvDashboard"
  "altTwinkly"
  "altTydom"
  "altXbox"
)

for plugin in "${PLUGINS[@]}"; do
  src_dir="$WORKSPACE_ROOT/$plugin"
  dst_dir="$DOCS_ROOT/$plugin"
  mkdir -p "$dst_dir"

  if [ -f "$src_dir/README.md" ]; then
    cp "$src_dir/README.md" "$dst_dir/index.md"
  fi
  if [ -f "$src_dir/CHANGELOG_STABLE.md" ]; then
    cp "$src_dir/CHANGELOG_STABLE.md" "$dst_dir/changelog.md"
  fi
  if [ -f "$src_dir/CHANGELOG_BETA.md" ]; then
    cp "$src_dir/CHANGELOG_BETA.md" "$dst_dir/changelog_beta.md"
  fi
  echo "Synchronisé : $plugin -> jeedom-docs/$plugin/{index.md,changelog.md,changelog_beta.md}"
done

# Génère également le manifeste public versions.json et met à jour les versions dans README.md
python3 - "$WORKSPACE_ROOT" "$DOCS_ROOT/versions.json" "$DOCS_ROOT/README.md" <<'PYEOF'
import json
import os
import re
import sys

workspace_root = sys.argv[1]
out_path = sys.argv[2]
readme_path = sys.argv[3]
plugins = [
    "altAirCast", "altAirMedia", "altArlo", "altBambuLab", "altCambridgeAudio", "altCellular",
    "altDenon", "altEducartable", "altGovee", "altHue", "altIos", "altJvcProjector",
    "altNetgear", "altNetGuard", "altNuki", "altPlaystation", "altPronote", "altRoborock",
    "altSamsungTv", "altSiemens", "altSocial", "altSonos", "altSportEasy", "altSwitch", "altSystemGuard", "altTesla", "altTransit", "altTvDashboard",
    "altTwinkly", "altTydom", "altXbox",
]
versions = {}
for p in plugins:
    ver_file = os.path.join(workspace_root, p, "VERSION")
    info_file = os.path.join(workspace_root, p, "plugin_info", "info.json")
    ver = ""
    if os.path.isfile(info_file):
        try:
            with open(info_file, "r", encoding="utf-8") as f:
                ver = str(json.load(f).get("pluginVersion", "")).strip()
        except Exception:
            pass
    if not ver and os.path.isfile(ver_file):
        with open(ver_file, "r", encoding="utf-8") as f:
            ver = f.read().strip()
    if ver:
        versions[p] = ver

with open(out_path, "w", encoding="utf-8") as f:
    json.dump(versions, f, indent=2, ensure_ascii=False)
    f.write("\n")
print(f"Généré : {out_path} ({len(versions)} plugins)")

if os.path.isfile(readme_path):
    with open(readme_path, "r", encoding="utf-8") as f:
        readme_text = f.read()

    updated = 0
    def replace_row(match):
        global updated
        prefix, plugin_id, mid, old_ver, between, old_canal, suffix = match.groups()
        new_ver = versions.get(plugin_id)
        if not new_ver:
            return match.group(0)
        new_canal = "Beta" if "-beta" in new_ver else "Stable"
        if old_ver != new_ver or old_canal != new_canal:
            updated += 1
        return f"{prefix}`{plugin_id}`{mid}`{new_ver}`{between}`{new_canal}`{suffix}"

    pattern = re.compile(
        r"^(\|\s*\*\*[^|]+\*\*\s*\|\s*)`([^`]+)`(\s*\|\s*[^|]+\|\s*)`([^`]+)`(\s*\|\s*)`([^`]+)`(\s*\|.*)$",
        re.MULTILINE,
    )
    new_readme = pattern.sub(replace_row, readme_text)
    if new_readme != readme_text:
        with open(readme_path, "w", encoding="utf-8") as f:
            f.write(new_readme)
        print(f"Mis à jour : {readme_path} ({updated} ligne(s) actualisée(s))")
    else:
        print(f"À jour : {readme_path}")
PYEOF
