# Spécifications API Backend - CampusNet
**Auteur :** Jeff Belekotan  
**Date :** 17 Janvier 2026  
**Contexte :** Application fonctionnant sur réseau local (LAN) sans accès Internet

---

## Base URL
`http://<IP_SERVEUR>:<PORT>/api/v1`

## Authentification
Toutes les requêtes protégées nécessitent un header :
```
Authorization: Bearer <token_jwt>
```

---

## 1. AUTHENTIFICATION

### 1.1 Inscription
**Endpoint :** `POST /auth/register`

**Requête :**
```json
{
  "firstName": "Jeff",
  "lastName": "Belekotan",
  "pseudo": "jeff.dev",
  "password": "password123",
  "role": "student"
}
```

**Champs :**
- `firstName` (String, requis) : Prénom
- `lastName` (String, requis) : Nom
- `pseudo` (String, requis, unique) : Identifiant unique de l'utilisateur
- `password` (String, requis, min 6 caractères) : Mot de passe
- `role` (String, requis) : `"student"`, `"teacher"` ou `"admin"`

**Réponse Succès (201) :**
```json
{
  "success": true,
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
      "id": "u_1234567890",
      "firstName": "Jeff",
      "lastName": "Belekotan",
      "pseudo": "jeff.dev",
      "role": "student",
      "avatarUrl": null,
      "bio": null,
      "coverImageUrl": null,
      "joinedAt": "2024-01-17T12:00:00Z",
      "isOnline": true
    }
  }
}
```

**Réponse Erreur (409) :**
```json
{
  "success": false,
  "error": {
    "code": "PSEUDO_EXISTS",
    "message": "Ce pseudo est déjà utilisé"
  }
}
```

---

### 1.2 Connexion
**Endpoint :** `POST /auth/login`

**Requête :**
```json
{
  "pseudo": "jeff.dev",
  "password": "password123"
}
```

**Champs :**
- `pseudo` (String, requis)
- `password` (String, requis)

**Réponse Succès (200) :**
```json
{
  "success": true,
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
      "id": "u_1234567890",
      "firstName": "Jeff",
      "lastName": "Belekotan",
      "pseudo": "jeff.dev",
      "role": "student",
      "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg",
      "bio": "Développeur passionné",
      "coverImageUrl": null,
      "joinedAt": "2024-01-17T12:00:00Z",
      "isOnline": true
    }
  }
}
```

**Réponse Erreur (401) :**
```json
{
  "success": false,
  "error": {
    "code": "INVALID_CREDENTIALS",
    "message": "Pseudo ou mot de passe incorrect"
  }
}
```

---

## 2. UTILISATEURS

### 2.1 Récupérer le profil de l'utilisateur connecté
**Endpoint :** `GET /users/me`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "id": "u_1234567890",
    "firstName": "Jeff",
    "lastName": "Belekotan",
    "pseudo": "jeff.dev",
    "role": "student",
    "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg",
    "bio": "Développeur mobile Flutter",
    "coverImageUrl": "http://192.168.1.10/uploads/covers/u_1234567890.jpg",
    "joinedAt": "2024-01-01T10:00:00Z",
    "isOnline": true
  }
}
```

---

### 2.2 Mettre à jour son profil
**Endpoint :** `PUT /users/me`  
**Auth :** Requise  
**Content-Type :** `multipart/form-data`

**Champs Form-Data :**
- `firstName` (String, optionnel)
- `lastName` (String, optionnel)
- `bio` (String, optionnel, max 500 caractères)
- `avatar` (File, optionnel, formats: jpg, png, max 5MB)
- `coverImage` (File, optionnel, formats: jpg, png, max 10MB)

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "id": "u_1234567890",
    "firstName": "Jeff",
    "lastName": "Belekotan",
    "pseudo": "jeff.dev",
    "role": "student",
    "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg",
    "bio": "Nouvelle bio mise à jour",
    "coverImageUrl": "http://192.168.1.10/uploads/covers/u_1234567890.jpg",
    "joinedAt": "2024-01-01T10:00:00Z",
    "isOnline": true
  }
}
```

