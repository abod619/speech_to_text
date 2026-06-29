import 'package:animations/camera_translation_page.dart';
import 'package:animations/speechToText.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyConverterState(),
      // MyConverterState()
    );
  }
}

class AnimtedClipPath extends StatefulWidget {
  const AnimtedClipPath({
    super.key,
  });

  @override
  State<AnimtedClipPath> createState() => _AnimtedClipPathState();
}

class _AnimtedClipPathState extends State<AnimtedClipPath> with SingleTickerProviderStateMixin{

  final colors = const [
    ColorModel(colors: Color(0xffA232b8), alignment: Alignment.bottomCenter),
    ColorModel(colors: Color(0xffDBDBDB), alignment: Alignment.bottomRight),
    ColorModel(colors: Color(0xffA8E0FF), alignment: Alignment.topRight),
    ColorModel(colors: Color(0xffB08EA2), alignment: Alignment.bottomLeft),
    ColorModel(colors: Color(0xffFA9DE7), alignment: Alignment.topLeft),
    ColorModel(colors: Color(0xffF0C0B6), alignment: Alignment.center),
    ColorModel(colors: Color(0xffC8B8E3), alignment: Alignment.bottomRight),
    ColorModel(colors: Color(0xffB6F0EB), alignment: Alignment.centerLeft),

  ];

  late AnimationController animtionController;

  late ColorModel currentColor;
  late ColorModel prevColor;
  @override
  void initState() {
    super.initState();
    currentColor = colors.first;
    prevColor = colors.last;
    animtionController = AnimationController(vsync: this, duration:const  Duration(milliseconds: 500));
  }

  @override
  void dispose(){
    super.dispose();
    animtionController.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
                
                   Container(
                  height: MediaQuery.of(context).size.height * .6,
                  color: prevColor.colors,
                  width: double.infinity,
                  ),
               

                AnimatedBuilder(
                  animation: animtionController,
                  builder: (context, _) {
                    return ClipPath(
                      clipper: CustomPath(value: animtionController.value,alignment: currentColor.alignment),
                      child: Container(
                      height: MediaQuery.of(context).size.height * .6,
                      color: currentColor.colors,
                      width: double.infinity,
                      ),
                    );
                  }
                ),
              ],
          ),
            SizedBox(height: 25,),
            Expanded(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              itemCount: colors.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: (){
                    currentColor = colors[index];
                    animtionController.forward(from: 0).whenComplete((){
                      prevColor = currentColor;
                      setState(() {
                        
                      });
                    });
                  },
                  child: GridViewItem(
                    colors[index].colors
                  ),
                );
              },
              ),
              
            ),)
        ],
      )
    );
  }
}


class GridViewItem extends StatelessWidget{
  const  GridViewItem(this.colors, {Key? key}) : super(key: key);

  final Color colors;

  @override
  Widget build(BuildContext context){
    return CircleAvatar(
      backgroundColor: colors,
    );
  }
}


class ColorModel {
  final Color colors;
  final Alignment alignment;

  const ColorModel({required this.colors, required this.alignment});
}



class CustomPath extends CustomClipper<Path>{
  final double value;
  final Alignment alignment;

  CustomPath({super.reclip, required this.value,required this.alignment});
  @override
  Path getClip(Size size) {
    Path path = Path();
    if(alignment == Alignment.bottomCenter){
buildPath(path, size, Offset(200,200));
    }else if(alignment == Alignment.bottomRight){
      buildPath(path, size, Offset(2, 3));
    }
    return path;
  }

  void buildPath(Path path, Size size, Offset offset) {
     path.addOval(Rect.fromCenter(center: offset, width: size.width * 2 * value, height: size.height * 2 * value));
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    
    return true;
  }

  
}