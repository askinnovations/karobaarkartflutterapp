class Vehicle {
  int? id;
  String? name;
  String? number;
  String? type;

  Vehicle({this.id, this.name, this.number, this.type});

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'],
      name: json['name'],
      number: json['number'],
      type: json['type'],
    );
  }
}