---

### 2.3 Rechercher des utilisateurs
**Endpoint :** `GET /users/search`  
**Auth :** Requise

**Query Parameters :**
- `q` (String, requis) : Terme de recherche (pseudo, nom, prénom)
- `limit` (Number, optionnel, défaut: 20) : Nombre de résultats

**Exemple :** `GET /users/search?q=jeff&limit=10`

**Réponse (200) :**
```json
{
  "success": true,
  "data": [
    {
      "id": "u_1234567890",
      "pseudo": "jeff.dev",
      "fullName": "Jeff Belekotan",
      "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg",
      "role": "student",
      "isOnline": true
    },
    {
      "id": "u_0987654321",
      "pseudo": "jeff.admin",
      "fullName": "Jeff Kutché",
      "avatarUrl": null,
      "role": "admin",
      "isOnline": false
    }
  ]
}
```

---

### 2.4 Récupérer le profil d'un utilisateur
**Endpoint :** `GET /users/:userId`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "id": "u_0987654321",
    "firstName": "Savio",
    "lastName": "Tsafack",
    "pseudo": "savio.ts",
    "role": "student",
    "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg",
    "bio": "Passionné de sport et technologie",
    "coverImageUrl": null,
    "joinedAt": "2024-01-15T10:00:00Z",
    "isOnline": true
  }
}
```

---

## 3. PULSE (FIL D'ACTUALITÉ VIDÉO)

### 3.1 Récupérer le flux Pulse
**Endpoint :** `GET /pulse`  
**Auth :** Requise

**Query Parameters :**
- `page` (Number, optionnel, défaut: 1)
- `limit` (Number, optionnel, défaut: 10)

**Exemple :** `GET /pulse?page=1&limit=10`

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "posts": [
      {
        "id": "p_1234567890",
        "author": {
          "id": "u_0987654321",
          "pseudo": "savio.ts",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg"
        },
        "content": "Regardez ce but incroyable ! ⚽",
        "videoUrl": "http://192.168.1.10/uploads/videos/p_1234567890.mp4",
        "thumbnailUrl": "http://192.168.1.10/uploads/thumbnails/p_1234567890.jpg",
        "likeCount": 150,
        "commentCount": 23,
        "shareCount": 12,
        "isLiked": false,
        "createdAt": "2024-01-17T10:30:00Z"
      },
      {
        "id": "p_9876543210",
        "author": {
          "id": "u_5555555555",
          "pseudo": "maniche.math",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_5555555555.jpg"
        },
        "content": "Tutoriel mathématiques niveau 4",
        "videoUrl": "http://192.168.1.10/uploads/videos/p_9876543210.mp4",
        "thumbnailUrl": "http://192.168.1.10/uploads/thumbnails/p_9876543210.jpg",
        "likeCount": 89,
        "commentCount": 45,
        "shareCount": 5,
        "isLiked": true,
        "createdAt": "2024-01-17T09:15:00Z"
      }
    ],
    "pagination": {
      "currentPage": 1,
      "totalPages": 5,
      "totalItems": 48
    }
  }
}
```

---

### 3.2 Créer un post Pulse
**Endpoint :** `POST /pulse`  
**Auth :** Requise  
**Content-Type :** `multipart/form-data`

**Champs Form-Data :**
- `content` (String, requis, max 500 caractères) : Description du post
- `media` (File, requis) : Fichier vidéo (MP4, max 100MB) ou image (JPG/PNG, max 10MB)

**Réponse (201) :**
```json
{
  "success": true,
  "data": {
    "id": "p_1111111111",
    "author": {
      "id": "u_1234567890",
      "pseudo": "jeff.dev",
      "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg"
    },
    "content": "Mon nouveau projet Flutter",
    "videoUrl": "http://192.168.1.10/uploads/videos/p_1111111111.mp4",
    "thumbnailUrl": "http://192.168.1.10/uploads/thumbnails/p_1111111111.jpg",
    "likeCount": 0,
    "commentCount": 0,
    "shareCount": 0,
    "isLiked": false,
    "createdAt": "2024-01-17T12:00:00Z"
  }
}
```

