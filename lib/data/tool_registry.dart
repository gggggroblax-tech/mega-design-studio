import 'dart:math' as math;
import '../core/tool_definition.dart';

String _parts(String input, int count) {
  final values = input.split(',').map((e) => e.trim()).toList();
  if (values.length != count || values.any((e) => e.isEmpty)) {
    throw FormatException('Enter $count comma-separated values.');
  }
  return values.join(',');
}

int _hex(String value) {
  var text = value.trim().replaceAll('#', '');
  if (text.length == 3) text = text.split('').map((c) => '$c$c').join();
  if (text.length != 6 || !RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(text)) {
    throw const FormatException('Use a valid HEX color, for example #4F46E5.');
  }
  return int.parse(text, radix: 16);
}

String _color(int value) => '#${value.toRadixString(16).padLeft(6, '0').toUpperCase()}';
double _linear(int channel) {
  final c = channel / 255;
  return c <= .04045 ? c / 12.92 : math.pow((c + .055) / 1.055, 2.4).toDouble();
}
double _luminance(int color) => .2126 * _linear((color >> 16) & 255) +
    .7152 * _linear((color >> 8) & 255) + .0722 * _linear(color & 255);

final List<ToolDefinition> toolRegistry = [
  ToolDefinition(id:'color.hex-inspector', name:'HEX color inspector', description:'Inspect HEX color and convert it to RGB.', category:'Color', example:'#4F46E5', run:(input) {
    final c = _hex(input); return 'HEX: ${_color(c)}\nRGB: ${(c >> 16) & 255}, ${(c >> 8) & 255}, ${c & 255}';
  }),
  ToolDefinition(id:'color.palette', name:'Color palette generator', description:'Generate a five-step monochrome palette.', category:'Color', example:'#4F46E5', run:(input) {
    final c = _hex(input); final r=(c>>16)&255, g=(c>>8)&255, b=c&255;
    return List.generate(5,(i){ final t=(i-2)*.16; int f(int v)=>(t>=0 ? v+(255-v)*t : v*(1+t)).round().clamp(0,255); return '${(i+1)*100}: ${_color((f(r)<<16)|(f(g)<<8)|f(b))}'; }).join('\n');
  }),
  ToolDefinition(id:'color.contrast', name:'Contrast ratio checker', description:'Check WCAG contrast ratio for two colors.', category:'Color', example:'#111827, #FFFFFF', run:(input) {
    final p=_parts(input,2).split(','); final a=_luminance(_hex(p[0])), b=_luminance(_hex(p[1])); final hi=math.max(a,b), lo=math.min(a,b); final ratio=(hi+.05)/(lo+.05);
    return 'Contrast ratio: ${ratio.toStringAsFixed(2)}:1\nAA normal text: ${ratio>=4.5 ? 'PASS' : 'FAIL'}\nAA large text: ${ratio>=3 ? 'PASS' : 'FAIL'}\nAAA normal text: ${ratio>=7 ? 'PASS' : 'FAIL'}';
  }),
  ToolDefinition(id:'color.gradient-css', name:'Gradient CSS generator', description:'Create a two-color linear gradient snippet.', category:'Color', example:'#4F46E5, #06B6D4', run:(input) {
    final p=_parts(input,2).split(','); final a=_color(_hex(p[0])), b=_color(_hex(p[1])); return 'background: linear-gradient(135deg, $a 0%, $b 100%);';
  }),
  ToolDefinition(id:'measure.px-rem', name:'PX to REM converter', description:'Convert pixels to rem using a base font size.', category:'Measurement', example:'24, 16', run:(input) {
    final p=_parts(input,2).split(','); final px=double.parse(p[0]), base=double.parse(p[1]); if(base<=0) throw const FormatException('Base size must be greater than zero.'); return '${(px/base).toStringAsFixed(4)}rem';
  }),
  ToolDefinition(id:'measure.aspect-ratio', name:'Aspect ratio calculator', description:'Reduce width and height to a simplified ratio.', category:'Measurement', example:'1920, 1080', run:(input) {
    final p=_parts(input,2).split(','); final w=int.parse(p[0]), h=int.parse(p[1]); if(w<=0||h<=0) throw const FormatException('Dimensions must be positive.'); int gcd(int a,int b)=>b==0?a:gcd(b,a%b); final d=gcd(w,h); return 'Ratio: ${w~/d}:${h~/d}\nDecimal: ${(w/h).toStringAsFixed(4)}';
  }),
  ToolDefinition(id:'type.scale', name:'Typography scale', description:'Build a modular type scale from a base size.', category:'Typography', example:'16, 1.25, 6', run:(input) {
    final p=_parts(input,3).split(','); final base=double.parse(p[0]), ratio=double.parse(p[1]), count=int.parse(p[2]); if(base<=0||ratio<=1||count<1||count>12) throw const FormatException('Use base > 0, ratio > 1, and count from 1 to 12.'); return List.generate(count,(i)=>'H${i+1}: ${(base*math.pow(ratio,i+1)).toStringAsFixed(1)} px').join('\n');
  }),
  ToolDefinition(id:'layout.spacing-scale', name:'Spacing scale', description:'Generate a consistent spacing token scale.', category:'Layout', example:'4, 8', run:(input) {
    final p=_parts(input,2).split(','); final base=double.parse(p[0]), factor=double.parse(p[1]); if(base<=0||factor<=1) throw const FormatException('Use a positive base and factor greater than 1.'); return List.generate(8,(i)=>'space-${i+1}: ${(base*math.pow(factor,i)).toStringAsFixed(1)} px').join('\n');
  }),
  ToolDefinition(id:'layout.radius-tokens', name:'Border radius tokens', description:'Generate a reusable radius scale.', category:'Layout', example:'4, 4', run:(input) {
    final p=_parts(input,2).split(','); final base=double.parse(p[0]), step=double.parse(p[1]); if(base<0||step<=0) throw const FormatException('Use a non-negative base and positive step.'); return List.generate(8,(i)=>'radius-${i+1}: ${(base+step*i).toStringAsFixed(1)} px').join('\n');
  }),
  ToolDefinition(id:'effects.box-shadow', name:'Box shadow CSS', description:'Generate a clean CSS box-shadow value.', category:'Effects', example:'0, 8, 24, 0.12', run:(input) {
    final p=_parts(input,4).split(','); final x=double.parse(p[0]), y=double.parse(p[1]), blur=double.parse(p[2]), opacity=double.parse(p[3]); if(blur<0||opacity<0||opacity>1) throw const FormatException('Blur must be non-negative and opacity between 0 and 1.'); return 'box-shadow: ${x}px ${y}px ${blur}px rgba(0, 0, 0, ${opacity.toStringAsFixed(2)});';
  }),
];
