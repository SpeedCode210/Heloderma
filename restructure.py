#!/usr/bin/env python3
"""Heloderma Sprint 1 / A1: move lib/ files into core/ + features/ and rewrite imports.
Run from the Flutter project root (the folder that contains pubspec.yaml):
    python3 restructure.py
Uses `git mv` so history is kept. Safe to re-run only on a clean tree.
"""
import os, re, subprocess, sys

PKG = "heloderma"
S = "features/{}/presentation/screens/"
MOVES = {
    "colors.dart":                "core/theme/colors.dart",
    "styles.dart":                "core/theme/styles.dart",
    "icons.dart":                 "core/constants/icons.dart",
    "widgets/textfield.dart":     "core/widgets/my_textfield.dart",
    "screens/main_screen.dart":   "core/router/main_screen.dart",
    "screens/folderspage.dart":   S.format("conditions") + "folders_page.dart",
    "screens/folder_screen.dart": S.format("conditions") + "folder_screen.dart",
    "screens/newfolder.dart":     S.format("conditions") + "new_folder.dart",
    "screens/addvisit.dart":      S.format("visits") + "add_visit.dart",
    "screens/adddocument.dart":   S.format("documents") + "add_document.dart",
    "screens/treatments.dart":    S.format("treatments") + "treatments_page.dart",
    "screens/addTreatment.dart":  S.format("treatments") + "add_treatment.dart",
    "screens/calandar.dart":      S.format("appointments") + "calendar_page.dart",
    "screens/addAppointment.dart":S.format("appointments") + "add_appointment.dart",
    "screens/homepage.dart":      S.format("summary") + "home_page.dart",
    "screens/summary_screen.dart":S.format("summary") + "summary_screen.dart",
    "screens/share_summary.dart": S.format("summary") + "share_summary.dart",
    "screens/profile.dart":       S.format("profile") + "profile_page.dart",
}
DELETE = ["data.dart"]  # dead code: nothing imports it (screens define their own classes)
EMPTY_DIRS = [
    "core/config", "core/database", "core/services", "core/utils", "l10n",
    "features/settings/logic", "features/settings/presentation/screens",
] + [f"features/{f}/{d}" for f in
     ["profile","conditions","visits","documents","treatments","appointments","summary"]
     for d in ["data/models","data/repositories","logic","presentation/widgets"]]

def git(*a): subprocess.run(["git", *a], check=True)

if not os.path.isdir("lib"): sys.exit("Run from the project root (lib/ not found)")
files = [os.path.join(d, f)[4:] for d, _, fs in os.walk("lib") for f in fs if f.endswith(".dart")]
new_of = lambda old: MOVES.get(old, old)

# 1) rewrite imports (computed against OLD locations), then 2) move
imp = re.compile(r"""^(\s*(?:import|export)\s+)(['"])([^'"]+)\2""", re.M)
for old in files:
    path = os.path.join("lib", old)
    src = open(path, encoding="utf-8").read()
    def fix(m):
        target = m.group(3)
        if target.startswith(f"package:{PKG}/"):
            tgt_old = target[len(f"package:{PKG}/"):]
        elif target.startswith(("package:", "dart:")):
            return m.group(0)
        else:  # relative
            tgt_old = os.path.normpath(os.path.join(os.path.dirname(old), target))
        return f"{m.group(1)}'package:{PKG}/{new_of(tgt_old)}'"
    out = imp.sub(fix, src)
    if out != src: open(path, "w", encoding="utf-8").write(out)

for old, new in MOVES.items():
    os.makedirs(os.path.dirname(os.path.join("lib", new)), exist_ok=True)
    git("mv", os.path.join("lib", old), os.path.join("lib", new))
for d in DELETE:
    if os.path.exists(os.path.join("lib", d)): git("rm", "-q", os.path.join("lib", d))
for d in EMPTY_DIRS:
    os.makedirs(os.path.join("lib", d), exist_ok=True)
    open(os.path.join("lib", d, ".gitkeep"), "a").close()
for d in ["lib/widgets", "lib/screens"]:
    try: os.rmdir(d)
    except OSError: pass
print("Done. Now run: flutter pub get && flutter analyze")