---

### 3.3 Liker un post
**Endpoint :** `POST /pulse/:postId/like`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "postId": "p_1234567890",
    "isLiked": true,
    "likeCount": 151
  }
}
```

---

### 3.4 Retirer un like
**Endpoint :** `DELETE /pulse/:postId/like`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "postId": "p_1234567890",
    "isLiked": false,
    "likeCount": 150
  }
}
```

---

### 3.5 Récupérer les commentaires
**Endpoint :** `GET /pulse/:postId/comments`  
**Auth :** Requise

**Query Parameters :**
- `page` (Number, optionnel, défaut: 1)
- `limit` (Number, optionnel, défaut: 20)

**Réponse (200) :**
```json
{
  "success": true,
  "data": [
    {
      "id": "c_1234567890",
      "author": {
        "id": "u_9999999999",
        "pseudo": "pio.design",
        "avatarUrl": "http://192.168.1.10/uploads/avatars/u_9999999999.jpg"
      },
      "content": "Super vidéo !",
      "likeCount": 5,
      "createdAt": "2024-01-17T11:00:00Z"
    }
  ]
}
```

---

## 4. COMMUNAUTÉS

### 4.1 Lister toutes les communautés
**Endpoint :** `GET /communities`  
**Auth :** Requise

**Query Parameters :**
- `category` (String, optionnel) : `"academic"`, `"social"`, `"sports"`, `"culture"`, `"technology"`, `"other"`
- `type` (String, optionnel) : `"public"` ou `"private"`

**Réponse (200) :**
```json
{
  "success": true,
  "data": [
    {
      "id": "c_1234567890",
      "name": "Génie Informatique 4",
      "description": "Communauté des étudiants de niveau 4 Informatique",
      "type": "public",
      "category": "academic",
      "iconUrl": "http://192.168.1.10/uploads/communities/c_1234567890_icon.jpg",
      "coverImageUrl": "http://192.168.1.10/uploads/communities/c_1234567890_cover.jpg",
      "memberCount": 156,
      "creator": {
        "id": "u_5555555555",
        "pseudo": "maniche.math"
      },
      "createdAt": "2023-09-01T10:00:00Z",
      "isMember": true
    },
    {
      "id": "c_9876543210",
      "name": "Club Informatique",
      "description": "Pour tous les passionnés de l'informatique",
      "type": "public",
      "category": "technology",
      "iconUrl": null,
      "coverImageUrl": null,
      "memberCount": 89,
      "creator": {
        "id": "u_0987654321",
        "pseudo": "savio.ts"
      },
      "createdAt": "2023-10-15T10:00:00Z",
      "isMember": false
    }
  ]
}
```

---

### 4.2 Créer une communauté
**Endpoint :** `POST /communities`  
**Auth :** Requise  
**Content-Type :** `multipart/form-data`

**Champs Form-Data :**
- `name` (String, requis, max 100 caractères)
- `description` (String, requis, max 1000 caractères)
- `type` (String, requis) : `"public"` ou `"private"`
- `category` (String, requis) : `"academic"`, `"social"`, `"sports"`, `"culture"`, `"technology"`, `"other"`
- `icon` (File, optionnel, max 2MB)
- `coverImage` (File, optionnel, max 10MB)
- `rules` (String, optionnel, max 2000 caractères)

**Réponse (201) :**
```json
{
  "success": true,
  "data": {
    "id": "c_1111111111",
    "name": "Développeurs Mobile",
    "description": "Groupe pour les développeurs Flutter & React Native",
    "type": "private",
    "category": "technology",
    "iconUrl": "http://192.168.1.10/uploads/communities/c_1111111111_icon.jpg",
    "coverImageUrl": null,
    "memberCount": 1,
    "creator": {
      "id": "u_1234567890",
      "pseudo": "jeff.dev"
    },
    "createdAt": "2024-01-17T12:00:00Z",
    "isMember": true
  }
}
```

---

