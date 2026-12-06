<div align="center">

<img src="assets/nexatech-banner.svg" alt="NexaTech — Home Lab Microsoft Intune & Entra ID" width="100%">

<br>

![Windows 11](https://img.shields.io/badge/Windows%2011%20Pro-ARM64-0078D4?style=for-the-badge&labelColor=0B2545)
![Intune](https://img.shields.io/badge/Microsoft-Intune-4CC2FF?style=for-the-badge&labelColor=0B2545)
![Entra ID](https://img.shields.io/badge/Microsoft-Entra%20ID-7CF5C4?style=for-the-badge&labelColor=0B2545)
![Parallels](https://img.shields.io/badge/Parallels-Desktop-E63946?style=for-the-badge&labelColor=0B2545)

**Progression du lab**

`▰▰▰▱▱▱▱▱▱▱▱▱` **3 / 12 missions** · 25 %

</div>

---

## 🌱 Bienvenue dans mon home lab Microsoft Intune

> *Dans le cadre de ma reconversion vers l'informatique et la cybersécurité, j'ai créé **NexaTech**, une entreprise fictive qui me permet de reproduire un environnement informatique professionnel.*

Ce home lab me sert à mettre en pratique, de A à Z, le quotidien d'un technicien :

<table>
<tr>
<td align="center" width="25%">🖥️<br><b>Gestion des postes</b><br><sub>centralisée avec Intune</sub></td>
<td align="center" width="25%">🪪<br><b>Identités</b><br><sub>comptes et groupes Entra ID</sub></td>
<td align="center" width="25%">🛠️<br><b>Support</b><br><sub>diagnostic et résolution N1/N2</sub></td>
<td align="center" width="25%">🔐<br><b>Sécurisation</b><br><sub>des accès et des droits</sub></td>
</tr>
</table>

### 🧪 Mon environnement

| Composant | Technologie |
|---|---|
| 💻 **Machine hôte** | MacBook Pro M2 |
| 📦 **Virtualisation** | Parallels Desktop |
| 🪟 **Système d'exploitation** | Windows 11 Pro ARM64 |
| 📱 **Gestion des appareils** | Microsoft Intune |
| 🪪 **Gestion des identités** | Microsoft Entra ID |

### 🔄 Le cycle de vie d'un employé chez NexaTech

```mermaid
flowchart LR
    A(["🧑‍💼 Arrivée<br/>Onboarding"]) --> B(["🛠️ Vie du poste<br/>Help Desk N1/N2"]) --> C(["🚪 Départ<br/>Offboarding"])
    classDef phase fill:#0B2545,stroke:#4CC2FF,color:#ffffff,stroke-width:2px;
    class A,B,C phase;
```

---

<a name="sommaire"></a>

## 🗺️ Sommaire

<sub>✅ Terminée · 🚧 En cours · ⏳ À venir</sub>

### Partie 1 — Préparation et mise en service *(Onboarding)*

| N° | Mission | Statut |
|:---:|---|:---:|
| `01` | [Création d'un utilisateur et gestion des groupes Entra ID](#module-01) | ✅ |
| `02` | [Enrôlement d'un poste Windows 11 et résolution d'un incident MDM](#module-02) | ✅ |
| `03` | [Gestion des permissions utilisateur et des droits administrateur locaux](#module-03) | ✅ |
| `04` | [Déploiement, attribution et dépannage des applications avec Intune](#module-04) | ⏳ |

### Partie 2 — Support utilisateur et résolution d'incidents *(Help Desk N1/N2)*

| N° | Mission | Statut |
|:---:|---|:---:|
| `05` | [Réinitialisation de mot de passe, déblocage de compte et dépannage MFA](#module-05) | ⏳ |
| `06` | [Diagnostic et résolution des problèmes réseau (IP, DNS, DHCP)](#module-06) | ⏳ |
| `07` | [Dépannage d'Outlook et de Microsoft 365](#module-07) | ⏳ |
| `08` | [Gestion des dossiers partagés et des permissions NTFS](#module-08) | ⏳ |
| `09` | [Configuration et dépannage d'une imprimante](#module-09) | ⏳ |
| `10` | [Diagnostic des problèmes de performances Windows](#module-10) | ⏳ |
| `11` | [Configuration et dépannage d'une connexion VPN](#module-11) | ⏳ |

### Partie 3 — Départ d'un employé *(Offboarding)*

| N° | Mission | Statut |
|:---:|---|:---:|
| `12` | [Désactivation du compte, révocation des accès et retrait du poste](#module-12) | ⏳ |

---

<a name="module-01"></a>

## `01` · Création d'un utilisateur et gestion des groupes Entra ID

| 🎫 Ticket | 📂 Catégorie | ⚡ Priorité | 📍 Statut |
|:---:|:---:|:---:|:---:|
| `REQ-0001` | Gestion des identités | Normale | ✅ Résolu |

> [!NOTE]
> **Contexte** — NexaTech accueille un nouvel employé, **Thomas Martin**, au sein du service commercial.
> En tant que technicien Help Desk, je suis chargé de créer son compte professionnel et de l'intégrer au groupe correspondant à son service.

### 🎯 Objectifs

- [x] Créer un compte utilisateur dans Microsoft Entra ID
- [x] Générer un mot de passe temporaire
- [x] Renseigner les informations professionnelles de l'employé
- [x] Créer un groupe de sécurité
- [x] Ajouter l'utilisateur au groupe de son service

### 🎬 Démonstration vidéo

https://github.com/user-attachments/assets/5f4fe1a0-2645-4ae0-a39a-464e142917e9

### ✅ Résultat

> [!TIP]
> - Compte utilisateur **Thomas Martin** créé avec succès
> - Mot de passe temporaire généré (changement imposé à la première connexion)
> - Groupe de sécurité **`SG-Commercial`** créé
> - Thomas Martin ajouté au groupe de son service

**Compétences mobilisées :** `Entra ID` `Gestion des identités` `Groupes de sécurité` `Onboarding`

<div align="right"><a href="#sommaire">↑ Retour au sommaire</a></div>

---

<!--
  ====== MODÈLE POUR LES MISSIONS SUIVANTES (copier-coller) ======

<a name="module-02"></a>

## `02` · Titre de la mission

| 🎫 Ticket | 📂 Catégorie | ⚡ Priorité | 📍 Statut |
|:---:|:---:|:---:|:---:|
| `INC-0002` | Catégorie | Haute | ✅ Résolu |

> [!NOTE]
> **Contexte** — ...

### 🎯 Objectifs
- [x] ...

### 🎬 Démonstration vidéo
(lien vidéo seul sur sa ligne)

### 🔍 Diagnostic
(pour les incidents : symptôme → cause → solution)

### ✅ Résultat
> [!TIP]
> - ...

**Compétences mobilisées :** `...`

<div align="right"><a href="#sommaire">↑ Retour au sommaire</a></div>
-->

<div align="center">

<sub>🏢 NexaTech est une entreprise fictive créée pour ce lab · Construit pas à pas, une mission à la fois.</sub>

</div>
