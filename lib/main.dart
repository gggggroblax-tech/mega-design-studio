import 'package:flutter/material.dart';
import 'core/tool_definition.dart';
import 'data/tool_registry.dart';

void main() => runApp(const MegaDesignStudio());

class MegaDesignStudio extends StatelessWidget {
  const MegaDesignStudio({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Mega Design Studio', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, brightness: Brightness.light, scaffoldBackgroundColor: const Color(0xFFF8F9FC), colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B63D3), brightness: Brightness.light), cardTheme: CardThemeData(color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: const BorderSide(color: Color(0xFFE9EAF1)))), inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: const Color(0xFFF6F7FA), border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none))),
    home: const StudioHome(),
  );
}

class StudioHome extends StatefulWidget { const StudioHome({super.key}); @override State<StudioHome> createState()=>_StudioHomeState(); }
class _StudioHomeState extends State<StudioHome> {
  String query=''; String category='All';
  final categories=['All','Color','Measurement','Typography','Layout','Effects'];
  @override Widget build(BuildContext context) {
    final tools=toolRegistry.where((t)=>(category=='All'||t.category==category)&&(t.name.toLowerCase().contains(query.toLowerCase())||t.description.toLowerCase().contains(query.toLowerCase()))).toList();
    return Scaffold(appBar: AppBar(backgroundColor: const Color(0xFFF8F9FC), title: const Row(children:[Icon(Icons.auto_awesome_rounded,color:Color(0xFF5B63D3)),SizedBox(width:10),Text('Mega Design Studio',style:TextStyle(fontWeight:FontWeight.w800,letterSpacing:-.5))]), actions:[IconButton(onPressed:()=>showAboutDialog(context:context,applicationName:'Mega Design Studio',applicationVersion:'0.1.0',children:[const Text('A growing collection of practical design utilities.')]),icon:const Icon(Icons.info_outline_rounded))]),
      body: SafeArea(child: CustomScrollView(slivers:[
        SliverToBoxAdapter(child: Padding(padding:const EdgeInsets.fromLTRB(20,12,20,20),child:Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFFEDEEFF),Color(0xFFE9F5FF)]),borderRadius:BorderRadius.circular(24)),child:const Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('CREATE WITHOUT LIMITS',style:TextStyle(fontSize:11,fontWeight:FontWeight.w800,letterSpacing:1.5,color:Color(0xFF5B63D3))),SizedBox(height:10),Text('Your creative\nworkbench.',style:TextStyle(fontSize:30,height:1.12,fontWeight:FontWeight.w800,letterSpacing:-1.2,color:Color(0xFF202238))),SizedBox(height:8),Text('Useful little tools for big creative ideas.',style:TextStyle(color:Color(0xFF65677A),fontSize:14))])))),
        SliverToBoxAdapter(child:Padding(padding:const EdgeInsets.symmetric(horizontal:20),child:TextField(onChanged:(v)=>setState(()=>query=v),decoration:InputDecoration(hintText:'Search design tools...',prefixIcon:const Icon(Icons.search_rounded),suffixIcon:query.isEmpty?null:IconButton(onPressed:()=>setState(()=>query=''),icon:const Icon(Icons.close)),contentPadding:const EdgeInsets.symmetric(vertical:15))))),
        SliverToBoxAdapter(child:SizedBox(height:58,child:ListView.separated(padding:const EdgeInsets.symmetric(horizontal:20,vertical:12),scrollDirection:Axis.horizontal,itemCount:categories.length,separatorBuilder:(_,__)=>const SizedBox(width:8),itemBuilder:(context,i){final c=categories[i];final selected=c==category;return ChoiceChip(label:Text(c),selected:selected,onSelected:(_)=>setState(()=>category=c),showCheckmark:false,backgroundColor:Colors.white,selectedColor:const Color(0xFFE8E9FF),labelStyle:TextStyle(fontWeight:FontWeight.w600,color:selected?const Color(0xFF4F55B8):const Color(0xFF666879)));}))),
        SliverToBoxAdapter(child:Padding(padding:const EdgeInsets.fromLTRB(20,8,20,12),child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Text(category=='All'?'Explore tools':category,style:const TextStyle(fontSize:19,fontWeight:FontWeight.w800,letterSpacing:-.4)),Text('${tools.length} tools',style:const TextStyle(color:Color(0xFF85879A),fontSize:12,fontWeight:FontWeight.w600))]))),
        if(tools.isEmpty) const SliverToBoxAdapter(child:Padding(padding:EdgeInsets.all(32),child:Center(child:Text('No tools found. Try another search.')))) else SliverPadding(padding:const EdgeInsets.fromLTRB(20,0,20,28),sliver:SliverGrid(delegate:SliverChildBuilderDelegate((context,i)=>ToolCard(tool:tools[i]),childCount:tools.length),gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,crossAxisSpacing:12,mainAxisSpacing:12,childAspectRatio:1.12))),
      ])),
    );
  }
}