### 4.3 Rejoindre une communauté
**Endpoint :** `POST /communities/:communityId/join`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "communityId": "c_9876543210",
    "isMember": true,
    "memberCount": 90
  }
}
```

---

### 4.4 Quitter une communauté
**Endpoint :** `DELETE /communities/:communityId/members/me`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "communityId": "c_9876543210",
    "isMember": false,
    "memberCount": 89
  }
}
```

---

### 4.5 Récupérer les posts d'une communauté
**Endpoint :** `GET /communities/:communityId/posts`  
**Auth :** Requise

**Query Parameters :**
- `page` (Number, optionnel, défaut: 1)
- `limit` (Number, optionnel, défaut: 20)

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "posts": [
      {
        "id": "post_1234567890",
        "author": {
          "id": "u_5555555555",
          "pseudo": "maniche.math",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_5555555555.jpg"
        },
        "community": {
          "id": "c_1234567890",
          "name": "Génie Informatique 4"
        },
        "content": "Rappel : Projet web à rendre lundi !",
        "imageUrls": null,
        "videoUrl": null,
        "likeCount": 34,
        "commentCount": 8,
        "shareCount": 2,
        "isImportant": true,
        "isAnnouncement": true,
        "announcementType": "administration",
        "isLiked": false,
        "createdAt": "2024-01-17T08:00:00Z"
      }
    ],
    "pagination": {
      "currentPage": 1,
      "totalPages": 3,
      "totalItems": 45
    }
  }
}
```

---

### 4.6 Créer un post dans une communauté
**Endpoint :** `POST /communities/:communityId/posts`  
**Auth :** Requise  
**Content-Type :** `multipart/form-data`

**Champs Form-Data :**
- `content` (String, requis, max 5000 caractères)
- `images` (File[], optionnel, max 5 images, 5MB chacune)
- `isAnnouncement` (Boolean, optionnel, défaut: false)
- `announcementType` (String, optionnel, si isAnnouncement=true) : `"administration"`, `"club"`, `"association"`

**Réponse (201) :**
```json
{
  "success": true,
  "data": {
    "id": "post_9999999999",
    "author": {
      "id": "u_1234567890",
      "pseudo": "jeff.dev",
      "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg"
    },
    "community": {
      "id": "c_1234567890",
      "name": "Génie Informatique 4"
    },
    "content": "Nouveau tutoriel Flutter disponible !",
    "imageUrls": [
      "http://192.168.1.10/uploads/posts/post_9999999999_1.jpg",
      "http://192.168.1.10/uploads/posts/post_9999999999_2.jpg"
    ],
    "videoUrl": null,
    "likeCount": 0,
    "commentCount": 0,
    "shareCount": 0,
    "isImportant": false,
    "isAnnouncement": false,
    "announcementType": null,
    "isLiked": false,
    "createdAt": "2024-01-17T12:00:00Z"
  }
}
```

---

## 5. ÉVÉNEMENTS

### 5.1 Lister les événements
**Endpoint :** `GET /events`  
**Auth :** Requise

**Query Parameters :**
- `status` (String, optionnel) : `"upcoming"`, `"ongoing"`, `"completed"`, `"cancelled"`
- `category` (String, optionnel) : `"academic"`, `"social"`, `"sports"`, `"culture"`, `"technology"`, `"other"`
- `page` (Number, optionnel, défaut: 1)
- `limit` (Number, optionnel, défaut: 20)

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "events": [
      {
        "id": "e_1234567890",
        "title": "Soirée d'intégration 2024",
        "description": "Grande soirée d'intégration du campus. Musique, animations et rencontres.",
        "startTime": "2024-02-05T20:00:00Z",
        "endTime": "2024-02-06T02:00:00Z",
        "location": "Salle des fêtes - Campus Principal",
        "organizer": {
          "id": "u_8888888888",
          "pseudo": "cynthia.admin",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_8888888888.jpg"
        },
        "category": "social",
        "coverImageUrl": "http://192.168.1.10/uploads/events/e_1234567890.jpg",
        "participantCount": 234,
        "maxCapacity": 300,
        "isPrivate": false,
        "status": "upcoming",
        "averageRating": null,
        "isRegistered": false
      }
    ],
    "pagination": {
      "currentPage": 1,
      "totalPages": 2,
      "totalItems": 25
    }
  }
}
```

