#!/bin/bash
# ~/.claude-code/commands/quick-feature.sh

FEATURE_DESC="$1"

if [ -z "$FEATURE_DESC" ]; then
    echo "Usage: claude-code quick-feature <description>"
    echo "Exemple: claude-code quick-feature 'système de notifications'"
    exit 1
fi

echo "🚀 Développement rapide : $FEATURE_DESC"
echo "========================================"

# 1. User Story
echo "📝 Création User Story..."
claude-code chat --agent product-owner "Crée une User Story complète pour : $FEATURE_DESC dans le projet Test_devflow"

# 2. Branche
BRANCH_NAME="feature/$(echo $FEATURE_DESC | tr ' ' '-' | tr '[:upper:]' '[:lower:]')"
git checkout -b "$BRANCH_NAME"
echo "📂 Branche créée : $BRANCH_NAME"

# 3. Choix développeur
echo "🤔 Quel agent pour cette feature ?"
echo "1) Backend (API/DB)"
echo "2) Frontend (UI/UX)" 
echo "3) Les deux"
read -p "Choix (1-3): " choice

case $choice in
    1)
        echo "⚡ Développement Backend..."
        claude-code chat --agent dev-backend "Développe la feature : $FEATURE_DESC"
        ;;
    2)
        echo "⚡ Développement Frontend..."
        claude-code chat --agent dev-frontend "Développe la feature : $FEATURE_DESC"
        ;;
    3)
        echo "⚡ Développement Backend..."
        claude-code chat --agent dev-backend "Développe la partie backend pour : $FEATURE_DESC"
        echo "⚡ Développement Frontend..."
        claude-code chat --agent dev-frontend "Développe la partie frontend pour : $FEATURE_DESC (utilise l'API créée précédemment)"
        ;;
    *)
        echo "❌ Choix invalide"
        exit 1
        ;;
esac

echo "✅ Développement terminé !"
echo "📂 Branche : $BRANCH_NAME"
echo "🔗 Pense à faire ta Pull Request !"