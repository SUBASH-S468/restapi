import 'dart:convert';
import 'package:apipractice/Models/user.dart';

 import 'package:http/http.dart' as http;

class Userapi {
  

                    static Future<List<User>> 
                    fetchuser() async {
                     
                    const url = 'https://randomuser.me/api/?results=100';
                     final uri = Uri.parse(url);
                     final response = await http.get(uri);
                      if (response.statusCode != 200) {
      throw Exception('Failed to load users');
    }
                  final Map<String, dynamic> json = jsonDecode(response.body);


    final List results = json['results'] as List? ?? [];

    
    final users = results
        .whereType<Map<String, dynamic>>() 
        .map((e) => User.fromMap(e))
        .toList();

    return users;
  }
}