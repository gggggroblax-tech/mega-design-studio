import 'package:flutter_test/flutter_test.dart';
import 'package:mega_design_studio/data/tool_registry.dart';

void main() {
  ToolDefinitionLike findTool(String id) {
    final tool = toolRegistry.firstWhere((item) => item.id == id);
    return ToolDefinitionLike(tool.run);
  }

  test('registry has unique stable IDs', () {
    final ids = toolRegistry.map((tool) => tool.id).toSet();
    expect(ids.length, toolRegistry.length);
    expect(toolRegistry.length, greaterThanOrEqualTo(10));
  });
  test('HEX inspector converts a color to RGB', () {
    expect(findTool('color.hex-inspector').run('#FFFFFF'), contains('RGB: 255, 255, 255'));
  });
  test('contrast checker recognizes black and white', () {
    expect(findTool('color.contrast').run('#000000, #FFFFFF'), contains('21.00:1'));
  });
  test('pixel conversion uses the supplied base size', () {
    expect(findTool('measure.px-rem').run('24, 16'), '1.5000rem');
  });
  test('aspect ratio is simplified', () {
    expect(findTool('measure.aspect-ratio').run('1920, 1080'), contains('16:9'));
  });
}

class ToolDefinitionLike {
  const ToolDefinitionLike(this.run);
  final String Function(String) run;
}
