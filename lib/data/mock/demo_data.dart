import '../models/demo_models.dart';

const _people = [
  (
    'Ava',
    27,
    'Melbourne',
    'Markets and long walks by the bay.',
    'Markets',
    'Cooking',
  ),
  (
    'Zara',
    29,
    'Melbourne',
    'I love a well-planned weekend away.',
    'Travel',
    'Photography',
  ),
  (
    'Liam',
    31,
    'Sydney',
    'Sunday mornings start at the bakery.',
    'Baking',
    'Running',
  ),
  (
    'Aisha',
    26,
    'Melbourne',
    'Happiest around a table full of friends.',
    'Hosting',
    'Books',
  ),
  (
    'Noah',
    30,
    'Brisbane',
    'I am always up for a coastal hike.',
    'Hiking',
    'Swimming',
  ),
  (
    'Mia',
    28,
    'Melbourne',
    'Pottery class is the best part of my week.',
    'Pottery',
    'Coffee',
  ),
  (
    'Omar',
    32,
    'Perth',
    'I spend my evenings trying new recipes.',
    'Cooking',
    'Music',
  ),
  (
    'Sofia',
    25,
    'Sydney',
    'Ask me about the last film I watched.',
    'Cinema',
    'Art',
  ),
  (
    'Isaac',
    29,
    'Adelaide',
    'I love visiting quiet bookshops.',
    'Books',
    'Cycling',
  ),
  (
    'Amara',
    30,
    'Canberra',
    'I grow herbs and make excellent tea.',
    'Gardening',
    'Tea',
  ),
  (
    'Eli',
    27,
    'Melbourne',
    'I like live music in small venues.',
    'Music',
    'Guitar',
  ),
  (
    'Leila',
    31,
    'Perth',
    'My dog chooses most of my weekend plans.',
    'Dogs',
    'Parks',
  ),
  (
    'Sam',
    28,
    'Hobart',
    'A cold swim makes any day better.',
    'Swimming',
    'Travel',
  ),
  (
    'Isla',
    26,
    'Adelaide',
    'My friends count on me for dessert.',
    'Baking',
    'Design',
  ),
  (
    'Hana',
    33,
    'Brisbane',
    'I volunteer at the community garden.',
    'Gardening',
    'Volunteering',
  ),
  (
    'Theo',
    34,
    'Sydney',
    'I make playlists for everything.',
    'Music',
    'Board games',
  ),
  (
    'Nadia',
    29,
    'Melbourne',
    'An afternoon at a gallery is my ideal date.',
    'Art',
    'Coffee',
  ),
  (
    'Adam',
    30,
    'Canberra',
    'I am learning to make my own pasta.',
    'Cooking',
    'Football',
  ),
  (
    'Ruby',
    27,
    'Hobart',
    'I collect old maps and love day trips.',
    'Maps',
    'Hiking',
  ),
  (
    'Daniel',
    35,
    'Perth',
    'I take my camera on every walk.',
    'Photography',
    'Nature',
  ),
];

final demoProfiles = List<DemoProfile>.unmodifiable(
  _people.indexed.map((entry) {
    final (index, (name, age, city, bio, first, second)) = entry;
    return DemoProfile(
      id: 'person-$index',
      name: name,
      age: age,
      city: city,
      bio: bio,
      photo: 'assets/portraits/photo-${index + 1}.jpg',
      interests: [first, second],
      prompt: 'Ask me about ${first.toLowerCase()}.',
    );
  }),
);

const demoMatches = ['person-0', 'person-5'];
const demoLikes = ['person-1', 'person-2', 'person-3'];
const demoChats = [
  DemoChat('person-0', [
    DemoMessage(
      'What is your favourite weekend market?',
      fromCurrentUser: true,
    ),
    DemoMessage('Queen Vic on Saturdays. You?', fromCurrentUser: false),
  ]),
];
const demoCommunities = [
  DemoCommunity(
    'Weekend Market Club',
    'Meet up for food and local stalls.',
    24,
  ),
  DemoCommunity('Coastal Walks', 'Easy walks along the bay.', 18),
];
final demoPlans = [
  DemoPlan(
    'Market coffee',
    'South Melbourne Market',
    DateTime(2027, 1, 16, 10),
  ),
  DemoPlan('Walk by the bay', 'St Kilda Pier', DateTime(2027, 1, 17, 15)),
];
const demoNotifications = [
  DemoNotification('New like', 'Zara liked your profile.'),
  DemoNotification('New message', 'Ava replied to your chat.'),
];

const onboardingZones = [
  ('Dating', 'Casual to exclusive', 'dating'),
  ('Serious & Marriage', 'Long-term, with family options', 'marriage'),
  ('Friendship', 'New in town, hobbies', 'friendship'),
  ('Communities', 'Groups, events, voice rooms', 'communities'),
];

const voiceQuestion = 'What does a perfect Sunday look like for you?';
const sampleVoiceResponse =
    'Farmers market, a long walk by the bay, then cooking for friends…';

const onboardingDraft = [
  ('bio', 'About me', 'Weekend market regular, bay walker, cooks for a crowd.'),
  ('goal', 'Looking for', 'Something real that could turn into forever.'),
  (
    'sunday',
    'Prompt: My perfect Sunday',
    'Market, long walk, friends round for dinner.',
  ),
];

const onboardingDraftAlternates = [
  'Usually found at the market or cooking with friends.',
  'A lasting relationship with someone kind and curious.',
  'Coffee at the market, a walk by the bay, and dinner with friends.',
];

const personalityOptions = [
  'Meet lots of new people',
  'Talk deeply with one or two',
  'Help the host',
  'Leave early, happily',
];

const onboardingPreferences = [
  ('age', 'Age', ['26 to 34', '25 to 40', '30 to 45'], true),
  (
    'distance',
    'Distance',
    ['Within 25 km', 'Within 50 km', 'Within 100 km'],
    false,
  ),
  ('intent', 'Intent', ['Long-term', 'Marriage', 'Open to exploring'], true),
  ('dealbreakers', 'Dealbreakers', ['Smoking', 'Drinking', 'None'], true),
];

const profileBuildChoices = [
  ('Talk to our AI', 'A 6-minute voice chat writes it for you'),
  ('Guided', 'We ask, you type'),
  ('Myself', 'Write everything by hand'),
  ('Human coach', 'Book a session, paid'),
];

const houseRules = [
  ('rules-self', 'Be yourself', 'Real photos, real age, your own words'),
  ('rules-safe', 'Stay safe', 'Meet in public, tell a friend'),
  ('rules-respect', 'Be respectful', 'No hate, no pressure, no pushing'),
  ('rules-proactive', 'Be proactive', 'Say hello, reply, end kindly'),
];

const termsChanges = [
  ('Event refunds', 'Automatic up to 24 hours before'),
  ('Coaching content', 'Now separate for each zone'),
];
