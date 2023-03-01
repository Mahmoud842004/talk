class Users {
  final String id;
  final String phonenumber;
  final String caption;
  final String name;
  final bool isonline;
  final bool showisonline;
  final String? photourl;

  factory Users.fromMap({required map, required String id}) {
    return Users(
        id: id,
        name: map!['name'],
        photourl: map['photourl'],
        caption: map['caption'],
        phonenumber: map['phonenumber'],
        isonline: map['isonline'],
        showisonline: map['showisonline']);
  }

  Users({
    required this.id,
    required this.name,
    required this.photourl,
    required this.caption,
    required this.phonenumber,
    required this.isonline,
    required this.showisonline,
  });
}
