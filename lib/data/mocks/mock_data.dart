import '../models/user.dart';
import '../models/community.dart';
import '../models/post.dart';
import '../models/message.dart';
import '../models/event.dart';

/// Mock Data Repository
/// Provides realistic fake data for the entire application
class MockData {
  MockData._();

  // ============================================
  // USERS
  // ============================================
  static final User currentUser = User(
    id: 'user_1',
    firstName: 'Jeff',
    lastName: 'Belekotan',
    pseudo: 'jeff.dev',
    role: UserRole.student,
    bio: 'Étudiant en informatique passionnée par le développement mobile',
    joinedAt: DateTime.now().subtract(const Duration(days: 365)),
    isOnline: true,
  );

  static final List<User> users = [
    currentUser,
    User(
      id: 'user_2',
      firstName: 'Savio',
      lastName: 'Tsafack',
      pseudo: 'savio.ts',
      role: UserRole.student,
      bio: 'Passionné de sport et de technologie',
      joinedAt: DateTime.now().subtract(const Duration(days: 300)),
      isOnline: true,
    ),
    User(
      id: 'user_3',
      firstName: 'Maniche',
      lastName: 'Simo',
      pseudo: 'maniche.math',
      role: UserRole.teacher,
      bio: 'Professeure de mathématiques',
      joinedAt: DateTime.now().subtract(const Duration(days: 800)),
      isOnline: false,
    ),
    User(
      id: 'user_4',
      firstName: 'Pio',
      lastName: 'Sountsa',
      pseudo: 'pio.design',
      role: UserRole.student,
      bio: 'Étudiant en design graphique',
      joinedAt: DateTime.now().subtract(const Duration(days: 200)),
      isOnline: true,
    ),
    User(
      id: 'user_5',
      firstName: 'Cynthia',
      lastName: 'Cynthia',
      pseudo: 'cynthia.admin',
      role: UserRole.admin,
      bio: 'Responsable de la vie étudiante',
      joinedAt: DateTime.now().subtract(const Duration(days: 1200)),
      isOnline: false,
    ),
    User(
      id: 'user_6',
      firstName: 'Dr Juslin',
      lastName: 'Kutche',
      pseudo: 'juslin.music',
      role: UserRole.student,
      bio: 'Passionné de musique et de culture',
      joinedAt: DateTime.now().subtract(const Duration(days: 150)),
      isOnline: true,
    ),
    User(
      id: 'user_7',
      firstName: 'Marcelle',
      lastName: 'Pierre',
      pseudo: 'marcelle.lit',
      role: UserRole.teacher,
      bio: 'Enseignante en littérature',
      joinedAt: DateTime.now().subtract(const Duration(days: 900)),
      isOnline: false,
    ),
  ];

