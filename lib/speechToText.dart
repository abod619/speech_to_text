import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'camera_translation_page.dart';

class MyConverterState extends StatefulWidget {
  const MyConverterState({super.key});

  @override
  State<MyConverterState> createState() => _MyConverterStateState();
}

class _MyConverterStateState extends State<MyConverterState> {
  bool startRecord = false;
  final SpeechToText speech= SpeechToText();
  bool isAvailable = false;
  var text = 'Press the mic button to start recording speech';

  @override
  void initState() {
    make();
    // TODO: implement initState
    super.initState();
  }

  make() async{
    
    
   isAvailable = await speech.initialize();

   setState(() {
     
   });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: Center(
          child: Text(
          'Speech to Text',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white
          
          ),),
        ),),

        body: Padding(padding: EdgeInsets.all(28),
        child: Center(
          child: Text('$text', textAlign: TextAlign.center, style: TextStyle(
            fontSize: 22, 
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),),
        ),
        
        ),

        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 80),
                  child: AvatarGlow(
                    animate: startRecord,
                    glowColor: Colors.blue,
                    child: GestureDetector(
                      onTapDown: (value) {
                        setState(() {
                          startRecord = true;
                        });
                        if (isAvailable) {
                          speech.listen(
                            onResult: (value) {
                              setState(() {
                                text = value.recognizedWords;
                              });
                            },
                          );
                        }
                      },
                      onTapUp: (value) {
                        setState(() {
                          startRecord = false;
                        });
                        speech.stop();
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Icon(
                            startRecord ? Icons.mic : Icons.mic_none_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CameraTranslationPage(),
                  ),
                );
              },
              child: const Text('Translate'),
            ),
          ],
        ),
    ); 
  }
}