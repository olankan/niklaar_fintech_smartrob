class UserEntity {
  final String? id;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? profileId;
  final bool? isVerified;

  const UserEntity({
    this.id,
    this.email,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.profileId,
    this.isVerified,
  });

  factory UserEntity.empty() => const UserEntity();
}