---

### 5.2 Créer un événement
**Endpoint :** `POST /events`  
**Auth :** Requise  
**Content-Type :** `multipart/form-data`

**Champs Form-Data :**
- `title` (String, requis, max 200 caractères)
- `description` (String, requis, max 5000 caractères)
- `startTime` (String ISO 8601, requis) : Exemple `"2024-02-05T20:00:00Z"`
- `endTime` (String ISO 8601, requis)
- `location` (String, requis, max 300 caractères)
- `category` (String, requis) : `"academic"`, `"social"`, `"sports"`, `"culture"`, `"technology"`, `"other"`
- `coverImage` (File, optionnel, max 10MB)
- `maxCapacity` (Number, optionnel)
- `isPrivate` (Boolean, optionnel, défaut: false)

**Réponse (201) :**
```json
{
  "success": true,
  "data": {
    "id": "e_9999999999",
    "title": "Hackathon 48h",
    "description": "Hackathon de 48h sur le thème du développement durable",
    "startTime": "2024-02-15T08:00:00Z",
    "endTime": "2024-02-17T08:00:00Z",
    "location": "Salle Informatique - Bâtiment B",
    "organizer": {
      "id": "u_1234567890",
      "pseudo": "jeff.dev",
      "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg"
    },
    "category": "technology",
    "coverImageUrl": "http://192.168.1.10/uploads/events/e_9999999999.jpg",
    "participantCount": 0,
    "maxCapacity": 60,
    "isPrivate": false,
    "status": "upcoming",
    "averageRating": null,
    "isRegistered": false
  }
}
```

---

### 5.3 S'inscrire à un événement
**Endpoint :** `POST /events/:eventId/register`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "eventId": "e_1234567890",
    "isRegistered": true,
    "participantCount": 235
  }
}
```

---

### 5.4 Se désinscrire d'un événement
**Endpoint :** `DELETE /events/:eventId/register`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "eventId": "e_1234567890",
    "isRegistered": false,
    "participantCount": 234
  }
}
```

---

## 6. MESSAGERIE

