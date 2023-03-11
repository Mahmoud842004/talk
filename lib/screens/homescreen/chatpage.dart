import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/services/adaptive%20and%20responsive/adaptivescafold.dart';
import 'package:talk/services/providers.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AdaptiveScafold(
      child: Column(
        children: [
          InkWell(
            child: const Center(
              child: Text('exit'),
            ),
            onTap: () {
              Provider.of<HideNavigationBar>(context,listen: false).change(false);
              Navigator.of(context).pop();
            },
          )
        ],
      ),
    );
  }
}
