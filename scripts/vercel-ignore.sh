#!/bin/bash
# Vercel Ignored Build Step: exit 0 = build overslaan, exit 1 = bouwen.
# Slaat alleen over als sinds de laatste geslaagde deploy uitsluitend
# agentstatus is gewijzigd. De site leest deze bestanden niet (zie docs).
# Bij elke twijfel wordt er gebouwd.
basis="$VERCEL_GIT_PREVIOUS_SHA"
[ "$VERCEL_GIT_COMMIT_REF" = "main" ] || exit 1
[ -n "$basis" ] || exit 1
git cat-file -e "$basis^{commit}" 2>/dev/null || git fetch -q --depth=1 origin "$basis" 2>/dev/null || exit 1
bestanden=$(git diff --no-renames --name-only "$basis" HEAD) || exit 1
[ -n "$bestanden" ] || exit 1
while IFS= read -r f; do
  case "$f" in
    automation/state.json|automation/indexed.json|automation/social-seen.json|automation/x-queue.json|seo/index-baseline.json) ;;
    *) echo "Bouwen vanwege: $f"; exit 1 ;;
  esac
done <<< "$bestanden"
echo "Alleen agentstatus gewijzigd, build overgeslagen."
exit 0
