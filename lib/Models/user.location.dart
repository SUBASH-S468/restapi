class Userlocation {
  final locationstreet street;
  final String city;
  final String state;
  final String country;
  final String postcode;
  final locationcoordinates coordinates;
  final LocationTimezonecoordinate timezone;

  Userlocation({
    required this.street,
    required this.city,
    required this.state,
    required this.country,
    required this.postcode,
    required this.coordinates,
    required this.timezone,
  });

  factory Userlocation.fromMap(Map<String, dynamic> json) {
    return Userlocation(
      street: locationstreet.fromMap(json['street']),
      city: json['city'],
      state: json['state'],
      country: json['country'], 
      postcode: json['postcode'].toString(),
      coordinates: locationcoordinates.fromMap(json['coordinates']), // ✅ FIXED
      timezone: LocationTimezonecoordinate.fromMap(json['timezone']),
    );
  }
}
class locationstreet {
  final int number;
  final String name;

  locationstreet({
    required this.number,
    required this.name,
  });

  factory locationstreet.fromMap(Map<String, dynamic> json) {
    return locationstreet(
      number: json['number'],
      name: json['name'],
    );
  }
}
class locationcoordinates {
  final String latitude;
  final String longitude;

  locationcoordinates({
    required this.latitude,
    required this.longitude,
  });

  factory locationcoordinates.fromMap(Map<String, dynamic> json) {
    return locationcoordinates(
      latitude: json['latitude'],   
      longitude: json['longitude'], 
    );
  }
}
class LocationTimezonecoordinate {
  final String offset;
  final String description;

  LocationTimezonecoordinate({
    required this.offset,
    required this.description,
  });

  factory LocationTimezonecoordinate.fromMap(Map<String, dynamic> json) {
    return LocationTimezonecoordinate(
      offset: json['offset'],
      description: json['description'],
    );
  }
}