### 6.1 Lister les conversations
**Endpoint :** `GET /conversations`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": [
    {
      "id": "conv_1234567890",
      "name": "Savio Tsafack",
      "isGroup": false,
      "participants": [
        {
          "id": "u_0987654321",
          "pseudo": "savio.ts",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg",
          "isOnline": true
        }
      ],
      "lastMessage": {
        "id": "msg_5555555555",
        "senderId": "u_0987654321",
        "content": "On se voit demain pour le projet ?",
        "type": "text",
        "timestamp": "2024-01-17T11:45:00Z",
        "isRead": false
      },
      "unreadCount": 2,
      "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg",
      "isPinned": false
    },
    {
      "id": "conv_9876543210",
      "name": "Groupe Projet Web",
      "isGroup": true,
      "participants": [
        {
          "id": "u_0987654321",
          "pseudo": "savio.ts",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg",
          "isOnline": true
        },
        {
          "id": "u_9999999999",
          "pseudo": "pio.design",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_9999999999.jpg",
          "isOnline": false
        }
      ],
      "lastMessage": {
        "id": "msg_6666666666",
        "senderId": "u_9999999999",
        "content": "J'ai terminé la partie CSS",
        "type": "text",
        "timestamp": "2024-01-17T10:00:00Z",
        "isRead": true
      },
      "unreadCount": 0,
      "avatarUrl": null,
      "isPinned": true
    }
  ]
}
```

---

### 6.2 Créer une conversation
**Endpoint :** `POST /conversations`  
**Auth :** Requise

**Requête (conversation privée) :**
```json
{
  "participantId": "u_0987654321",
  "isGroup": false
}
```

**Requête (groupe) :**
```json
{
  "name": "Mon Groupe",
  "participantIds": ["u_0987654321", "u_9999999999", "u_8888888888"],
  "isGroup": true
}
```

**Réponse (201) :**
```json
{
  "success": true,
  "data": {
    "id": "conv_1111111111",
    "name": "Mon Groupe",
    "isGroup": true,
    "participants": [
      {
        "id": "u_0987654321",
        "pseudo": "savio.ts",
        "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg",
        "isOnline": true
      },
      {
        "id": "u_9999999999",
        "pseudo": "pio.design",
        "avatarUrl": "http://192.168.1.10/uploads/avatars/u_9999999999.jpg",
        "isOnline": false
      }
    ],
    "lastMessage": null,
    "unreadCount": 0,
    "avatarUrl": null,
    "isPinned": false
  }
}
```

---

### 6.3 Récupérer les messages d'une conversation
**Endpoint :** `GET /conversations/:conversationId/messages`  
**Auth :** Requise

**Query Parameters :**
- `page` (Number, optionnel, défaut: 1)
- `limit` (Number, optionnel, défaut: 50)

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "messages": [
      {
        "id": "msg_1234567890",
        "sender": {
          "id": "u_0987654321",
          "pseudo": "savio.ts",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg"
        },
        "content": "Salut ! Comment ça va ?",
        "type": "text",
        "status": "read",
        "mediaUrl": null,
        "timestamp": "2024-01-17T11:00:00Z"
      },
      {
        "id": "msg_9876543210",
        "sender": {
          "id": "u_1234567890",
          "pseudo": "jeff.dev",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg"
        },
        "content": "Très bien merci !",
        "type": "text",
        "status": "read",
        "mediaUrl": null,
        "timestamp": "2024-01-17T11:05:00Z"
      },
      {
        "id": "msg_5555555555",
        "sender": {
          "id": "u_0987654321",
          "pseudo": "savio.ts",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg"
        },
        "content": "Voici le fichier",
        "type": "file",
        "status": "delivered",
        "mediaUrl": "http://192.168.1.10/uploads/messages/msg_5555555555.pdf",
        "timestamp": "2024-01-17T11:45:00Z"
      }
    ],
    "pagination": {
      "currentPage": 1,
      "totalPages": 3,
      "totalItems": 142
    }
  }
}
```

---

### 6.4 Envoyer un message
**Endpoint :** `POST /conversations/:conversationId/messages`  
**Auth :** Requise

**Requête (texte) :**
```json
{
  "content": "Bonjour tout le monde !",
  "type": "text"
}
```

**Requête (média) :**
*Content-Type : `multipart/form-data`*
- `type` (String) : `"image"`, `"file"`, ou `"voice"`
- `media` (File)
- `content` (String, optionnel) : Légende du média

**Réponse (201) :**
```json
{
  "success": true,
  "data": {
    "id": "msg_7777777777",
    "sender": {
      "id": "u_1234567890",
      "pseudo": "jeff.dev",
      "avatarUrl": "http://192.168.1.10/uploads/avatars/u_1234567890.jpg"
    },
    "content": "Bonjour tout le monde !",
    "type": "text",
    "status": "sent",
    "mediaUrl": null,
    "timestamp": "2024-01-17T12:00:00Z"
  }
}
```

---

