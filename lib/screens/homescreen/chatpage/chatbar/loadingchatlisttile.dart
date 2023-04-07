import 'package:card_loading/card_loading.dart';
import'package:flutter/material.dart';


class LoadingChatListTile extends StatelessWidget {
  const LoadingChatListTile({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: IconButton(
        onPressed: () {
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
          return Padding(
            padding: EdgeInsets.only(top: size.height*0.01),
            child: CardLoading(
              borderRadius: BorderRadius.circular(30),
              height: size.height * 0.06,
              animationDuration: const Duration(seconds: 1),
              width: size.width * 0.8,
            ),
          );
        },
      ),
    );
  }
}