class ToolCard extends StatelessWidget { const ToolCard({super.key,required this.tool}); final ToolDefinition tool;
  IconData get icon=>switch(tool.category){'Color'=>Icons.palette_outlined,'Measurement'=>Icons.straighten_rounded,'Typography'=>Icons.text_fields_rounded,'Layout'=>Icons.grid_view_rounded,_=>Icons.blur_on_rounded};
  @override Widget build(BuildContext context)=>Card(child:InkWell(borderRadius:BorderRadius.circular(20),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>ToolPage(tool:tool))),child:Padding(padding:const EdgeInsets.all(15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Container(width:40,height:40,decoration:BoxDecoration(color:const Color(0xFFEDEEFF),borderRadius:BorderRadius.circular(13)),child:Icon(icon,color:const Color(0xFF5B63D3))),const Spacer(),Text(tool.name,style:const TextStyle(fontWeight:FontWeight.w800,fontSize:14)),const SizedBox(height:5),Text(tool.description,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:11.5,color:Color(0xFF85879A),height:1.3))]))));
}

class ToolPage extends StatefulWidget { const ToolPage({super.key,required this.tool}); final ToolDefinition tool; @override State<ToolPage> createState()=>_ToolPageState(); }
class _ToolPageState extends State<ToolPage> { late final TextEditingController controller; String? result; String? error;
  @override void initState(){super.initState();controller=TextEditingController(text:widget.tool.example);}
  @override void dispose(){controller.dispose();super.dispose();}
  void execute(){try{final value=widget.tool.run(controller.text);setState(() { result=value; error=null; });}on FormatException catch(e){setState(() { error=e.message; result=null; });}catch(_){setState(() { error='Please check your input format and try again.'; result=null; });}}
  @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(widget.tool.name)),body:ListView(padding:const EdgeInsets.all(20),children:[Text(widget.tool.description,style:const TextStyle(color:Color(0xFF77798A),fontSize:15)),const SizedBox(height:24),TextField(controller:controller,minLines:1,maxLines:3,decoration:InputDecoration(labelText:'Input',hintText:widget.tool.example,border:OutlineInputBorder(borderRadius:BorderRadius.circular(14)))),const SizedBox(height:12),FilledButton.icon(onPressed:execute,icon:const Icon(Icons.auto_awesome_rounded),label:const Text('Generate')),if(result!=null||error!=null)...[const SizedBox(height:20),Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(18),border:Border.all(color:const Color(0xFFE9EAF1))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(error==null?'RESULT':'CHECK INPUT',style:const TextStyle(fontSize:11,fontWeight:FontWeight.w800,letterSpacing:1,color:Color(0xFF77798A))),const SizedBox(height:12),SelectableText(result??error!,style:TextStyle(fontSize:15,height:1.6,color:error==null?const Color(0xFF25263A):Colors.red.shade700,fontWeight:FontWeight.w600)),if(result!=null)Align(alignment:Alignment.centerRight,child:TextButton.icon(onPressed:()=>ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Select and copy the result.'))),icon:const Icon(Icons.copy_rounded,size:16),label:const Text('Copy')))]))]]));
}
