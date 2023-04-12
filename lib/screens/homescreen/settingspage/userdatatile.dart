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
    bool namecondition = userprovider == null||userprovider!.name.isEmpty? false : true;
    bool captioncondition = userprovider == null||userprovider!.caption.isEmpty? false : true;
    bool usercondition = userprovider==null?false:true;
    return ListTile(
      subtitle: Text(
        captioncondition ? userprovider!.caption : '.....',
        style: GoogleFonts.merriweather(
          color: Colors.grey,
        ),
      ),
      title: Text(
        namecondition
            ? userprovider!.name.toString()
            : 'Here you name is putted',
        style: GoogleFonts.merriweather(
          color: Colors.black,
          fontSize: 18,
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
        child: Container(
          width: size.width * 0.18,
          height: size.height * 0.08,
          decoration: BoxDecoration(
            image: userconditionphoto
                ? DecorationImage(image: NetworkImage(userprovider!.photourl!),fit: BoxFit.fill)
                : const DecorationImage(
                    image: AssetImage('assets/user.png'),
                  ),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
