class Users {
  final String id;
  final String phonenumber;
  final String caption;
  final String? name;
  final String? photourl;

  final bool? isonline;

  factory Users.fromMap({required map, required String id}) {
    return Users(
      id: id,
      name: map!['name'],
      photourl: map['photourl'],
      caption: map['caption'],
      phonenumber: map['phonenumber'],
      isonline: map['isonline'],
    );
  }

  Users({
    required this.id,
    required this.name,
    required this.photourl,
    required this.caption,
    required this.phonenumber,
    required this.isonline,
  });
}
