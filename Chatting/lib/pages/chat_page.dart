import 'package:Chatting/constants.dart';
import 'package:Chatting/models/message.dart';
import 'package:Chatting/widgets/chat_buble.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ChatPage extends StatelessWidget {
  static String id = 'ChatPage';

  final _controller = ScrollController();

  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollections,
  );

  TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)!.settings.arguments;

    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy(kCreatedAt, descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<Message> messagesList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            messagesList.add(Message.fromJson(snapshot.data!.docs[i]));
          }

          return Scaffold(
            backgroundColor: Color(0xFF121B22), // whole page black
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.black,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(klogo, height: 50),
                  Text(
                    'chat',
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'pacifico',
                    ),
                  ),
                ],
              ),
              centerTitle: true,
            ),

            body: Container(
              decoration: BoxDecoration(
                color:Color.fromARGB(255, 6, 11, 15),
                image: DecorationImage(
                  image: AssetImage("assets/images/bac.png"),
                  fit: BoxFit.cover,
                  opacity: 0.25, // softer background
                ),
              ),

              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      reverse: true,
                      controller: _controller,
                      itemCount: messagesList.length,
                      itemBuilder: (context, index) {
                        return messagesList[index].id == email
                            ? ChatBuble(message: messagesList[index])
                            : ChatBubles(message: messagesList[index]);
                      },
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      style: TextStyle(color: Colors.white), // text color white
                      controller: controller,

                      onSubmitted: (data) {
                        messages.add({
                          KeyMessage: data,
                          kCreatedAt: DateTime.now(),
                          'id': email,
                        });
                        controller.clear();
                        _controller.animateTo(
                          0,
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeIn,
                        );
                      },

                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Color(0xFF1F2C34), // semi-transparent box

                        hintText: 'Send Message',
                        hintStyle: TextStyle(color: Colors.white),

                        // Send icon with background
                        suffixIcon: Container(
                          margin: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Color(0xFF00A884),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: Icon(Icons.send, color: Colors.white),
                            onPressed: () {
                              if (controller.text.isNotEmpty) {
                                messages.add({
                                  KeyMessage: controller.text,
                                  kCreatedAt: DateTime.now(),
                                  'id': email,
                                });
                                controller.clear();
                                _controller.animateTo(
                                  0,
                                  duration: Duration(milliseconds: 500),
                                  curve: Curves.easeIn,
                                );
                              }
                            },
                          ),
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
