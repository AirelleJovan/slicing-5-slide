class UserModel {
  final String fullName;
  final String email;
  final String? avatarUrl;
  final String? phoneNumber;
  final String? bio;

  UserModel({
    required this.fullName,
    required this.email,
    this.avatarUrl,
    this.phoneNumber,
    this.bio,
  });

  UserModel copyWith({
    String? fullName,
    String? email,
    String? avatarUrl,
    String? phoneNumber,
    String? bio,
  }) {
    return UserModel(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      bio: bio ?? this.bio,
    );
  }

  // Helper factory for fallback/guest profiles
  factory UserModel.guest() {
    return UserModel(
      fullName: 'Alex Rivers',
      email: 'alex.rivers@startup.io',
      avatarUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200',
      phoneNumber: '+1 (555) 019-2834',
      bio:
          'Product Designer & Coffee Enthusiast. Crafting intuitive user interfaces and solving visual puzzles.',
    );
  }
}
