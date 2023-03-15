import 'package:card_loading/card_loading.dart';
import'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:talk/services/providers.dart';

class LoadingChatListTile extends StatelessWidget {
  const LoadingChatListTile({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: IconButton(
        onPressed: () {
          Provider.of<HideNavigationBar>(context, listen: false).change(false);
          Navigator.pop(context);
        },
        icon: Icon(
          Icons.adaptive.arrow_back,
          color: Colors.green,
        ),
      ),
      title: Builder(
        builder: (context) {
          var size = MediaQuery.of(context).size;
          return CardLoading(
            height: size.height * 0.01,
            animationDuration: const Duration(seconds: 1),
            width: size.width * 0.8,
          );
        },
      ),
    );
  }
}