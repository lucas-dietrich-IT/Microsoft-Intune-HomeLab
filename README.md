<div align="center">

<img src="assets/nexatech-banner.svg" alt="NexaTech — Home Lab Microsoft Intune & Entra ID" width="100%">

<br>

![Windows 11 Pro](https://img.shields.io/badge/Windows%2011%20Pro-0078D4?style=for-the-badge)
![Intune](https://img.shields.io/badge/Intune-0B2545?style=for-the-badge)
![Entra ID](https://img.shields.io/badge/Entra%20ID-2E7D4F?style=for-the-badge)



---

## 🌱 Bienvenue dans mon home lab Microsoft Intune

</div>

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

<div align="center">

## Sommaire

<sub>✅ Terminée · 🚧 En cours · ⏳ À venir</sub>

### Partie 1 — Préparation et mise en service *(Onboarding)*

| N° | Mission | Statut |
|:---:|---|:---:|
| `01` | [Création d'un utilisateur et gestion des groupes Entra ID](#module-01) | ✅ |
| `02` | [Enrôlement d'un poste Windows 11 et résolution d'un incident MDM](#module-02) | ✅ |
| `03` | [Gestion des permissions utilisateur et des droits administrateur locaux](#module-03) | ✅ |
| `04` | [Déploiement, attribution et dépannage des applications avec Intune](#module-04) | ✅ |

### Partie 2 — Support utilisateur et résolution d'incidents *(Help Desk N1/N2)*

| N° | Mission | Statut |
|:---:|---|:---:|
| `05` | [Réinitialisation de mot de passe, déblocage de compte et dépannage MFA](#module-05) | ✅ |
| `06` | [Diagnostic et résolution des problèmes réseau (IP, DNS, DHCP)](#module-06) | 🚧 |
| `07` | [Dépannage d'Outlook et de Microsoft 365](#module-07) | ⏳ |
| `08` | [Gestion des dossiers partagés et des permissions NTFS](#module-08) | ⏳ |
| `09` | [Configuration et dépannage d'une imprimante](#module-09) | ⏳ |
| `10` | [Diagnostic des problèmes de performances Windows](#module-10) | ⏳ |
| `11` | [Configuration et dépannage d'une connexion VPN](#module-11) | ⏳ |

### Partie 3 — Départ d'un employé *(Offboarding)*

| N° | Mission | Statut |
|:---:|---|:---:|
| `12` | [Désactivation du compte, révocation des accès et retrait du poste](#module-12) | ⏳ |

</div>

---

<a name="module-01"></a>

<img src="assets/ticket-01.svg" alt="Ticket REQ-0001 — Résolu" width="100%">

### Contexte

NexaTech accueille un nouvel employé, **Thomas Martin**, au sein du service commercial.
En tant que technicien Help Desk, je suis chargé de créer son compte professionnel et de l'intégrer au groupe correspondant à son service.

### Objectifs

- [x] Créer un compte utilisateur dans Microsoft Entra ID
- [x] Générer un mot de passe temporaire
- [x] Renseigner les informations professionnelles de l'employé
- [x] Créer un groupe de sécurité
- [x] Ajouter l'utilisateur au groupe de son service

### Démonstration vidéo

https://github.com/user-attachments/assets/5f4fe1a0-2645-4ae0-a39a-464e142917e9

**Bilan :** le compte de Thomas Martin est opérationnel et prêt pour l'enrôlement de son poste ([mission 02](#module-02)).

**Compétences mobilisées :** `Entra ID` `Gestion des identités` `Groupes de sécurité` `Onboarding`

<div align="right"><a href="#sommaire">↑ Retour au sommaire</a></div>

---
<a name="module-02"></a>
 
<img src="assets/ticket-02.svg" alt="Ticket INC-0002 — Résolu" width="100%">
 
### Contexte
 
Le compte de **Thomas Martin** est prêt ([mission 01](#module-01)). Il faut maintenant enrôler son poste Windows 11 dans Microsoft Intune pour qu'il soit géré par NexaTech.
Pendant l'enrôlement, un incident bloque la procédure : je dois l'identifier et le résoudre.
 
### Objectifs
 
- [x] Enrôler le poste Windows 11 dans Microsoft Intune
- [x] Identifier l'incident qui bloque l'enrôlement
- [x] Escalader au support Microsoft quand le problème dépasse mon périmètre
- [x] Appliquer la correction et finaliser l'enrôlement
 
### Démonstration vidéo
 


https://github.com/user-attachments/assets/fedf1110-84db-44f9-9fc5-3a271753f14c


 
### Incident rencontré

| Étape | Détail |
|---|---|
| **Symptôme** | L'enrôlement du poste dans Intune échoue |
| **Diagnostic** | Analyse des journaux : le code d'erreur de l'enrôlement montre que l'autorité MDM ne peut pas être mise à jour dans Intune |
| **Action** | Ouverture d'un ticket auprès du support Microsoft |
| **Résolution** | Le support m'a transmis un lien qui m'a permis de modifier l'autorité MDM |
| **Vérification** | Enrôlement relancé avec succès : le poste est bien géré par Intune |
 
**Bilan :** le poste de Thomas Martin est enrôlé et géré par Intune. Il est prêt pour la gestion des droits administrateur locaux ([mission 03](#module-03)).
 
**Compétences mobilisées :** `Intune` `Enrôlement MDM` `Diagnostic d'incident` `Escalade support` `Onboarding`
 
<div align="right"><a href="#sommaire">↑ Retour au sommaire</a></div>
 
---

<div align="center">

<sub> En construction 🏗️ </sub>

</div>
