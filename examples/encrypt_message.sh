#!/bin/bash
# Script pour chiffrer un message avec PGP
# Utilisation: ./encrypt_message.sh fichier.txt destinataire@example.com

echo "🔒 Chiffrement de message PGP"
echo "============================"

if [ $# -ne 2 ]; then
    echo "❌ Usage: $0 fichier_source.txt destinataire@example.com"
    exit 1
fi

FICHIER="$1"
DESTINATAIRE="$2"

if [ ! -f "$FICHIER" ]; then
    echo "❌ Le fichier '$FICHIER' n'existe pas"
    exit 1
fi

echo "ℹ️  Informations :"
echo "   Fichier source : $FICHIER"
echo "   Destinataire : $DESTINATAIRE"

# Vérifier si la clé du destinataire est disponible
echo "🔍 Vérification de la clé publique du destinataire..."
gpg --list-keys "$DESTINATAIRE" > /dev/null 2>&1

if [ $? -ne 0 ]; then
    echo "⚠️  Clé publique pour '$DESTINATAIRE' non trouvée !"
    echo "   Vous devez d'abord importer la clé publique du destinataire."
    echo ""
    echo "   Options :"
    echo "   1. Demander la clé publique au destinataire"
    echo "   2. Rechercher sur un serveur de clés :"
    echo "      gpg --keyserver hkps://keys.openpgp.org --search-keys \"$DESTINATAIRE\""
    echo "   3. Importer depuis un fichier :"
    echo "      gpg --import cle_publique.asc"
    exit 1
fi

echo "✅ Clé publique trouvée"
echo "🔒 Chiffrement en cours..."

gpg --encrypt --armor --recipient "$DESTINATAIRE" "$FICHIER"

if [ $? -eq 0 ]; then
    FICHIER_CHIFFRE="${FICHIER}.asc"
    echo "✅ Succès ! Fichier chiffré créé : $FICHIER_CHIFFRE"
    echo ""
    echo "📋 Résumé :"
    echo "   - Fichier original : $FICHIER (non modifié)"
    echo "   - Fichier chiffré : $FICHIER_CHIFFRE"
    echo "   - Destinataire : $DESTINATAIRE"
    echo ""
    echo "📤 Pour envoyer le message chiffré :"
    echo "   cat $FICHIER_CHIFFRE"
    echo "   ou"
    echo "   xclip -selection clipboard < $FICHIER_CHIFFRE  # Copier dans le presse-papier"
else
    echo "❌ Échec du chiffrement"
    exit 1
fi

echo ""
echo "💡 Conseil :"
echo "   Seul le destinataire pourra déchiffrer ce message"
echo "   avec sa clé privée et sa passphrase."
