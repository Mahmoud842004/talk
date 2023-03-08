class Chat {
 final String userchatid;
 final String lastmessage;
 final String useridlastmessage;
 final bool islastvideo;
 final bool islastphoto;
 final bool isuserinchat;
 final int unseenedmessages;

 const Chat({
    required this.userchatid,
    required this.lastmessage,
    required this.useridlastmessage,
    required this.islastphoto,
    required this.islastvideo,
    required this.isuserinchat,
    required this.unseenedmessages,
  });
}
