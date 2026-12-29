class StoryModel {
  const StoryModel({
    required this.title,
    required this.cover,
    required this.lesson,
    required this.category,
    required this.ages,
    required this.minutes,
    this.isFavorite = false,
    this.isDownloaded = false,
  });

  final String title;
  final String cover;
  final String lesson;
  final String category;
  final String ages;
  final int minutes;
  final bool isFavorite;
  final bool isDownloaded;
}

// Dummy data for now
const List<StoryModel> dummyStories = [
  StoryModel(
    title: 'Aarav and the Moon Kite',
    cover: 'assets/covers/kite.svg',
    lesson: 'Bravery',
    category: 'Bedtime',
    ages: '5 to 7',
    minutes: 6,
    isFavorite: true,
  ),
  StoryModel(
    title: "Mimi's Cloud Bakery",
    cover: 'assets/covers/bakery.svg',
    lesson: 'Kindness',
    category: 'Bedtime',
    ages: '3 to 5',
    minutes: 4,
  ),
  StoryModel(
    title: 'Dino Learns to Share',
    cover: 'assets/covers/dino.svg',
    lesson: 'Sharing',
    category: 'Adventure',
    ages: '3 to 5',
    minutes: 5,
  ),
  StoryModel(
    title: "Captain Pip's Ocean Map",
    cover: 'assets/covers/ocean.svg',
    lesson: 'Teamwork',
    category: 'Adventure',
    ages: '6 to 8',
    minutes: 8,
    isDownloaded: true,
  ),
  StoryModel(
    title: 'The Yeti Who Was Scared of Snow',
    cover: 'assets/covers/yeti.svg',
    lesson: 'Bravery',
    category: 'Adventure',
    ages: '4 to 6',
    minutes: 7,
    isFavorite: true,
  ),
  StoryModel(
    title: 'Luna Finds Her Howl',
    cover: 'assets/covers/howl.svg',
    lesson: 'Patience',
    category: 'Bedtime',
    ages: '5 to 7',
    minutes: 7,
    isFavorite: true,
    isDownloaded: true,
  ),
];
