import 'package:chatapp/constants.dart';
import 'package:chatapp/models/messages.dart';
import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.message});
final Messages message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
        padding: EdgeInsets.only(left: 16,right: 32,top: 32,bottom: 32),
        decoration: BoxDecoration(
        color: Kprimarycolor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomRight: Radius.circular(32),
          ),
        ),
      child: Text(message.message,style: TextStyle(color: Colors.white),),
      
      ),
    );
  }
}

class ChatBubble2 extends StatelessWidget {
  const ChatBubble2({super.key, required this.message});
final Messages message;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
        padding: EdgeInsets.only(left: 16,right: 32,top: 32,bottom: 32),
        decoration: BoxDecoration(
        color: ksecondcolor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(32),
            topRight: Radius.circular(32),
            bottomLeft: Radius.circular(32),
          ),
        ),
      child: Text(message.message,style: TextStyle(color: Colors.white),),
      
      ),
    );
  }
}