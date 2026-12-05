import '../models/onboarding_models.dart';

const onboardingScreens = <String, OnboardingScreen>{
  "ON-01": OnboardingScreen(
    title: "Dating to Marry",
    body: "Tell us who you are once, by voice. We find your people.",
    action: "Get started",
    next: "ON-04",
    symbol: "heart",
    fields: [
      OnboardingField("city", "Your city", AnswerKind.text, hint: "Melbourne"),
    ],
    alternatives: {
      "Join the waitlist": "ON-02",
      "I have an invite": "ON-03",
      "I already have an account": "ON-06",
    },
  ),
  "ON-02": OnboardingScreen(
    title: "You are on the list",
    body:
        "Dating to Marry opens in your city soon. We let people in by city and zone so every pool is healthy.",
    action: "I have an invite",
    next: "ON-03",
    symbol: "time",
    alternatives: {"Back to welcome": "ON-01"},
  ),
  "ON-03": OnboardingScreen(
    title: "Have an invite?",
    body: "Type the code from your invite, or open the link on this phone.",
    action: "Redeem invite",
    next: "ON-09",
    symbol: "gift",
    fields: [
      OnboardingField(
        "invite",
        "Invite code",
        AnswerKind.invite,
        hint: "AVA-7K2Q",
      ),
    ],
  ),
  "ON-04": OnboardingScreen(
    title: "Create your account",
    body: "By continuing you agree to our Terms and Privacy Policy.",
    action: "Continue with phone",
    next: "ON-05",
    symbol: "person",
    fields: [
      OnboardingField(
        "phone",
        "Phone number",
        AnswerKind.phone,
        hint: "+61 412 345 678",
      ),
    ],
    alternatives: {
      "Continue with email": "email",
      "Continue with Apple": "apple",
      "Continue with Google": "google",
    },
  ),
  "ON-05": OnboardingScreen(
    title: "Enter the code",
    body: "Enter the six-digit demo code below.",
    action: "Verify code",
    next: "ON-21",
    symbol: "shield",
    fields: [
      OnboardingField("otp", "6-digit code", AnswerKind.otp, hint: "481526"),
    ],
  ),
  "ON-06": OnboardingScreen(
    title: "Welcome back",
    body: "Log in the way you signed up.",
    action: "Continue with phone",
    next: "ON-23",
    symbol: "person",
    fields: [
      OnboardingField(
        "phone",
        "Phone number",
        AnswerKind.phone,
        hint: "+61 412 345 678",
      ),
    ],
  ),
  "ON-07": OnboardingScreen(
    title: "When’s your birthday?",
    body:
        "You must be 18 or older. Your age shows on your card, not your birth date.",
    action: "Continue",
    next: "ON-08",
    symbol: "calendar",
    fields: [
      OnboardingField(
        "birth",
        "Birth date",
        AnswerKind.birthDate,
        hint: "DD/MM/YYYY",
      ),
    ],
  ),
  "ON-08": OnboardingScreen(
    title: "Quick video selfie",
    body:
        "Turn your head slowly. Everyone completes this step. This demo uses a sample selfie.",
    action: "Check demo selfie",
    next: "ON-24",
    symbol: "camera",
    alternatives: {"Try the low-light result": "ON-19"},
  ),
  "ON-09": OnboardingScreen(
    title: "What are you looking for?",
    body: "Pick one or more. Each zone gets its own card.",
    action: "Continue",
    next: "ON-20",
    symbol: "heart",
    fields: [
      OnboardingField(
        "zones",
        "Zones",
        AnswerKind.multiple,
        options: ["Dating", "Marriage", "Friendship", "Communities"],
      ),
    ],
  ),
  "ON-10": OnboardingScreen(
    title: "Your voice interview",
    body:
        "What does a perfect Sunday look like for you? In this demo, type what you would say.",
    action: "Review my draft",
    next: "ON-11",
    symbol: "mic",
    fields: [
      OnboardingField(
        "sunday",
        "Your perfect Sunday",
        AnswerKind.text,
        hint: "Farmers market, a long walk by the bay…",
      ),
    ],
  ),
  "ON-11": OnboardingScreen(
    title: "Your draft profile",
    body: "Written from your interview. Nothing goes live until you approve.",
    action: "Approve draft",
    next: "ON-26",
    symbol: "person",
    fields: [
      OnboardingField(
        "bio",
        "About me",
        AnswerKind.text,
        hint: "Weekend market regular, bay walker…",
      ),
      OnboardingField(
        "goal",
        "Looking for",
        AnswerKind.text,
        hint: "Something real",
      ),
    ],
  ),
  "ON-12": OnboardingScreen(
    title: "Add your photos",
    body: "Choose 6 to 9 sample photos for your demo profile.",
    action: "Continue",
    next: "ON-13",
    symbol: "camera",
  ),
  "ON-13": OnboardingScreen(
    title: "At a party, you usually…",
    body: "No right or wrong answers. This shapes your matches.",
    action: "See my result",
    next: "ON-34",
    symbol: "heart",
    fields: [
      OnboardingField(
        "personality",
        "Choose the closest answer",
        AnswerKind.choice,
        options: [
          "Meet lots of new people",
          "Talk deeply with one or two",
          "Help the host",
          "Leave early, happily",
        ],
      ),
    ],
  ),
  "ON-14": OnboardingScreen(
    title: "Your preferences",
    body:
        "Strict means never show me others. Flexible means show me close matches too.",
    action: "Continue",
    next: "ON-31",
    symbol: "search",
    fields: [
      OnboardingField(
        "preference",
        "Match preferences",
        AnswerKind.choice,
        options: ["Strict", "Flexible"],
      ),
      OnboardingField(
        "distance",
        "Search radius",
        AnswerKind.choice,
        options: ["25 km", "50 km", "100 km"],
      ),
    ],
  ),
  "ON-15": OnboardingScreen(
    title: "Preview your cards",
    body: "Each zone card is published on its own.",
    action: "Publish profile",
    next: "complete",
    symbol: "heart",
    alternatives: {"Edit my profile": "ON-18"},
  ),
  "ON-16": OnboardingScreen(
    title: "How do you want to build your profile?",
    body: "Choose a voice interview or write your profile yourself.",
    action: "Build with voice",
    next: "ON-17",
    symbol: "mic",
    alternatives: {"Type my profile": "ON-18"},
  ),
  "ON-17": OnboardingScreen(
    title: "Before we listen",
    body: "Your voice is turned into text to write your profile.",
    action: "Continue",
    next: "ON-10",
    symbol: "mic",
    fields: [
      OnboardingField(
        "voice",
        "I agree to the demo voice consent",
        AnswerKind.consent,
      ),
    ],
    alternatives: {"Type my profile instead": "ON-18"},
  ),
  "ON-18": OnboardingScreen(
    title: "Your profile",
    body: "Write a few lines in your own words.",
    action: "Continue",
    next: "ON-26",
    symbol: "person",
    fields: [
      OnboardingField(
        "bio",
        "About me",
        AnswerKind.text,
        hint: "Weekend market regular…",
      ),
      OnboardingField(
        "goal",
        "Looking for",
        AnswerKind.text,
        hint: "Something real",
      ),
      OnboardingField(
        "sunday",
        "My perfect Sunday",
        AnswerKind.text,
        hint: "Market, long walk, dinner with friends",
      ),
    ],
  ),
  "ON-19": OnboardingScreen(
    title: "We could not confirm that",
    body:
        "The sample selfie did not match well enough. This happens with low light.",
    action: "Retry selfie",
    next: "ON-08",
    symbol: "camera",
    alternatives: {"Continue with verified demo selfie": "ON-24"},
  ),
  "ON-20": OnboardingScreen(
    title: "Our house rules",
    body:
        "Be yourself. Stay safe. Be respectful. Be proactive. Breaking these rules can limit or close your account.",
    action: "Continue",
    next: "ON-16",
    symbol: "shield",
    fields: [
      OnboardingField(
        "rules",
        "I agree to the house rules",
        AnswerKind.consent,
      ),
    ],
  ),
  "ON-21": OnboardingScreen(
    title: "Quick human check",
    body: "Something looked unusual on this network. Solve this to continue.",
    action: "Check answer",
    next: "ON-22",
    symbol: "shield",
    fields: [
      OnboardingField(
        "human",
        "What is 3 + 4?",
        AnswerKind.human,
        hint: "Enter the answer",
      ),
    ],
  ),
  "ON-22": OnboardingScreen(
    title: "This device needs a check",
    body:
        "We could not confirm this phone is safe. Run the simulated device check to continue.",
    action: "Run demo check",
    next: "ON-07",
    symbol: "shield",
  ),
  "ON-23": OnboardingScreen(
    title: "Add a passkey",
    body:
        "Sign in with your face or fingerprint. This demo saves your choice locally.",
    action: "Set up demo passkey",
    next: "ON-28",
    symbol: "shield",
    alternatives: {"Skip passkey": "ON-28"},
  ),
  "ON-24": OnboardingScreen(
    title: "We updated our terms",
    body:
        "The terms cover respectful conduct, safety and your privacy controls.",
    action: "Accept updated terms",
    next: "ON-25",
    symbol: "shield",
    fields: [
      OnboardingField(
        "terms",
        "I have read and accept the updated terms",
        AnswerKind.consent,
      ),
    ],
  ),
  "ON-25": OnboardingScreen(
    title: "Your privacy choices",
    body: "Needed to run the app is always on. Everything else is your choice.",
    action: "Save privacy choices",
    next: "ON-09",
    symbol: "shield",
    fields: [
      OnboardingField(
        "analytics",
        "Share optional analytics",
        AnswerKind.consent,
        required: false,
      ),
      OnboardingField(
        "tips",
        "Personalised coaching tips",
        AnswerKind.consent,
        required: false,
      ),
    ],
  ),
  "ON-26": OnboardingScreen(
    title: "How do you identify?",
    body: "Choose what you want to share on your cards.",
    action: "Save identity",
    next: "ON-27",
    symbol: "person",
    fields: [
      OnboardingField(
        "gender",
        "Gender",
        AnswerKind.choice,
        options: [
          "Woman",
          "Man",
          "Non-binary",
          "Self-describe",
          "Prefer not to say",
        ],
      ),
      OnboardingField(
        "orientation",
        "Orientation",
        AnswerKind.multiple,
        options: [
          "Straight",
          "Gay",
          "Lesbian",
          "Bisexual",
          "Queer",
          "Prefer not to say",
        ],
      ),
      OnboardingField("pronouns", "Pronouns", AnswerKind.text, hint: "she/her"),
    ],
  ),
  "ON-27": OnboardingScreen(
    title: "The basics",
    body: "Help people learn what matters to you.",
    action: "Continue",
    next: "ON-12",
    symbol: "person",
    fields: [
      OnboardingField(
        "lifestyle",
        "Lifestyle",
        AnswerKind.choice,
        options: ["Early bird", "Night owl", "It depends"],
      ),
      OnboardingField(
        "children",
        "Do you want children?",
        AnswerKind.choice,
        options: ["Yes", "No", "Open to it", "Prefer not to say"],
      ),
    ],
  ),
  "ON-28": OnboardingScreen(
    title: "New phone detected",
    body: "Approve this login with your demo code.",
    action: "Approve device",
    next: "ON-32",
    symbol: "shield",
    fields: [
      OnboardingField(
        "deviceCode",
        "6-digit code",
        AnswerKind.otp,
        hint: "481526",
      ),
    ],
  ),
  "ON-29": OnboardingScreen(
    title: "Welcome back, Zara",
    body: "You were away for 3 months. Your matches and chats are still here.",
    action: "Continue",
    next: "ON-33",
    symbol: "heart",
  ),
  "ON-30": OnboardingScreen(
    title: "We are having trouble",
    body: "Something on our side is down. Your demo data is safe.",
    action: "Retry connection",
    next: "ON-29",
    symbol: "time",
  ),
  "ON-31": OnboardingScreen(
    title: "Invite friends for honest feedback",
    body: "Optional. Up to 3 friends can see your draft and suggest changes.",
    action: "Preview my cards",
    next: "ON-15",
    symbol: "gift",
    fields: [
      OnboardingField(
        "feedback",
        "Friend’s email",
        AnswerKind.email,
        required: false,
      ),
    ],
  ),
  "ON-32": OnboardingScreen(
    title: "You already have an account",
    body:
        "We found an older account with this phone. Which one do you want to keep?",
    action: "Use existing account",
    next: "ON-36",
    symbol: "person",
    alternatives: {"Continue with this profile": "ON-36"},
  ),
  "ON-33": OnboardingScreen(
    title: "Two quick questions",
    body: "We need these before you can send likes.",
    action: "Save details",
    next: "complete",
    symbol: "person",
    fields: [
      OnboardingField(
        "goal",
        "What are you looking for?",
        AnswerKind.text,
        hint: "Long-term",
      ),
      OnboardingField(
        "children",
        "Do you want children?",
        AnswerKind.choice,
        options: ["Yes", "No", "Open to it"],
      ),
    ],
    alternatives: {"Simulate a connection problem": "ON-30"},
  ),
  "ON-34": OnboardingScreen(
    title: "Your type",
    body:
        "The Steady Heart. Warm, loyal and calm under pressure. You open up slowly and love deeply.",
    action: "Continue",
    next: "ON-35",
    symbol: "heart",
  ),
  "ON-35": OnboardingScreen(
    title: "Have you used dating apps before?",
    body: "Optional. We use this to tailor your tips and coaching.",
    action: "Continue",
    next: "ON-14",
    symbol: "heart",
    fields: [
      OnboardingField(
        "experience",
        "Dating app experience",
        AnswerKind.choice,
        options: ["Yes", "No", "Prefer not to say"],
      ),
      OnboardingField(
        "feedbackNotes",
        "What did not work?",
        AnswerKind.text,
        required: false,
      ),
    ],
  ),
  "ON-36": OnboardingScreen(
    title: "Is this still your number?",
    body: "Confirm the phone number you used to sign in.",
    action: "Yes, keep this number",
    next: "ON-29",
    symbol: "shield",
    alternatives: {"Use a different number": "ON-06"},
  ),
};
