# BabyGrowth Tracker 👶📈

> **Projet Mobile - Livrable Final**
>
> *Note : Ce projet doit être rendu avant le 6 janvier 2026.*

## 📝 Présentation

**BabyGrowth Tracker** est une application mobile IOS/Android conçue pour accompagner les parents dans le suivi rigoureux et serein de la croissance de leurs enfants. L'application combine des outils de mesure médicaux, un calendrier de santé intelligent et des conseils d'experts, le tout dans une interface haut de gamme.

## ✨ Fonctionnalités Clés

### 🔒 Sécurité & Accès

- Authentification sécurisée via API Laravel Sanctum.
- Gestion de profil (Nom, Email, Mot de passe).
- Synchronisation Cloud/Local multi-appareils.

### 📊 Suivi de Croissance Premium

- **Graphiques dynamiques :** Courbes de progression du poids et de la taille avec `fl_chart`.
- **Tableau de bord intelligent :** Résumé visuel immédiat.
- **Historique complet :** Journal détaillé de toutes les mesures.

### 🩺 Santé & Vaccination

- **Calendrier Vaccinal :** Suivi des vaccins selon l'âge avec validation.
- **Rendez-vous Médicaux :** Gestion et rappel des consultations.
- **Étapes (Milestones) :** Suivi du développement psychomoteur.

### 💡 Accompagnement Intelligent

- **Conseils du Mois :** Recommandations automatiques basées sur l'âge réel du bébé.
- **Export "Carnet de Santé" :** Génération instantanée d'un résumé PDF pour les médecins.

## 🛠️ Stack Technique

### Mobile (Frontend)

- **Framework :** Flutter & Dart
- **State Management :** Riverpod
- **Base de données locale :** Drift (SQLite)
- **Graphiques :** fl_chart

### Backend (API)

- **Framework :** Laravel 11
- **Authentification :** Sanctum
- **Base de données :** MySQL

## 🚀 Installation et Lancement

### Prérequis

- Flutter SDK installé
- Composer installé
- Serveur PHP/MySQL (ex: XAMPP, Laragon)

### 1. Configuration du Backend (Laravel)

```bash
cd backend
composer install
cp .env.example .env
# Configurez votre base de données dans le fichier .env
php artisan key:generate
php artisan migrate
php artisan serve --host=0.0.0.0
```

### 2. Configuration du Mobile (Flutter)

```bash
cd mobile
flutter pub get
# Assurez-vous d'avoir un émulateur lancé ou un appareil connecté
flutter run
```

> **Note :** Si vous utilisez un émulateur Android, l'API est accessible via `10.0.2.2`. Pour un appareil physique, utilisez l'adresse IP locale de votre machine (ex: `192.168.1.X`).

## 📸 Démonstration

### Vidéo de Présentation

<video src="video_presentation.mp4" controls width="100%"></video>

> *Si la vidéo ne s'affiche pas, vous pouvez la télécharger ici : [video_presentation.mp4](./video_presentation.mp4)*

> **Note au correcteur :** Une démonstration complète de l'interface et du fonctionnement du projet est disponible dans la vidéo ci-jointe.
