import 'package:apipractice/services/user.api.dart';
import 'package:apipractice/Models/user.dart';
import 'package:flutter/material.dart';
 
  class Homescreen extends StatefulWidget 
  { 
    Homescreen ({super.key});
   @override
    State<Homescreen> createState() =>_HomescreenState();
     } 
   class _HomescreenState extends State<Homescreen> 
   { List<User> users =[];
   @override
   void initState()
   {
    super.initState();
    fetchuser();
   }
  
    @override 
    Widget build(BuildContext context) 
    { 
      return Scaffold(
        
         appBar: AppBar(
           
          title: Text("Rest Api Call") ,
            ), 
          //  body: ListView.builder(
          //    itemCount: users.length, itemBuilder:(context,index)
          //     { final user = users[index]; 
              
              
          //   final Color = user.gender == 'male'?Colors.red:Colors. yellow;
             
          //      return ListTile(
                
          //        title: Text(user.fullName),
          //        subtitle : Text(user.location.city),
               

                   
          //         ); 
          //         }
          //          ), 
  body:FutureBuilder<List<User>>(
  future: Userapi.fetchuser(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return CircularProgressIndicator();
    }
    if (snapshot.hasError) {
      return Text(snapshot.error.toString());
    }

    final users = snapshot.data!;
    return ListView.builder(
      itemCount: users.length,
      itemBuilder: (context, index) {
        return ListTile(
          title: Text(users[index].fullName),
          subtitle: Text(users[index].picture.thumbnail),
        );
      },
    );
  },
)

                  
                   ); 
                   } 
                Future <void> fetchuser() async
                   {
                   final response = await Userapi.fetchuser();

                   setState(() {
                       users = response;
                     
                   });
                   }
                  
                         } 
                         