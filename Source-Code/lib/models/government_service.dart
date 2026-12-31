class GovernmentService {
  const GovernmentService({
    required this.title,
    required this.category,
    required this.applicationType,
    required this.description,
    required this.eligibility,
    required this.procedure,
  });

  final String title;
  final String category;
  final String applicationType;
  final String description;
  final String eligibility;
  final List<String> procedure;
}

abstract final class GovernmentServiceDirectory {
  static const List<String> categories = [
    'All',
    'Identity & Travel',
    'Civil Records',
    'Revenue Services',
  ];

  static const List<String> applicationTypes = [
    'All',
    'Online',
    'In-Person',
    'Both',
  ];

  static const List<GovernmentService> services = [
    GovernmentService(
      title: 'Passport Application & Renewal',
      category: 'Identity & Travel',
      applicationType: 'Both',
      description: 'Apply for a new citizen passport or renew an existing passport with standard processing timelines.',
      eligibility: 'All citizens holding valid proof of identity, address, and date of birth.',
      procedure: [
        'Register on the official passport portal.',
        'Fill out the application form and schedule an appointment.',
        'Submit documents and biometrics at the nearest service center.',
        'Track dispatch status in working days.',
      ],
    ),
    GovernmentService(
      title: 'Birth & Death Certificate',
      category: 'Civil Records',
      applicationType: 'Online',
      description: 'Obtain certified digital or printed copies of official birth and death records.',
      eligibility: 'Immediate family members or authorized legal representatives.',
      procedure: [
        'Provide hospital or municipal registration details.',
        'Submit valid applicant identification proof.',
        'Download the verified certificate after official review.',
      ],
    ),
    GovernmentService(
      title: 'Income & Caste Certificate',
      category: 'Revenue Services',
      applicationType: 'In-Person',
      description: 'Official certificates required for scholarships, welfare schemes, and public examinations.',
      eligibility: 'Permanent residents meeting applicable annual income or category criteria.',
      procedure: [
        'Complete the online revenue department application.',
        'Upload address proof and supporting income/family records.',
        'Await verification by the local revenue officer.',
      ],
    ),
  ];
}