  // ============================================
  // COMMUNITIES
  // ============================================
  static final List<Community> communities = [
    // Parent community with subcommunities
    Community(
      id: 'comm_0',
      name: 'Département Génie Informatique',
      description:
          'Département officiel de Génie Informatique - Tous niveaux confondus',
      type: CommunityType.public,
      memberCount: 450,
      createdAt: DateTime.now().subtract(const Duration(days: 800)),
      creator: CommunityCreator(id: users[2].id, pseudo: users[2].pseudo),
      category: CommunityCategory.academic,
      rules:
          'Communauté officielle du département - Respectez le code de conduite académique',
      subcommunityIds: ['comm_0_sub1', 'comm_0_sub2', 'comm_0_sub3'],
    ),
    // Subcommunities
    Community(
      id: 'comm_0_sub1',
      name: '3GI - Licence 3',
      description: 'Étudiants de 3ème année Génie Informatique',
      type: CommunityType.public,
      memberCount: 120,
      createdAt: DateTime.now().subtract(const Duration(days: 700)),
      creator: CommunityCreator(id: users[2].id, pseudo: users[2].pseudo),
      category: CommunityCategory.academic,
      parentCommunityId: 'comm_0',
    ),
    Community(
      id: 'comm_0_sub2',
      name: '4GI - Licence 4',
      description: 'Étudiants de 4ème année Génie Informatique',
      type: CommunityType.public,
      memberCount: 156,
      createdAt: DateTime.now().subtract(const Duration(days: 700)),
      creator: CommunityCreator(id: users[2].id, pseudo: users[2].pseudo),
      category: CommunityCategory.academic,
      parentCommunityId: 'comm_0',
    ),
    Community(
      id: 'comm_0_sub3',
      name: '5GI - Master',
      description: 'Étudiants de 5ème année Génie Informatique',
      type: CommunityType.public,
      memberCount: 174,
      createdAt: DateTime.now().subtract(const Duration(days: 700)),
      creator: CommunityCreator(id: users[2].id, pseudo: users[2].pseudo),
      category: CommunityCategory.academic,
      parentCommunityId: 'comm_0',
    ),
    Community(
      id: 'comm_1',
      name: 'Genie Informatique 4 ',
      description: 'Communauté des étudiants de Niveau 4 Informatique',
      type: CommunityType.public,
      memberCount: 156,
      createdAt: DateTime.now().subtract(const Duration(days: 400)),
      creator: CommunityCreator(id: users[2].id, pseudo: users[2].pseudo),
      category: CommunityCategory.academic,
      rules: 'Respectez vos camarades et partagez vos connaissances',
    ),
    Community(
      id: 'comm_2',
      name: 'Club GI',
      description: 'Pour tous les passionnés de l\'informatique du campus',
      type: CommunityType.public,
      memberCount: 89,
      createdAt: DateTime.now().subtract(const Duration(days: 600)),
      creator: CommunityCreator(id: users[1].id, pseudo: users[1].pseudo),
      category: CommunityCategory.sports,
    ),
    Community(
      id: 'comm_3',
      name: 'Bureau du Club GI',
      description: 'Communauté officielle du BDE - Annonces et événements',
      type: CommunityType.public,
      memberCount: 42,
      createdAt: DateTime.now().subtract(const Duration(days: 1000)),
      creator: CommunityCreator(id: users[4].id, pseudo: users[4].pseudo),
      category: CommunityCategory.social,
      rules: 'Communauté officielle - Soyez respectueux',
    ),
    Community(
      id: 'comm_4',
      name: 'Développeurs Mobile',
      description: 'Groupe privé pour les développeurs Flutter & React Native',
      type: CommunityType.private,
      memberCount: 23,
      createdAt: DateTime.now().subtract(const Duration(days: 180)),
      creator: CommunityCreator(id: currentUser.id, pseudo: currentUser.pseudo),
      category: CommunityCategory.technology,
    ),
    Community(
      id: 'comm_5',
      name: 'Club Photographie',
      description: 'Partagez vos plus belles photos et apprenez ensemble',
      type: CommunityType.public,
      memberCount: 67,
      createdAt: DateTime.now().subtract(const Duration(days: 250)),
      creator: CommunityCreator(id: users[3].id, pseudo: users[3].pseudo),
      category: CommunityCategory.culture,
    ),
    Community(
      id: 'comm_6',
      name: 'Mathématiques Avancées',
      description: 'Entraide et discussions sur les mathématiques',
      type: CommunityType.public,
      memberCount: 134,
      createdAt: DateTime.now().subtract(const Duration(days: 500)),
      creator: CommunityCreator(id: users[2].id, pseudo: users[2].pseudo),
      category: CommunityCategory.academic,
    ),
  ];

