import 'package:flutter/material.dart';
import 'package:pushnotification/pushnotification.dart';

class Formpage extends StatefulWidget {
  const Formpage({super.key});

  @override
  State<Formpage> createState() => _FormpageState();
}

class _FormpageState extends State<Formpage> {
  @override
  void initState() {
PushNotification Pushnotification=PushNotification();
Pushnotification.requestNotificationPermission();
Pushnotification.getFcmTocken();
    
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notification',style: TextStyle(
          color: Colors.black,fontSize: 36
        ),),
      ),
      body: Row(
        children: [
          Column(
            children: [
          
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 250,horizontal: 50),
                    child: Text('welcome to homepage',style: TextStyle(
                    color: Colors.red,fontSize: 26
                              )),
                  ),
                )
            ]
              ),
        ],
      )
          );
          
        
      
    
  }
}