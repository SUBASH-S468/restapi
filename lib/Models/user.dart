import 'package:apipractice/Models/picture.dart';
import 'package:apipractice/Models/user.dob.dart';
import 'package:apipractice/Models/user.location.dart';
import 'package:apipractice/Models/username.dart';


class User {
  final String gender;
  final String email;
  final String phone;
  
  final String cell;
  final UserName name;
  final Userdob dob ;
 final Userlocation location ;
 final UserPicture picture ;

  User({
    required this.gender,
    required this.email,
    required this.phone,
     required this.cell,
    required this.name,
   required this.dob,
   required this.location,
   required this.picture,
  });
  factory User.fromMap(Map<String,dynamic> e)
  
   {
     final name =  e['name'] as Map<String, dynamic>?;
    final dob =  e['dob'] as Map<String, dynamic>?;
    final location =  e['location'] as Map<String, dynamic>?;
    final Picture =  e['picture'] as Map<String, dynamic>?;
                      
  
 


                       return User(gender: 
                      e['gender'],
                       email:e['email'] ,
                       phone: e['phone'] ,
                        cell: e['cell'] ,
                        name:  UserName.fromMap(name ?? {}),
                         dob: Userdob.fromMap(dob ?? {}),
                         location: Userlocation.fromMap(location ?? {}),
                         picture:  UserPicture.fromMap(Picture ?? {}),
                      );
   }
  String get fullName {
       return  '${name.title} ${name.first} ${name.last}';
     }


}