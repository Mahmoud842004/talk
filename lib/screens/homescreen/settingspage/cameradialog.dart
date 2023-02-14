import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:talk/models/users.dart';
import 'package:talk/services/camera.dart';

class CameraDialog extends StatelessWidget {
  const CameraDialog({
    Key? key,
    required this.size,
    required this.userconditionphoto,
    required this.userprovider,
  }) : super(key: key);
  final Size size;
  final bool userconditionphoto;
  final Users userprovider;

  void showimage(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          content: Container(
            height: size.height * 0.3,
            width: size.width * 0.3,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  userprovider.photourl.toString(),
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size.height * 0.1,
      alignment: Alignment.center,
      child: AlertDialog(
        insetPadding: EdgeInsets.symmetric(
          vertical: size.height * 0.05,
        ),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            userconditionphoto
                ? IconButton(
                    onPressed: (() => showimage(context)),
                    icon: Platform.isAndroid
                        ? const Icon(
                            Icons.image,
                            size: 30,
                            color: Colors.green,
                          )
                        : const Icon(
                            CupertinoIcons.photo,
                            size: 30,
                            color: Colors.green,
                          ),
                  )
                : const SizedBox.shrink(),
            IconButton(
              onPressed: () async {
                await Camera().putimage(
                  userprovider: userprovider,
                  imagesource: ImageSource.camera,
                  context: context,
                );
              },
              icon: Platform.isAndroid
                  ? const Icon(
                      Icons.camera,
                      size: 30,
                      color: Colors.green,
                    )
                  : const Icon(
                      CupertinoIcons.camera,
                      size: 30,
                      color: Colors.green,
                    ),
            ),
            IconButton(
              onPressed: () async {
                await Camera().putimage(
                    userprovider: userprovider,
                    imagesource: ImageSource.gallery,
                    context: context);
              },
              icon: Platform.isAndroid
                  ? const Icon(
                      Icons.photo_library_outlined,
                      size: 30,
                      color: Colors.green,
                    )
                  : const Icon(
                      CupertinoIcons.photo_fill_on_rectangle_fill,
                      size: 30,
                      color: Colors.green,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
