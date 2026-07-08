import 'dart:convert';

import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:speech_to_text/speech_to_text.dart';

import 'camera_translation_page.dart';
import 'video_page.dart';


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
  // إرسال النص إلى Webhook في n8n
Future<void> sendToN8N(String speechText) async {

  // طباعة النص الذي تم التعرف عليه من الميكروفون
  print("Speech Text = $speechText");

  // رابط الـ Webhook
  final url = Uri.parse(
    'http://10.0.2.2:5678/webhook-test/speech',
  );

  try {

    // إرسال طلب POST إلى n8n
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "text": speechText,
      }),
    );

    // -----------------------------
    // طباعة معلومات الاستجابة للتأكد منها
    // -----------------------------
    print("Status Code: ${response.statusCode}");
    print("Headers: ${response.headers}");
    print("Body >>> ${response.body} <<<");

    // إذا لم يكن الطلب ناجحاً
    if (response.statusCode != 200) {
      print("Request Failed");
      return;
    }

    // --------------------------------------------
    // تحويل JSON القادم من الـ Webhook إلى List
    // لأن الريسبونس عبارة عن:
    //
    // [
    //   {
    //     "id":4,
    //     "word":"yes",
    //     "video_url":"....."
    //   }
    // ]
    // --------------------------------------------
    final List data = jsonDecode(response.body);

    print(data);

    // التأكد أن القائمة ليست فارغة
    if (data.isEmpty) {
      print("No Data Returned");
      return;
    }

    // استخراج رابط الفيديو
    String videoUrl = data[0]["video_url"];

    print("Video URL = $videoUrl");

    // الانتقال إلى صفحة الفيديو مع إرسال الرابط
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPage(
          videoUrl: videoUrl,
        ),
      ),
    );

  } catch (e) {

    // في حال حدوث أي خطأ
    print("Error : $e");

  }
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