### 6.5 Marquer les messages comme lus
**Endpoint :** `PUT /conversations/:conversationId/read`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "conversationId": "conv_1234567890",
    "unreadCount": 0
  }
}
```

---

## 7. NOTIFICATIONS

### 7.1 Récupérer les notifications
**Endpoint :** `GET /notifications`  
**Auth :** Requise

**Query Parameters :**
- `isRead` (Boolean, optionnel) : Filtrer par statut lu/non-lu
- `page` (Number, optionnel, défaut: 1)
- `limit` (Number, optionnel, défaut: 20)

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "notifications": [
      {
        "id": "notif_1234567890",
        "type": "like",
        "title": "Nouveau like",
        "body": "savio.ts a aimé votre post",
        "isRead": false,
        "relatedUser": {
          "id": "u_0987654321",
          "pseudo": "savio.ts",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_0987654321.jpg"
        },
        "relatedItemId": "p_1234567890",
        "relatedItemType": "pulse_post",
        "createdAt": "2024-01-17T11:30:00Z"
      },
      {
        "id": "notif_9876543210",
        "type": "comment",
        "title": "Nouveau commentaire",
        "body": "pio.design a commenté votre post",
        "isRead": false,
        "relatedUser": {
          "id": "u_9999999999",
          "pseudo": "pio.design",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_9999999999.jpg"
        },
        "relatedItemId": "p_1234567890",
        "relatedItemType": "pulse_post",
        "createdAt": "2024-01-17T10:15:00Z"
      },
      {
        "id": "notif_5555555555",
        "type": "event_invite",
        "title": "Invitation à un événement",
        "body": "Vous êtes invité à 'Soirée d'intégration 2024'",
        "isRead": true,
        "relatedUser": {
          "id": "u_8888888888",
          "pseudo": "cynthia.admin",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_8888888888.jpg"
        },
        "relatedItemId": "e_1234567890",
        "relatedItemType": "event",
        "createdAt": "2024-01-16T15:00:00Z"
      }
    ],
    "totalUnread": 2
  }
}
```

---

### 7.2 Marquer une notification comme lue
**Endpoint :** `PUT /notifications/:notificationId/read`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "notificationId": "notif_1234567890",
    "isRead": true
  }
}
```

---

### 7.3 Marquer toutes les notifications comme lues
**Endpoint :** `PUT /notifications/read-all`  
**Auth :** Requise

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "markedAsRead": 12
  }
}
```

---

## 8. ANNONCES (MUR D'ACCUEIL)

### 8.1 Récupérer les annonces
**Endpoint :** `GET /announcements`  
**Auth :** Requise

**Query Parameters :**
- `type` (String, optionnel) : `"administration"`, `"club"`, `"association"`
- `page` (Number, optionnel, défaut: 1)
- `limit` (Number, optionnel, défaut: 20)

**Réponse (200) :**
```json
{
  "success": true,
  "data": {
    "posts": [
      {
        "id": "post_1234567890",
        "author": {
          "id": "u_8888888888",
          "pseudo": "cynthia.admin",
          "avatarUrl": "http://192.168.1.10/uploads/avatars/u_8888888888.jpg"
        },
        "community": {
          "id": "c_1234567890",
          "name": "BDE Campus"
        },
        "content": "🎉 Grande soirée d'intégration ce vendredi !",
        "imageUrls": [
          "http://192.168.1.10/uploads/posts/post_1234567890_1.jpg"
        ],
        "videoUrl": null,
        "likeCount": 87,
        "commentCount": 23,
        "shareCount": 12,
        "isImportant": true,
        "isAnnouncement": true,
        "announcementType": "club",
        "isLiked": false,
        "createdAt": "2024-01-17T08:00:00Z"
      }
    ],
    "pagination": {
      "currentPage": 1,
      "totalPages": 4,
      "totalItems": 68
    }
  }
}
```

---

## NOTES TECHNIQUES

1. **Timestamps** : Tous les timestamps doivent être au format ISO 8601 avec timezone UTC (ex: `"2024-01-17T12:00:00Z"`).

2. **IDs** : Les IDs sont des chaînes uniques (UUID ou format personnalisé avec préfixe comme `u_`, `p_`, `c_`, etc.).

3. **Pagination** : Tous les endpoints de liste retournent un objet `pagination` avec `currentPage`, `totalPages`, et `totalItems`.

4. **URLs de Médias** : Toutes les URLs de médias (images, vidéos) doivent être des URLs complètes accessibles via HTTP sur le réseau local (ex: `http://192.168.1.10/uploads/...`).

5. **Authentification** : Le token JWT doit avoir une durée de validité (recommandé : 7 jours) et contenir l'ID utilisateur.

6. **WebSocket (Optionnel)** : Pour le chat en temps réel, un serveur WebSocket peut être implémenté avec les événements suivants :
   - Client → Serveur : `send_message`, `typing_start`, `typing_stop`
   - Serveur → Client : `new_message`, `message_read`, `user_typing`

---

**Fin du document**  
*Rédigé par Jeff Belekotan - 17 Janvier 2026*
