import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:talk/models/users.dart';
import 'package:talk/screens/homescreen/settingspage/cameradialog.dart';

class UserDataTile extends StatelessWidget {
  const UserDataTile({Key? key, required this.userprovider, required this.size})
      : super(key: key);
  final Users? userprovider;
  final Size size;

  @override
  Widget build(BuildContext context) {
    bool userconditionphoto =
        userprovider == null || userprovider!.photourl == null ? false : true;
    bool userconditionname =
        userprovider == null || userprovider!.name == null ? false : true;
    bool usercondition = userprovider == null ? false : true;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      subtitle: Text(
        usercondition ? userprovider!.caption : '.....',
        style: GoogleFonts.merriweather(
          color: Colors.grey,
        ),
      ),
      title: Text(
        userconditionname
            ? userprovider!.name.toString()
            : 'Here you name is putted',
        style: GoogleFonts.merriweather(
          color: Colors.black,
        ),
      ),
      leading: InkWell(
        onTap: () {
          if (usercondition) {
            showDialog(
              context: context,
              builder: (context) {
                return CameraDialog(
                  userprovider: userprovider!,
                  size: size,
                  userconditionphoto: userconditionphoto,
                );
              },
            );
          }
        },
        child: CircleAvatar(
          radius: 35,
          backgroundColor: userconditionphoto ? null : Colors.grey[400],
          backgroundImage: userconditionphoto
              ? NetworkImage(
                  userprovider!.photourl.toString(),
                )
              : null,
          child: userconditionphoto
              ? null
              : const Icon(
                  Icons.camera_alt,
                  color: Colors.green,
                ),
        ),
      ),
    );
  }
}
