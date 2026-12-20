typedef ToolRunner = String Function(String input);

class ToolDefinition {
  const ToolDefinition({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.example,
    required this.run,
  });

  final String id;
  final String name;
  final String description;
  final String category;
  final String example;
  final ToolRunner run;
}
