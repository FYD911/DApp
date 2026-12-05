class DemoProfile {
  const DemoProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.photo,
    required this.bio,
    required this.interests,
    required this.prompt,
  });

  final String id;
  final String name;
  final int age;
  final String city;
  final String photo;
  final String bio;
  final List<String> interests;
  final String prompt;
}

class DemoMessage {
  const DemoMessage(this.text, {required this.fromCurrentUser});
  final String text;
  final bool fromCurrentUser;
}

class DemoChat {
  const DemoChat(this.profileId, this.messages);
  final String profileId;
  final List<DemoMessage> messages;
}

class DemoCommunity {
  const DemoCommunity(this.name, this.description, this.members);
  final String name;
  final String description;
  final int members;
}

class DemoPlan {
  const DemoPlan(this.title, this.place, this.startsAt);
  final String title;
  final String place;
  final DateTime startsAt;
}

class DemoNotification {
  const DemoNotification(this.title, this.body);
  final String title;
  final String body;
}
