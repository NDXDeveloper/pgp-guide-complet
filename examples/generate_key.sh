#!/bin/bash
# Script pour générer une clé PGP sécurisée
# Utilisation: ./generate_key.sh "Votre Nom" "NDXDev@gmail.com"

echo "🚀 Génération d'une paire de clés PGP sécurisée"
echo "============================================="

if [ $# -ne 2 ]; then
    echo "❌ Usage: $0 \"Votre Nom Complet\" \"email@example.com\""
    exit 1
fi

NOM="$1"
EMAIL="$2"

echo "ℹ️  Informations de la clé :"
echo "   Nom : $NOM"
echo "   Email : $EMAIL"
echo "   Taille : 4096 bits"
echo "   Durée : 1 an"

read -p "❓ Confirmer la création de la clé ? (o/n) " -n 1 -r
echo

if [[ ! $REPLY =~ ^[OoYy]$ ]]; then
    echo "❌ Annulé par l'utilisateur"
    exit 1
fi

echo "🔑 Génération de la clé en cours..."
echo "   Veuillez suivre les instructions et entrer une passphrase forte."

gpg --full-generate-key <<EOF
1
4096
1y
$NOM
$EMAIL
Clé principale $(date +%Y)
o
EOF

echo "✅ Clé générée avec succès !"
echo "📊 Vérification :"
gpg --list-keys "$EMAIL"

echo ""
echo "💡 Prochaines étapes :"
echo "1. Exportez votre clé publique :"
echo "   gpg --armor --export \"$EMAIL\" > ma_cle_publique.asc"
echo "2. Générez un certificat de révocation :"
echo "   gpg --output revoke.asc --gen-revoke \"$EMAIL\""
echo "3. Sauvegardez ces fichiers en lieu sûr !"