  // ============================================
  // POSTS
  // ============================================
  static final List<Post> posts = [
    Post(
      id: 'post_1',
      author: users[4],
      community: communities[2],
      content:
          '🎉 Grande soirée d\'intégration ce vendredi ! Inscriptions ouvertes sur le site du BDE. Ne manquez pas cet événement incontournable !',
      imageUrls: ['https://picsum.photos/seed/post1/800/600'],
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      likeCount: 87,
      commentCount: 23,
      shareCount: 12,
      isImportant: true,
      isAnnouncement: true,
    ),
    Post(
      id: 'post_2',
      author: users[2],
      community: communities[0],
      content:
          'Rappel : Le projet de développement web est à rendre pour lundi prochain. N\'oubliez pas de tester votre code avant de soumettre !',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      likeCount: 34,
      commentCount: 8,
      isImportant: true,
    ),
    Post(
      id: 'post_3',
      author: users[1],
      community: communities[1],
      content:
          'Match de football ce mercredi à 18h sur le terrain principal. Qui est partant ? ⚽',
      imageUrls: ['https://picsum.photos/seed/post3/800/600'],
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      likeCount: 45,
      commentCount: 15,
      shareCount: 3,
    ),
    Post(
      id: 'post_4',
      author: currentUser,
      community: communities[3],
      content:
          'Je viens de terminer mon app Flutter avec Riverpod. Quelqu\'un a des retours sur les bonnes pratiques d\'architecture ?',
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      likeCount: 12,
      commentCount: 7,
      isLikedByCurrentUser: true,
    ),
    Post(
      id: 'post_5',
      author: users[3],
      community: communities[4],
      content:
          'Sortie photo ce weekend au parc de la ville. Rendez-vous samedi 10h à l\'entrée principale 📸',
      imageUrls: [
        'https://picsum.photos/seed/post5/800/600',
        'https://picsum.photos/seed/post5_2/800/600'
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      likeCount: 28,
      commentCount: 11,
      shareCount: 5,
    ),
    Post(
      id: 'post_6',
      author: users[2],
      community: communities[5],
      content:
          'Nouvelle série d\'exercices disponible sur l\'espace cours. Bon courage à tous !',
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 6)),
      likeCount: 56,
      commentCount: 4,
      isImportant: true,
    ),
    Post(
      id: 'post_video_1',
      author: users[1],
      community: communities[1],
      content:
          'Regardez les highlights du dernier match! 🎥⚽ Quelle ambiance incroyable !',
      videoUrl: 'video_highlights_match',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      likeCount: 156,
      commentCount: 34,
      shareCount: 28,
    ),
    Post(
      id: 'post_video_2',
      author: users[4],
      community: communities[2],
      content:
          '🎬 Teaser de la soirée d\'intégration ! Retrouvez l\'ambiance de l\'année dernière et préparez-vous pour cette année !',
      videoUrl: 'video_bde_teaser',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      likeCount: 203,
      commentCount: 45,
      shareCount: 67,
      isImportant: true,
    ),
    Post(
      id: 'post_video_3',
      author: users[3],
      community: communities[4],
      content:
          'Tutoriel : Comment réussir vos photos en golden hour 📸✨ Partagez vos meilleurs clichés !',
      videoUrl: 'video_photo_tutorial',
      createdAt: DateTime.now().subtract(const Duration(hours: 10)),
      likeCount: 89,
      commentCount: 18,
      shareCount: 15,
    ),
  ];

  // ============================================
  // CONVERSATIONS
  // ============================================
  static final List<Conversation> conversations = [
    Conversation(
      id: 'conv_1',
      name: 'Thomas Disney',
      isGroup: false,
      participants: [
        ChatParticipant.fromUser(currentUser),
        ChatParticipant.fromUser(users[1])
      ],
      lastMessage: Message(
        id: 'msg_1',
        senderId: users[1].id,
        senderPseudo: users[1].pseudo,
        content: 'On se voit demain pour le projet ?',
        timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
      ),
      unreadCount: 2,
    ),
    Conversation(
      id: 'conv_2',
      name: 'Groupe Projet Web',
      isGroup: true,
      participants: [
        ChatParticipant.fromUser(currentUser),
        ChatParticipant.fromUser(users[1]),
        ChatParticipant.fromUser(users[3]),
        ChatParticipant.fromUser(users[5])
      ],
      lastMessage: Message(
        id: 'msg_2',
        senderId: users[3].id,
        senderPseudo: users[3].pseudo,
        content: 'J\'ai terminé la partie CSS',
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      unreadCount: 0,
      isPinned: true,
    ),
    Conversation(
      id: 'conv_3',
      name: 'Marcelle Pierre',
      isGroup: false,
      participants: [
        ChatParticipant.fromUser(currentUser),
        ChatParticipant.fromUser(users[2])
      ],
      lastMessage: Message(
        id: 'msg_3',
        senderId: currentUser.id,
        senderPseudo: currentUser.pseudo,
        content: 'Merci pour les explications !',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
      ),
      unreadCount: 0,
    ),
    Conversation(
      id: 'conv_4',
      name: 'Pio Sountsa',
      isGroup: false,
      participants: [
        ChatParticipant.fromUser(currentUser),
        ChatParticipant.fromUser(users[3])
      ],
      lastMessage: Message(
        id: 'msg_4',
        senderId: users[3].id,
        senderPseudo: users[3].pseudo,
        content: 'Tu as vu les nouvelles photos ?',
        timestamp: DateTime.now().subtract(const Duration(hours: 8)),
      ),
      unreadCount: 1,
    ),
    Conversation(
      id: 'conv_5',
      name: 'BDE - Équipe Orga',
      isGroup: true,
      participants: [
        ChatParticipant.fromUser(currentUser),
        ChatParticipant.fromUser(users[4]),
        ChatParticipant.fromUser(users[1]),
        ChatParticipant.fromUser(users[5])
      ],
      lastMessage: Message(
        id: 'msg_5',
        senderId: users[4].id,
        senderPseudo: users[4].pseudo,
        content: 'Réunion demain à 14h',
        timestamp: DateTime.now().subtract(const Duration(days: 1)),
      ),
      unreadCount: 0,
    ),
  ];

  // Messages per conversation (generated for UI mock)
  static List<Message> getMessagesForConversation(String conversationId) {
    final conv = conversations.firstWhere((c) => c.id == conversationId,
        orElse: () => conversations.first);
    final other = conv.participants.firstWhere((u) => u.id != currentUser.id,
        orElse: () => conv.participants.first);
    final now = DateTime.now();
    // generate 6 messages alternating
    return List.generate(6, (i) {
      final isMe = i % 2 == 0;
      return Message(
        id: 'msg_${conversationId}_$i',
        senderId: isMe ? currentUser.id : other.id,
        senderPseudo: isMe ? currentUser.pseudo : other.pseudo,
        content: isMe
            ? 'Message mock ${i + 1} de moi'
            : 'Réponse mock ${i + 1} de ${other.pseudo}',
        timestamp: now.subtract(Duration(minutes: (i + 1) * 7)),
      );
    }).reversed.toList();
  }

  // ============================================
  // EVENTS
  // ============================================
  static final List<Event> events = [
    Event(
      id: 'event_1',
      title: 'Soirée d\'intégration 2024',
      description:
          'La grande soirée d\'intégration du campus ! Musique, animations, et rencontres. Venez nombreux pour démarrer l\'année en beauté !',
      startTime: DateTime.now().add(const Duration(days: 5, hours: 20)),
      endTime: DateTime.now().add(const Duration(days: 6, hours: 2)),
      location: 'Salle des fêtes - Campus Principal',
      organizerId: users[4].id,
      organizerPseudo: users[4].pseudo,
      category: EventCategory.social,
      participantCount: 234,
      maxCapacity: 300,
      status: EventStatus.upcoming,
    ),
    Event(
      id: 'event_2',
      title: 'Tournoi de Football Inter-Promo',
      description:
          'Tournoi amical entre les différentes promotions. Inscriptions par équipe de 7 joueurs.',
      startTime: DateTime.now().add(const Duration(days: 2, hours: 14)),
      endTime: DateTime.now().add(const Duration(days: 2, hours: 18)),
      location: 'Terrain de sport',
      organizerId: users[1].id,
      organizerPseudo: users[1].pseudo,
      category: EventCategory.sports,
      participantCount: 56,
      maxCapacity: 70,
      status: EventStatus.upcoming,
    ),
    Event(
      id: 'event_3',
      title: 'Conférence : IA et Éthique',
      description:
          'Conférence sur les enjeux éthiques de l\'intelligence artificielle avec des experts du domaine.',
      startTime: DateTime.now().add(const Duration(days: 10, hours: 10)),
      endTime: DateTime.now().add(const Duration(days: 10, hours: 12)),
      location: 'Amphithéâtre A',
      organizerId: users[2].id,
      organizerPseudo: users[2].pseudo,
      category: EventCategory.academic,
      participantCount: 89,
      maxCapacity: 150,
      status: EventStatus.upcoming,
    ),
    Event(
      id: 'event_4',
      title: 'Atelier Photographie Portrait',
      description:
          'Apprenez les techniques de portrait avec un photographe professionnel.',
      startTime: DateTime.now().add(const Duration(days: 7, hours: 15)),
      endTime: DateTime.now().add(const Duration(days: 7, hours: 18)),
      location: 'Studio Photo - Bâtiment C',
      organizerId: users[3].id,
      organizerPseudo: users[3].pseudo,
      category: EventCategory.culture,
      participantCount: 15,
      maxCapacity: 20,
      status: EventStatus.upcoming,
    ),
    Event(
      id: 'event_5',
      title: 'Hackathon 48h',
      description:
          'Hackathon de 48h sur le thème du développement durable. Formez vos équipes et venez coder !',
      startTime: DateTime.now().add(const Duration(days: 15)),
      endTime: DateTime.now().add(const Duration(days: 17)),
      location: 'Salle Informatique - Bâtiment B',
      organizerId: currentUser.id,
      organizerPseudo: currentUser.pseudo,
      category: EventCategory.technology,
      participantCount: 42,
      maxCapacity: 60,
      status: EventStatus.upcoming,
    ),
    Event(
      id: 'event_6',
      title: 'Journée Portes Ouvertes',
      description:
          'Venez découvrir notre campus et rencontrer les étudiants et professeurs.',
      startTime: DateTime.now().subtract(const Duration(days: 5)),
      endTime: DateTime.now().subtract(const Duration(days: 5, hours: -8)),
      location: 'Campus Principal',
      organizerId: users[4].id,
      organizerPseudo: users[4].pseudo,
      category: EventCategory.other,
      participantCount: 312,
      status: EventStatus.completed,
      averageRating: 4.5,
    ),
  ];

  // Helper methods
  static User getUserById(String id) {
    return users.firstWhere((user) => user.id == id, orElse: () => currentUser);
  }

  static Community getCommunityById(String id) {
    return communities.firstWhere((comm) => comm.id == id);
  }

  static Event getEventById(String id) {
    return events.firstWhere((event) => event.id == id);
  }
}
