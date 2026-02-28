class OnboardingItem{
  final String image;
  final String title;
  final String description;

  OnboardingItem({
    required this.description,
    required this.title,
    required this.image, 
  });
}

final List<OnboardingItem> items = [
    OnboardingItem(
      description: 'Transformez vos lectures en savoir durable. Notez vos déclics et vos réflexions au fil des pages.', 
      title: 'Ne lisez plus jamais dans le vide', 
      image: 'assets/images/1.png'
    ),
    OnboardingItem(
      description: 'Plus besoin de feuilleter vos livres pour retrouver un passage. Organisez vos notes par thèmes ou chapitres pour y accéder instantanément', 
      title: 'Retrouvez vos lectures en un clin d\'œil', 
      image: 'assets/images/2.png'
    ),
    OnboardingItem(
      description: 'Commencez votre carnet de bord dès maintenant en ajoutant l|\'ouvrage sur votre table de chevet', 
      title: 'Prêt pour votre prochaine session ?', 
      image: 'assets/images/3.png'
    ),
  ];
