enum LearnContentType {
  toolGuide,
  glossary;

  static LearnContentType fromJson(String value) {
    switch (value) {
      case 'tool_guide':
        return LearnContentType.toolGuide;
      case 'glossary':
        return LearnContentType.glossary;
      default:
        throw FormatException('Unknown Learn content type: $value');
    }
  }

  String toJson() => switch (this) {
        LearnContentType.toolGuide => 'tool_guide',
        LearnContentType.glossary => 'glossary',
      };
}
