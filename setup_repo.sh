#!/usr/bin/env bash
# Prepara el repositorio web-club-gimnasia (tarea T02).
# Requisitos: git y GitHub CLI (gh) con la sesión iniciada (gh auth login).
# Uso: dentro de la carpeta que contiene este script, ejecutar:  bash setup_repo.sh
set -u
REPO="RobertBica/web-club-gimnasia"

# 1. Clonar y copiar los archivos
git clone "https://github.com/$REPO.git" repo || { echo "No se pudo clonar"; exit 1; }
cp README.md .gitignore repo/
mkdir -p repo/.github/ISSUE_TEMPLATE repo/server repo/client repo/db repo/docs
cp .github/ISSUE_TEMPLATE/incidencia.md repo/.github/ISSUE_TEMPLATE/
cp .github/pull_request_template.md repo/.github/
for d in server client db docs; do touch "repo/$d/.gitkeep"; done

# 2. Primer commit en main y creación de develop
cd repo
git checkout -B main
git add -A
git commit -m "T02: estructura inicial, README, plantillas de incidencia y pull request"
git push -u origin main
git checkout -B develop
git push -u origin develop

# 3. Etiquetas de gravedad y de validación
gh label create "crítica" --color B60205 --description "La web no funciona o no se puede validar el MVP" -R "$REPO" --force
gh label create "alta"    --color D93F0B --description "Una funcionalidad de un requisito no funciona" -R "$REPO" --force
gh label create "media"   --color FBCA04 --description "Defecto que no impide completar la tarea" -R "$REPO" --force
gh label create "baja"    --color 0E8A16 --description "Mejora menor" -R "$REPO" --force
gh label create "club"    --color 1D76DB --description "Detectada en una validación con el club" -R "$REPO" --force

# 4. Rama develop como predeterminada (los pull requests irán a develop)
gh repo edit "$REPO" --default-branch develop

# 5. Proteger main: pull request obligatorio con 1 aprobación
#    En repositorios privados con plan gratuito GitHub no permite esto (hace falta público o Pro).
gh api -X PUT "repos/$REPO/branches/main/protection" \
  -H "Accept: application/vnd.github+json" \
  --input - <<'JSON' || echo "AVISO: no se pudo proteger main (plan gratuito con repo privado). Hazlo a mano o haz el repo público."
{
  "required_status_checks": null,
  "enforce_admins": false,
  "required_pull_request_reviews": { "required_approving_review_count": 1 },
  "restrictions": null
}
JSON

echo "Listo. Falta invitar a Alba, Adrián y al profesor: Settings > Collaborators."
