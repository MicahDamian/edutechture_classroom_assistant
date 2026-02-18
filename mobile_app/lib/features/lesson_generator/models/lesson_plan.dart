class LessonPlan {
  final List<String> objectives;
  final String introduction;
  final String activities;
  final List<String> assessment;
  final String summary;

  LessonPlan({
    required this.objectives,
    required this.introduction,
    required this.activities,
    required this.assessment,
    required this.summary,
  });

  factory LessonPlan.fromJson(Map<String, dynamic> json) {
    return LessonPlan(
      objectives: List<String>.from(json['objectives'] ?? []),
      introduction: json['introduction'] ?? '',
      activities: json['activities'] ?? '',
      assessment: List<String>.from(json['assessment'] ?? []),
      summary: json['summary'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'objectives': objectives,
      'introduction': introduction,
      'activities': activities,
      'assessment': assessment,
      'summary': summary,
    };
  }
}
