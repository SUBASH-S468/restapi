class Userdob {
  final DateTime date;
  final int age;
  Userdob({
    required this.age,
    required this.date,
  });

factory Userdob.fromMap(Map<String, dynamic> json) {
 return Userdob(
    age: json['age'] ,
  date: DateTime.parse(json['date']) ,
 );
}
      
      
     

}
