# Bienvenue dans mon home lab Microsoft Intune

*Dans le cadre de ma reconversion vers l’informatique et la cybersécurité, j’ai créé NexaTech, une entreprise fictive me permettant de reproduire un environnement informatique professionnel.*

Ce Home Lab a pour objectif de mettre en pratique la gestion centralisée des postes de travail, l’administration des identités, le support informatique et la sécurisation des accès.

Mon environnement

| **Composant**              | **Technologies**     |
|----------------------------|----------------------|
| **Machine hôte**           | MacBook Pro M2       |
| **Virtualisation**         | Parallels Desktop    |
| **Système d'exploitation** | Windows 11 Pro ARM64 |
| **Gestion des appareils**  | Microsoft Intune     |
| **Gestion des identités**  | Microsoft entra ID   |

---
## Sommaire

### Partie 1 — Préparation et mise en service (Onboarding)

| **N°** | **Mission** | **Statut** |
|:---:|---|:---:|
| 01 | [Création d'un utilisateur et gestion des groupes Entra ID](#module-01) | 🟢 |
| 02 | [Enrôlement d'un poste Windows 11 et résolution d'un incident MDM](#module-02) | 🟢 |
| 03 | [Gestion des permissions utilisateur et des droits administrateur locaux](#module-03) | 🟢 |
| 04 | [Déploiement, attribution et dépannage des applications avec Intune](#module-04) | 🔴 |

### Partie 2 — Support utilisateur et résolution des incidents (Help Desk N1/N2)

| **N°** | **Mission** | **Statut** |
|:---:|---|:---:|
| 05 | [Réinitialisation de mot de passe, déblocage de compte et dépannage MFA](#module-05) | 🔴 |
| 06 | [Diagnostic et résolution des problèmes réseau (IP, DNS, DHCP)](#module-06) | 🔴 |
| 07 | [Dépannage d'Outlook et de Microsoft 365](#module-07) | 🔴 |
| 08 | [Gestion des dossiers partagés et des permissions NTFS](#module-08) |🔴 |
| 09 | [Configuration et dépannage d'une imprimante](#module-09) | 🔴 |
| 10 | [Diagnostic des problèmes de performances Windows](#module-10) | 🔴 |
| 11 | [Configuration et dépannage d'une connexion VPN](#module-11) | 🔴 |

### Partie 3 — Gestion du départ d'un employé (Offboarding)

| **N°** | **Mission** | **Statut** |
|:---:|---|:---:|
| 12 | [Désactivation du compte utilisateur, révocation des accès et retrait du poste](#module-12) | 🔴 |

---

---

<a name="module-01"></a>

## 01 — Création d'un utilisateur et gestion des groupes Entra ID

### Contexte

NexaTech accueille un nouvel employé, Thomas Martin,
au sein du service commercial.

En tant que technicien Help Desk, je suis chargé de créer
son compte professionnel et de l'intégrer au groupe
correspondant à son service.

### Objectifs

- Créer un compte utilisateur dans Microsoft Entra ID.
- Générer un mot de passe temporaire.
- Renseigner les informations professionnelles de l'employé.
- Créer un groupe de sécurité.
- Ajouter l'utilisateur au groupe de son service.

### Démonstration vidéo

[![Voir la démonstration]

https://github.com/user-attachments/assets/5f4fe1a0-2645-4ae0-a39a-464e142917e9

### Résultat

- Compte utilisateur créé avec succès.
- Mot de passe temporaire généré.
- Groupe de sécurité SG-Commercial créé.
- Thomas Martin ajouté au groupe de son service.

[↑ Retour au sommaire](#sommaire)
