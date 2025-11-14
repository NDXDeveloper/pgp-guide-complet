#!/bin/bash
# Script pour signer et vérifier des fichiers avec PGP
# Utilisation: ./sign_verify.sh fichier.txt [--verify]

echo "✍️  Signature et vérification PGP"
echo "================================"

if [ $# -lt 1 ] || [ $# -gt 2 ]; then
    echo "❌ Usage: $0 fichier.txt [--verify]"
    exit 1
fi

FICHIER="$1"
MODE_VERIFICATION=false

if [ "$2" = "--verify" ]; then
    MODE_VERIFICATION=true
fi

if [ ! -f "$FICHIER" ]; then
    echo "❌ Le fichier '$FICHIER' n'existe pas"
    exit 1
fi

if $MODE_VERIFICATION; then
    echo "🔍 Mode : Vérification de signature"
    echo "   Fichier à vérifier : $FICHIER"
    
    # Vérifier le type de fichier
    if [[ "$FICHIER" == *.asc ]]; then
        echo "   Signature intégrée détectée"
        echo "✅ Vérification en cours..."
        gpg --verify "$FICHIER"
    elif [[ "$FICHIER" == *.sig ]]; then
        echo "   Signature détachée détectée"
        # Trouver le fichier original
        FICHIER_ORIGINAL="${FICHIER%.sig}"
        if [ -f "$FICHIER_ORIGINAL" ]; then
            echo "✅ Vérification en cours..."
            gpg --verify "$FICHIER" "$FICHIER_ORIGINAL"
        else
            echo "❌ Fichier original '$FICHIER_ORIGINAL' non trouvé"
            echo "   Placez le fichier original dans le même dossier"
            exit 1
        fi
    else
        echo "❌ Format de fichier non supporté pour la vérification"
        echo "   Extensions attendues : .asc (signature intégrée) ou .sig (signature détachée)"
        exit 1
    fi
else
    echo "✍️  Mode : Signature de fichier"
    echo "   Fichier à signer : $FICHIER"
    
    read -p "❓ Type de signature ? (1=Clearsign, 2=Détachée) [1] " TYPE_SIGNATURE
    TYPE_SIGNATURE=${TYPE_SIGNATURE:-1}
    
    if [ "$TYPE_SIGNATURE" = "1" ]; then
        echo "📝 Signature claire (clearsign) - le message reste lisible"
        gpg --clearsign "$FICHIER"
        if [ $? -eq 0 ]; then
            echo "✅ Signature réussie ! Fichier créé : ${FICHIER}.asc"
        fi
    elif [ "$TYPE_SIGNATURE" = "2" ]; then
        echo "📎 Signature détachée - fichier séparé"
        gpg --detach-sign "$FICHIER"
        if [ $? -eq 0 ]; then
            echo "✅ Signature réussie ! Fichier créé : ${FICHIER}.sig"
        fi
    else
        echo "❌ Choix invalide"
        exit 1
    fi
    
    echo ""
    echo "💡 Conseils :"
    echo "   - Pour la signature claire : le destinataire peut lire directement le contenu"
    echo "   - Pour la signature détachée : envoyez le fichier original + le fichier .sig"
    echo "   - Votre clé publique doit être disponible pour la vérification"
fi

echo ""
echo "📧 Contact pour questions : NDXDev@gmail.com"
