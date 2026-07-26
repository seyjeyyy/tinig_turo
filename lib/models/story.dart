class Story {
  final String id;
  final String title;
  final String gradeLevel;
  final String content;
  final String audioGuidePath;
  final String imageAsset;

  const Story({
    required this.id,
    required this.title,
    required this.gradeLevel,
    required this.content,
    required this.audioGuidePath,
    this.imageAsset = '',
  });
}