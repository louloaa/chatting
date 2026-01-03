import 'package:Chatting/constants.dart';
import 'package:Chatting/models/message.dart';
import 'package:flutter/material.dart';

class ChatBuble extends StatelessWidget {
  const ChatBuble({Key? key, required this.message}) : super(key: key);
  final Message message;
  @override
  Widget build(BuildContext context) {
    return Align(
  alignment: Alignment.centerLeft,
  child: IntrinsicWidth(
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Color(0xFF005C4B),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Text(
        message.message,
        style: TextStyle(color: Colors.white),
      ),
    ),
  ),
);

  }
}

class ChatBubles extends StatelessWidget {
  const ChatBubles({Key? key, required this.message}) : super(key: key);
  final Message message;
  @override
  Widget build(BuildContext context) {
    return Align(
  alignment: Alignment.centerRight,
  child: IntrinsicWidth(
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Color(0xFF202C33),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
          bottomLeft: Radius.circular(32),
        ),
      ),
      child: Text(
        message.message,
        style: TextStyle(color: Colors.white),
      ),
    ),
  ),
);

  }
}
