class GenderSelectionEntity {
  final String userMessage;
  final bool status;

  GenderSelectionEntity({
    required this.userMessage,
    required this.status,
  });

  GenderSelectionEntity copyWith({
    String? userMessage,
    bool? status,
  }) {
    return GenderSelectionEntity(
      userMessage: userMessage ?? this.userMessage,
      status: status ?? this.status,
    );
  }
}

