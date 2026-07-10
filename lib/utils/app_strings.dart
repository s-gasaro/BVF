class AppStrings {
  static const Map<String, Map<String, String>> _values = {
    // key : { 'en': English, 'fr': French }
    'welcome': {'en': 'Welcome to BVF', 'fr': 'Bienvenue sur BVF'},
    'email': {'en': 'Email', 'fr': 'E-mail'},
    'password': {'en': 'Password', 'fr': 'Mot de passe'},
    'login': {'en': 'Log in', 'fr': 'Se connecter'},
    'wrong_details': {
      'en': 'Wrong details — or sign up to join BVF',
      'fr': 'Identifiants incorrects — ou inscrivez-vous sur BVF'
    },
    'no_account': {'en': 'New here? Sign up', 'fr': 'Nouveau ? Inscrivez-vous'},
    'join_bvf': {'en': 'Join BVF', 'fr': 'Rejoindre BVF'},
    'full_name': {'en': 'Full name', 'fr': 'Nom complet'},
    'name_required': {'en': 'Name is required', 'fr': 'Le nom est requis'},
    'valid_email': {
      'en': 'Enter a valid email (e.g. name@example.com)',
      'fr': 'Entrez un e-mail valide (ex. nom@exemple.com)'
    },
    'password_rule': {
      'en': 'At least 6 characters, 1 capital letter and 1 number',
      'fr': 'Au moins 6 caractères, 1 majuscule et 1 chiffre'
    },
    'i_am_a': {'en': 'I am a', 'fr': 'Je suis un(e)'},
    'athlete': {'en': 'Athlete', 'fr': 'Athlète'},
    'team_club': {'en': 'Team / Club', 'fr': 'Équipe / Club'},
    'signup': {'en': 'Sign up', 'fr': "S'inscrire"},

    // Tabs / titles
    'opportunities': {'en': 'Opportunities', 'fr': 'Opportunités'},
    'my_applications': {'en': 'My applications', 'fr': 'Mes candidatures'},
    'my_profile': {'en': 'My profile', 'fr': 'Mon profil'},
    'browse': {'en': 'Browse', 'fr': 'Explorer'},
    'my_apps': {'en': 'My apps', 'fr': 'Mes cand.'},
    'profile': {'en': 'Profile', 'fr': 'Profil'},
    'my_opportunities': {'en': 'My opportunities', 'fr': 'Mes opportunités'},
    'post_opportunity': {'en': 'Post opportunity', 'fr': 'Publier une opportunité'},
    'my_roles': {'en': 'My roles', 'fr': 'Mes offres'},
    'post': {'en': 'Post', 'fr': 'Publier'},

    // Profile
    'my_skills': {'en': 'My skills', 'fr': 'Mes compétences'},
    'skills_hint': {
      'en': 'Add your sport skills to get matched with opportunities.',
      'fr': 'Ajoutez vos compétences sportives pour être mis en relation.'
    },
    'no_skills': {'en': 'No skills yet.', 'fr': 'Aucune compétence pour le moment.'},
    'add_skill': {'en': 'Add a skill', 'fr': 'Ajouter une compétence'},
    'about_team': {'en': 'About your team', 'fr': 'À propos de votre équipe'},
    'about_team_hint': {
      'en': 'Tell athletes what your team or club is about.',
      'fr': 'Décrivez votre équipe ou club aux athlètes.'
    },
    'save_profile': {'en': 'Save profile', 'fr': 'Enregistrer le profil'},
    'verified': {'en': 'Verified', 'fr': 'Vérifié'},
    'not_verified': {'en': 'Not verified', 'fr': 'Non vérifié'},

    // Opportunities
    'opp_title': {'en': 'Opportunity title', 'fr': "Titre de l'opportunité"},
    'description': {'en': 'Description', 'fr': 'Description'},
    'required_skills': {'en': 'Required skills', 'fr': 'Compétences requises'},
    'separate_commas': {
      'en': 'Separate skills with commas',
      'fr': 'Séparez les compétences par des virgules'
    },
    'title_required': {'en': 'Title is required', 'fr': 'Le titre est requis'},
    'desc_required': {'en': 'Description is required', 'fr': 'La description est requise'},
    'add_one_skill': {'en': 'Add at least one skill', 'fr': 'Ajoutez au moins une compétence'},
    'posted': {'en': 'Opportunity posted!', 'fr': 'Opportunité publiée !'},
    'about_role': {'en': 'About this role', 'fr': 'À propos de ce rôle'},
    'apply_now': {'en': 'Apply now', 'fr': 'Postuler'},
    'application_sent': {'en': 'Application sent!', 'fr': 'Candidature envoyée !'},
    'match': {'en': 'match', 'fr': 'compatibilité'},
    'no_opps': {
      'en': 'No opportunities yet.\nCheck back soon!',
      'fr': 'Aucune opportunité pour le moment.\nRevenez bientôt !'
    },
    'no_applied': {
      'en': "You haven't applied to anything yet.\nBrowse opportunities to get started!",
      'fr': "Vous n'avez encore rien postulé.\nExplorez les opportunités pour commencer !"
    },
    'no_posted': {
      'en': "You haven't posted any opportunities yet.\nTap Post to add one!",
      'fr': "Vous n'avez publié aucune opportunité.\nAppuyez sur Publier pour en ajouter une !"
    },

    // Applicants
    'status': {'en': 'Status', 'fr': 'Statut'},
    'shortlist': {'en': 'Shortlist', 'fr': 'Présélectionner'},
    'interview': {'en': 'Interview', 'fr': 'Entretien'},
    'accept': {'en': 'Accept', 'fr': 'Accepter'},
    'reject': {'en': 'Reject', 'fr': 'Refuser'},
    'no_applicants': {'en': 'No applicants yet.', 'fr': 'Aucun candidat pour le moment.'},

    // Admin
    'admin_verify': {'en': 'Admin — Verify teams', 'fr': 'Admin — Vérifier les équipes'},
    'verify': {'en': 'Verify', 'fr': 'Vérifier'},
    'no_teams': {'en': 'No teams to verify yet.', 'fr': 'Aucune équipe à vérifier.'},

    'delete': {'en': 'Delete', 'fr': 'Supprimer'},
    'cancel': {'en': 'Cancel', 'fr': 'Annuler'},
    'delete_opp': {'en': 'Delete opportunity?', 'fr': "Supprimer l'opportunité ?"},
  };

  static String get(String key, String lang) {
    return _values[key]?[lang] ?? _values[key]?['en'] ?? key;
  }
}