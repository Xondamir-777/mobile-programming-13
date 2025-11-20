import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MessagePage extends StatefulWidget {
  const MessagePage({super.key});
  


  @override
  State<MessagePage> createState() => _MessagePageState();
}

class _MessagePageState extends State<MessagePage> {
  final TextEditingController _newMessageController = TextEditingController();
  String _newMessage = '';
  bool _isSending = true;
  String docId = '';

  Future<void> sendMessage(String user, String text) async {
    
  // ScaffoldMessenger.of(context).showSnackBar(
  // SnackBar(content: Text('Message: $text by $user, sent!')),
  // );
  await FirebaseFirestore.instance
      .collection('week13')
      // .doc('week13')
      // .collection('messages')
      .add({
        'M_text': text.trim(),
        'User_email': user.trim(),
        'time': FieldValue.serverTimestamp(),
  });
  }

  Stream<QuerySnapshot> getMessages() {
  return FirebaseFirestore.instance
      .collection('week13')
      // .doc('week13')
      // .collection('messages')
      .orderBy('time', descending: false)
      .snapshots();
  }


  Future<void> update(String docId, String newMessage) async {
  await FirebaseFirestore.instance
      .collection('week13')
      .doc(docId)
      .update({
        'M_text': newMessage.trim(),
      })
      .then((_) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Document successfully updated!')),
        ))
      .catchError((error) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to update document: $error')),
        ));
  }

  Future<void> delete(String docId) async {
  await FirebaseFirestore.instance
      .collection('week13')
      .doc(docId)
      .delete()
      .then((_) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Document successfully deleted!')),
        ))
      .catchError((error) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to delete document: $error')),
      ));
  }

  @override
  Widget build(BuildContext context) {
    final Map arguments = ModalRoute.of(context)!.settings.arguments as Map;
    final String email = arguments['email'];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
      ),
      body:  Center(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Expanded(
      child: StreamBuilder<QuerySnapshot>(
        stream: getMessages(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final msg = docs[index];
              return ListTile(
                title: Text("${msg['M_text']}", style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Row(children: [Text("${msg['User_email']}"),
                SizedBox(width: 100),
                ElevatedButton(onPressed: () {
                  setState(() {
                    _isSending = false;
                    _newMessageController.text = msg['M_text'];
                    docId = msg.id;
                  });
                }, 
                child: Text('Change message')),
                SizedBox(width: 10),
                ElevatedButton(onPressed: () {
                  delete(msg.id);
                  setState(() {});
                }, 
                child: Text('Delete message'))
                ]),
                trailing: msg['time'] != null
                    ? Text(msg['time'].toDate().toString())
                    : const Text(''),
              );
            },
          );
        },
      ),
    ),
              Text(email),
              TextField(
                controller: _newMessageController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'New Message',
                ),
              ),

              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _newMessage = _newMessageController.text;
                    
                    _newMessageController.clear();
                  });
                  if (!_isSending) {
                    update(docId, _newMessage);
                    _isSending = true;
                  } else {
                    sendMessage(email, _newMessage);
                  }
                },
                child: Text('${_isSending ? 'Send' : 'Update'}'),
              ),
            ],
          ),
        ),
      ),
      
    );
  }
}