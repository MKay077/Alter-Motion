/// Versioned Terms of Service. DRAFT: must be reviewed by a qualified
/// professional before release. Bump [termsVersion] on any material change;
/// users will then be asked to accept again (projects are never touched).
const String termsVersion = '1.0';

const String disclaimerTitle = 'About Alter Motion';
const String disclaimerBody =
    'Alter Motion is made with the assistance of artificial intelligence and is still under development. '
    'We cannot promise complete stability or that every feature will work perfectly at all times.\n\n'
    'We sincerely apologize for any issues, bugs, crashes, or inconvenience you may experience while using the application.\n\n'
    'Thank you for your patience and understanding as Alter Motion continues to improve.';

class TermsSection {
  final String heading, body;
  const TermsSection(this.heading, this.body);
}

const List<TermsSection> termsSections = [
  TermsSection('1. Using Alter Motion',
      'Alter Motion is a video editing and motion graphics application by MorKage. You may use it for lawful personal or professional projects.'),
  TermsSection('2. Your responsibilities',
      'You are responsible for the media you import and the content you create. Only use media, fonts, music and other assets you have the right to use.'),
  TermsSection('3. Ownership of your projects and media',
      'Your projects, media and exported videos belong to you. Alter Motion does not claim ownership of them. Project files are stored on your device.'),
  TermsSection('4. AI-assisted features',
      'Some features may use artificial intelligence. AI output can be wrong or incomplete, so review it before relying on it. Suggestions are not edits until you confirm them. If a feature sends information to an external AI service, the app will tell you first. The core editor works without AI or an internet connection.'),
  TermsSection('5. Third-party services and libraries',
      'Alter Motion may use third-party libraries and platform services, which are subject to their own licences and terms.'),
  TermsSection('6. Limitations',
      'Alter Motion is under development. Features may change, be incomplete, or contain bugs. Keep your own backups of important media and projects.'),
  TermsSection('7. Updates',
      'Updates may add, change or remove features. Ordinary updates will not delete your projects. If these terms change materially, you will be asked to review and accept the new version.'),
  TermsSection('8. Suspension or termination',
      'Access may be suspended or ended where these terms are seriously breached or where required by law.'),
  TermsSection('9. Disclaimers and liability',
      'To the extent permitted by applicable law, Alter Motion is provided "as is" without warranties, and MorKage is not liable for losses arising from its use. Your local laws may give you rights that cannot be limited.'),
];
