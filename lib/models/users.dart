class Users {
  final String id;
  final String phonenumber;
  final bool isonline;
  final bool showisonline;
  final String? token;
  final String? photourl;
  final String? caption;
  final String? name;

  factory Users.fromMap({required map, required String id}) {
    return Users(
        id: id,
        name: map!['name'],
        photourl: map['photourl'],
        token: map['token'],
        caption: map['caption'],
        phonenumber: map['phonenumber'],
        isonline: map['isonline'],
        showisonline: map['showisonline']);
  }

  Users({
    required this.id,
    required this.name,
    required this.token,
    required this.photourl,
    required this.caption,
    required this.phonenumber,
    required this.isonline,
    required this.showisonline,
  });
}
