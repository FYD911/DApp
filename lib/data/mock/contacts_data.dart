import '../models/demo_models.dart';

const demoIncomingLikes = ['person-0', 'person-1', 'person-2', 'person-3'];
const demoLikeNote = 'Ramen in Carlton? Tell me more.';
const demoSentLikes = [
  ('person-2', 'Liked your hiking photo · 2 days', 'Pending'),
  ('person-5', 'Liked your Sunday prompt · 4 days', 'Pending'),
  ('person-7', 'Rose sent · 1 week', 'Seen'),
];
const demoConnections = [
  ('person-0', 'Matched 3 days ago · Dating'),
  ('person-2', 'Matched last week · Marriage'),
];
const demoClosedConnections = [('person-6', 'Closed · chat ended')];
const demoMaybeLikes = [
  ('person-3', 'Saved 2 days ago', '5 days'),
  ('person-6', 'Saved 4 days ago', '3 days'),
];
const demoHiddenLikes = {
  'person-7': 'Hidden: contains a word you blocked',
  'chloe': 'Hidden: may be harmful',
};
const demoLikeReveal = ['person-1', 'person-4'];
const demoSecretAdmirers = ['person-2', 'person-5', 'ethan'];
const demoNewMatches = [
  'person-0',
  'person-1',
  'person-2',
  'person-3',
  'person-4',
];
const demoInbox = [
  ('person-0', 'Haha same! Which market?', '2m'),
  ('person-2', 'You: Saturday works for me', '1h'),
  ('person-5', 'Voice note · 0:24', '3h'),
  ('person-6', 'Sent a photo', 'Tue'),
];
const demoContactMessages = <String, List<DemoMessage>>{
  'person-0': [
    DemoMessage(
      'Hi Ava! Your Opening Move got me: best meal this year was ramen in Carlton.',
      fromCurrentUser: true,
    ),
    DemoMessage(
      'Haha same! Which market do you go to?',
      fromCurrentUser: false,
    ),
    DemoMessage('Queen Vic on Saturdays. You?', fromCurrentUser: true),
    DemoMessage(
      'South Melbourne. Coffee there this weekend?',
      fromCurrentUser: false,
    ),
  ],
  'person-2': [
    DemoMessage('I’m free for a walk this weekend.', fromCurrentUser: false),
    DemoMessage('Saturday works for me', fromCurrentUser: true),
  ],
  'person-5': [DemoMessage('Voice note · 0:24', fromCurrentUser: false)],
  'person-6': [DemoMessage('Sent a photo', fromCurrentUser: false)],
};

const demoMatchSearch = [
  ('person-0', 'Dating · matched 3 days ago'),
  ('chloe', 'Friendship · matched last month'),
];

const demoArchivedChats = {
  'person-5': 'Archived 2 weeks ago',
  'person-7': 'Archived last month',
};

const demoCoachIdeas = {
  'Openers': [
    'Ask about her Opening Move: "What made that ramen the best of the year?"',
    'Pick up on hiking: "Any trails you are saving for summer?"',
  ],
  'Tone check': [
    'Sound curious: "What do you like about that market?"',
    'Keep the invitation low-pressure: "Would you be up for coffee sometime?"',
  ],
  'Date ideas': [
    'Meet at a Sunday market, then grab coffee nearby.',
    'Pick an easy walking trail and meet during the day.',
  ],
  'Recap': [
    'You both mentioned hiking and Sunday markets.',
    'The last message suggested coffee this weekend.',
  ],
};

const demoUnmatchedChats = {
  'person-3': 'Unmatched 4 days ago',
  'ethan': 'Unmatched 2 weeks ago',
};

const demoReplyQueue = [
  ('person-0', 'Waiting 2 days', 'Reply'),
  ('person-5', 'Waiting 4 days', 'Reply'),
  ('person-6', 'Waiting 6 days', 'End'),
];
