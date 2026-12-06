<div align="center">

<img src="assets/nexatech-banner.svg" alt="NexaTech — Home Lab Microsoft Intune & Entra ID" width="100%">

<br>

![Windows 11 Pro](https://img.shields.io/badge/Windows%2011%20Pro-0078D4?style=for-the-badge)
![Intune](https://img.shields.io/badge/Intune-0B2545?style=for-the-badge)
![Entra ID](https://img.shields.io/badge/Entra%20ID-2E7D4F?style=for-the-badge)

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

### Mon environnement

| Composant | Technologie |
|---|---|
| **Machine hôte** | MacBook Pro M2 |
| **Virtualisation** | Parallels Desktop |
| **Système d'exploitation** | Windows 11 Pro ARM64 |
| **Gestion des appareils** | Microsoft Intune |
| **Gestion des identités** | Microsoft Entra ID |

---

<a name="sommaire"></a>

## Sommaire

### Partie 1 — Préparation et mise en service
<sub>Onboarding · 3/4 terminées</sub>

`01` &nbsp; Création d'un utilisateur et gestion des groupes Entra ID &nbsp;·&nbsp; ✓ Terminée &nbsp; [→](#module-01)

`02` &nbsp; Enrôlement d'un poste Windows 11 et résolution d'un incident MDM &nbsp;·&nbsp; ✓ Terminée &nbsp; [→](#module-02)

`03` &nbsp; Gestion des permissions utilisateur et des droits administrateur locaux &nbsp;·&nbsp; ✓ Terminée &nbsp; [→](#module-03)

`04` &nbsp; Déploiement, attribution et dépannage des applications avec Intune &nbsp;·&nbsp; À venir &nbsp; [→](#module-04)

---

### Partie 2 — Support utilisateur et résolution d'incidents
<sub>Help Desk N1/N2 · 0/7 terminées</sub>

`05` &nbsp; Réinitialisation de mot de passe, déblocage de compte et dépannage MFA &nbsp;·&nbsp; À venir &nbsp; [→](#module-05)

`06` &nbsp; Diagnostic et résolution des problèmes réseau (IP, DNS, DHCP) &nbsp;·&nbsp; À venir &nbsp; [→](#module-06)

`07` &nbsp; Dépannage d'Outlook et de Microsoft 365 &nbsp;·&nbsp; À venir &nbsp; [→](#module-07)

`08` &nbsp; Gestion des dossiers partagés et des permissions NTFS &nbsp;·&nbsp; À venir &nbsp; [→](#module-08)

`09` &nbsp; Configuration et dépannage d'une imprimante &nbsp;·&nbsp; À venir &nbsp; [→](#module-09)

`10` &nbsp; Diagnostic des problèmes de performances Windows &nbsp;·&nbsp; À venir &nbsp; [→](#module-10)

`11` &nbsp; Configuration et dépannage d'une connexion VPN &nbsp;·&nbsp; À venir &nbsp; [→](#module-11)

---

### Partie 3 — Départ d'un employé
<sub>Offboarding · 0/1 terminées</sub>

`12` &nbsp; Désactivation du compte, révocation des accès et retrait du poste &nbsp;·&nbsp; À venir &nbsp; [→](#module-12)

---

<a name="module-01"></a>

<img src="assets/ticket-01.svg" alt="Ticket REQ-0001 — Résolu" width="100%">

> [!NOTE]
> **Contexte** — NexaTech accueille un nouvel employé, **Thomas Martin**, au sein du service commercial.
> En tant que technicien Help Desk, je suis chargé de créer son compte professionnel et de l'intégrer au groupe correspondant à son service.

### Objectifs

- [x] Créer un compte utilisateur dans Microsoft Entra ID
- [x] Générer un mot de passe temporaire
- [x] Renseigner les informations professionnelles de l'employé
- [x] Créer un groupe de sécurité
- [x] Ajouter l'utilisateur au groupe de son service

### 🎬 Démonstration vidéo

https://github.com/user-attachments/assets/5f4fe1a0-2645-4ae0-a39a-464e142917e9

### Résultat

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

<img src="assets/ticket-02.svg" alt="Ticket INC-0002" width="100%">

> [!NOTE]
> **Contexte** — ...

### Objectifs
- [x] ...

### 🎬 Démonstration vidéo
(lien vidéo seul sur sa ligne)

### 🔍 Diagnostic
(pour les incidents : symptôme → cause → solution)

### Résultat
> [!TIP]
> - ...

**Compétences mobilisées :** `...`

<div align="right"><a href="#sommaire">↑ Retour au sommaire</a></div>
-->

<div align="center">

<sub>🏢 NexaTech est une entreprise fictive créée pour ce lab · Construit pas à pas, une mission à la fois.</sub>

</div>
