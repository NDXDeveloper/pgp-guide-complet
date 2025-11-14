# Guide Complet de PGP/GPG : Sécurité des Communications Chiffrées

## Table des matières
- [1. Introduction à PGP/GPG](#1-introduction-%C3%A0-pgpgpg)
- [2. Installation et Configuration de Base](#2-installation-et-configuration-de-base)
- [3. Génération d'une Paire de Clés Sécurisée](#3-g%C3%A9n%C3%A9ration-dune-paire-de-cl%C3%A9s-s%C3%A9curis%C3%A9e)
- [4. Chiffrement de Messages](#4-chiffrement-de-messages)
- [5. Déchiffrement de Messages](#5-d%C3%A9chiffrement-de-messages)
- [6. Signature Numérique](#6-signature-num%C3%A9rique)
- [7. Vérification de Signatures](#7-v%C3%A9rification-de-signatures)
- [8. Gestion des Clés (Import/Export)](#8-gestion-des-cl%C3%A9s-importexport)
- [9. Certificat de Révocation](#9-certificat-de-r%C3%A9vocation)
- [10. Transfert de Clés entre Machines](#10-transfert-de-cl%C3%A9s-entre-machines)
- [11. Bonnes Pratiques et Sécurité](#11-bonnes-pratiques-et-s%C3%A9curit%C3%A9)
- [12. FAQ et Dépannage](#12-faq-et-d%C3%A9pannage)

---

## 1. Introduction à PGP/GPG

**PGP** (Pretty Good Privacy) est un protocole de chiffrement et de signature numérique qui permet de sécuriser les communications. **GnuPG** (GPG) est l'implémentation libre et open-source la plus utilisée de ce protocole.

### Concepts clés :
- **Chiffrement asymétrique** : Utilise une paire de clés (publique/privée)
- **Clé publique** : Partagée avec vos contacts pour qu'ils puissent vous chiffrer des messages
- **Clé privée** : Gardée secrète, utilisée pour déchiffrer les messages et signer
- **Signature numérique** : Permet de prouver l'authenticité et l'intégrité d'un message

### Pourquoi utiliser PGP ?
- ✅ Confidentialité des communications
- ✅ Authentification de l'expéditeur
- ✅ Intégrité des messages (détection des modifications)
- ✅ Non-répudiation (impossibilité de nier l'envoi)

---

## 2. Installation et Configuration de Base

### Vérification de l'installation
La plupart des distributions Linux incluent GnuPG par défaut. Vérifiez :

```bash
gpg --version
```

Exemple de sortie :
```
gpg (GnuPG) 2.2.27
libgcrypt 1.8.8
Copyright (C) 2021 Free Software Foundation, Inc.
```

### Installation si nécessaire
```bash
# Pour Debian/Ubuntu/Kubuntu
sudo apt update
sudo apt install gnupg

# Pour Fedora/RHEL
sudo dnf install gnupg

# Pour Arch Linux
sudo pacman -S gnupg
```

### Configuration initiale
GnuPG crée automatiquement un répertoire de configuration lors de la première utilisation :
```bash
mkdir -p ~/.gnupg
chmod 700 ~/.gnupg
```

---

## 3. Génération d'une Paire de Clés Sécurisée

### Commande principale
```bash
gpg --full-generate-key
```

### Étapes détaillées :

#### 1. Choix du type de clé
```
Please select what kind of key you want:
   (1) RSA and RSA (default)
   (2) DSA and Elgamal
   (3) DSA (sign only)
   (4) RSA (sign only)
Your selection? 1
```
➡️ **Choisissez l'option 1 (RSA et RSA)** pour une clé polyvalente.

#### 2. Taille de la clé
```
RSA keys may be between 1024 and 4096 bits long.
What keysize do you want? (3072) 4096
```
➡️ **4096 bits** pour une sécurité maximale (recommandé).

#### 3. Durée de validité
```
Key is valid for? (0) 1y
```
➡️ Options :
- `0` : Illimitée (nécessite un certificat de révocation)
- `1y` : 1 an
- `2y` : 2 ans
- `6m` : 6 mois

#### 4. Informations personnelles
```
Real name: Votre Nom Complet
Email address: votre.email@example.com
Comment: Clé principale 2025
```
➡️ Ces informations sont publiques et servent à identifier votre clé.

#### 5. Confirmation
```
You selected this USER-ID:
    "Votre Nom Complet (Clé principale 2025) <votre.email@example.com>"

Change (N)ame, (C)omment, (E)mail or (O)kay/(Q)uit? O
```
➡️ Tapez `O` pour confirmer.

#### 6. Mot de passe (passphrase)
```
Enter passphrase: **********
Repeat passphrase: **********
```
➡️ **Choisissez un mot de passe fort** (12+ caractères, majuscules, chiffres, symboles).

### Vérification des clés générées
```bash
# Lister les clés publiques
gpg --list-keys

# Lister les clés privées
gpg --list-secret-keys
```

Exemple de sortie :
```
pub   rsa4096 2025-04-17 [SC] [expires: 2026-04-17]
      ABCD1234EFGH5678IJKL9012MNOP3456QRST7890
uid           [ultimate] Votre Nom Complet (Clé principale 2025) <votre.email@example.com>
sub   rsa4096 2025-04-17 [E] [expires: 2026-04-17]
```

---

## 4. Chiffrement de Messages

### Chiffrer pour soi-même
```bash
# Créer un fichier à chiffrer
echo "Ceci est un message confidentiel." > message.txt

# Chiffrer avec votre clé publique
gpg --encrypt --armor --recipient votre.email@example.com message.txt
```
➡️ Crée `message.txt.asc` (fichier chiffré en ASCII).

### Chiffrer pour un contact
```bash
# Importer la clé publique du contact (si nécessaire)
gpg --import cle_publique_contact.asc

# Chiffrer pour le contact
gpg --encrypt --armor --recipient contact@example.com message.txt
```

### Chiffrer et signer simultanément
```bash
gpg --encrypt --sign --armor --recipient contact@example.com message.txt
```
➡️ Le message est chiffré **ET** signé avec votre clé privée.

### Options importantes :
- `--encrypt` : Mode chiffrement
- `--armor` : Sortie en ASCII (lisible et transférable facilement)
- `--recipient` : Spécifier le destinataire par email ou ID de clé
- `--sign` : Ajouter une signature numérique

---

## 5. Déchiffrement de Messages

### Déchiffrer un message
```bash
# Afficher le contenu déchiffré dans le terminal
gpg --decrypt message_chiffre.asc

# Déchiffrer vers un fichier
gpg --output message_dechiffre.txt --decrypt message_chiffre.asc
```

### Processus :
1. GPG identifie que le message est pour vous
2. Demande votre passphrase (mot de passe de la clé privée)
3. Déchiffre le message et affiche le résultat

### Si le message est signé
Lors du déchiffrement, GPG vérifie automatiquement la signature :
```
gpg: Signature made Mon Apr 17 20:30:45 2025 CEST
gpg:                using RSA key ABCD1234EFGH5678IJKL9012MNOP3456QRST7890
gpg: Good signature from "Expéditeur <expediteur@example.com>" [ultimate]
```

---

## 6. Signature Numérique

### Signature claire (clearsign)
Le message reste lisible avec la signature intégrée :
```bash
gpg --clearsign message.txt
```
➡️ Crée `message.txt.asc` avec le message en clair + signature.

### Signature détachée
La signature est dans un fichier séparé :
```bash
gpg --detach-sign message.txt
```
➡️ Crée `message.txt.sig` (fichier de signature uniquement).

### Signature binaire
Pour les fichiers non-texte :
```bash
gpg --sign document.pdf
```
➡️ Crée `document.pdf.gpg` (fichier signé et compressé).

### Options de signature :
- `--clearsign` : Message lisible + signature intégrée
- `--detach-sign` : Signature dans un fichier séparé
- `--sign` : Signature binaire (fichier compressé)
- `--local-user` : Spécifier une clé spécifique pour signer

---

## 7. Vérification de Signatures

### Vérifier une signature claire
```bash
gpg --verify message.txt.asc
```

### Vérifier une signature détachée
```bash
gpg --verify message.txt.sig message.txt
```

### Résultats possibles :
✅ **Good signature** : Signature valide, message intact
⚠️ **BAD signature** : Message modifié ou signature invalide
❓ **Unknown signer** : Clé publique de l'expéditeur non importée

### Importer une clé publique pour vérification
```bash
gpg --import cle_publique_expediteur.asc
```

---

## 8. Gestion des Clés (Import/Export)

### Exporter votre clé publique
```bash
gpg --armor --export votre.email@example.com > ma_cle_publique.asc
```
➡️ Fichier ASCII lisible, à partager avec vos contacts.

### Exporter votre clé privée (⚠️ ATTENTION)
```bash
gpg --armor --export-secret-keys votre.email@example.com > ma_cle_privee.asc
```
➡️ **NE JAMAIS PARTAGER CE FICHIER** - extrêmement sensible !

### Importer des clés
```bash
# Importer une clé publique
gpg --import cle_publique_contact.asc

# Importer une clé privée (pour changement de machine)
gpg --import ma_cle_privee.asc
```

### Lister les clés
```bash
# Clés publiques
gpg --list-keys

# Clés privées
gpg --list-secret-keys

# Clés avec fingerprints détaillés
gpg --list-keys --with-fingerprint
```

### Supprimer une clé
```bash
# Supprimer une clé publique
gpg --delete-key contact@example.com

# Supprimer une clé privée (d'abord supprimer la publique)
gpg --delete-secret-key votre.email@example.com
```

---

## 9. Certificat de Révocation

### Qu'est-ce que c'est ?
Un certificat de révocation permet d'**invalider** votre clé publique en cas de :
- Perte de la clé privée
- Vol de la clé privée
- Oubli de la passphrase
- Compromission de la sécurité

### Génération du certificat
```bash
gpg --output certificat_revocation.asc --gen-revoke votre.email@example.com
```

### Étapes de génération :
1. Choisir la raison : 
   - `0` = Clé compromise
   - `1` = Clé remplacée
   - `2` = Période d'utilisation dépassée
   - `3` = Autre raison
2. Ajouter un commentaire facultatif
3. Entrer votre passphrase

### Stockage sécurisé
```bash
# Stocker hors ligne
cp certificat_revocation.asc /chemin/vers/cle_usb_securisee/

# Permissions restrictives
chmod 600 certificat_revocation.asc
```
➡️ **NE JAMAIS PUBLIER** ce certificat tant que ce n'est pas nécessaire.

### Utilisation en cas de besoin
```bash
# Importer le certificat
gpg --import certificat_revocation.asc

# Publier sur les serveurs de clés
gpg --send-keys votre.email@example.com
```

---

## 10. Transfert de Clés entre Machines

### Export depuis l'ancienne machine
```bash
# Exporter clé publique
gpg --armor --export votre.email@example.com > pub.asc

# Exporter clé privée (⚠️ sécuriser le transfert)
gpg --armor --export-secret-keys votre.email@example.com > priv.asc
```

### Import sur la nouvelle machine
```bash
# Installer GnuPG si nécessaire
sudo apt install gnupg

# Importer les clés
gpg --import pub.asc
gpg --import priv.asc

# Vérifier l'import
gpg --list-keys
gpg --list-secret-keys
```

### Méthodes de transfert sécurisées :
- **Clé USB chiffrée** (recommandé)
- **SSH sécurisé** : `scp priv.asc utilisateur@nouvelle_machine:/chemin/`
- **Stockage chiffré** : Cloud avec chiffrement local préalable

### Bonnes pratiques :
1. Supprimer les fichiers de clés après transfert
2. Vérifier les permissions : `chmod 600 *.asc`
3. Tester le déchiffrement avant de supprimer l'ancienne machine

---

## 11. Bonnes Pratiques et Sécurité

### Sécurité des clés privées :
- 🔒 **Jamais** partager votre clé privée
- 🔐 Utiliser une passphrase **très forte** (16+ caractères)
- 💾 Stocker les sauvegardes sur supports **hors ligne**
- 🔄 Renouveler les clés régulièrement (1-2 ans)

### Gestion des passphrases :
- 📝 Utiliser un gestionnaire de mots de passe sécurisé
- 🔄 Changer régulièrement les passphrases
- ❌ Éviter les passphrases basées sur des informations personnelles

### Sécurité opérationnelle :
- 🖥️ Verrouiller l'écran quand vous quittez votre poste
- 🌐 Vérifier les fingerprints avant d'importer des clés
- 💻 Utiliser un système d'exploitation à jour
- 📁 Chiffrer le disque dur avec LUKS/FileVault

### Serveurs de clés :
```bash
# Rechercher une clé sur un serveur
gpg --keyserver hkps://keys.openpgp.org --search-keys nom@example.com

# Envoyer votre clé publique
gpg --keyserver hkps://keys.openpgp.org --send-keys votre.email@example.com

# Récupérer une clé
gpg --keyserver hkps://keys.openpgp.org --recv-keys ABCD1234EFGH5678
```

---

## 12. FAQ et Dépannage

### Problèmes courants :

#### ❓ "gpg: decryption failed: No secret key"
- **Cause** : Clé privée manquante ou non importée
- **Solution** : Importer votre clé privée avec `gpg --import ma_cle_privee.asc`

#### ❓ "gpg: bad signature"
- **Cause** : Message modifié après signature ou clé publique incorrecte
- **Solution** : Vérifier l'intégrité du fichier et importer la bonne clé publique

#### ❓ Clé non trouvée lors du chiffrement
- **Cause** : L'email ou ID de clé ne correspond pas
- **Solution** : Vérifier avec `gpg --list-keys` et utiliser le bon identifiant

### Commandes utiles pour le dépannage :
```bash
# Vérifier les permissions de ~/.gnupg
ls -la ~/.gnupg

# Afficher les détails d'une clé
gpg --list-keys --with-subkey-fingerprint

# Vérifier la validité d'une clé
gpg --check-sigs votre.email@example.com

# Rafraîchir les clés depuis les serveurs
gpg --refresh-keys
```

### Ressources complémentaires :
- Documentation officielle : https://gnupg.org/documentation/
- Guide de sécurité : https://openpgp.org/
- Serveur de clés : https://keys.openpgp.org/
- Forum d'entraide : https://superuser.com/questions/tagged/gpg

---

**Auteur :** Nicolas Deoux (NDXDev@gmail.com)  
**LinkedIn :** [Nicolas Deoux](https://www.linkedin.com/in/nicolas-deoux-ab295980/)  



