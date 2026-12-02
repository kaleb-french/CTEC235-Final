class Ticket{
  //f
  int id;
  int? techId;
  Tech? tech;
  int customerId;
  Customer customer;
  int locationId;
  List<Labor>? labor;
  Status status;
  Priority priority;
  AOF aof;
  String customerNotes;
  //c
  Ticket({required this.id, required this.status, required this.priority, required this.customer,
    required this.aof, required this.customerNotes, required this.locationId, required this.customerId, List<Labor>? labor, this.techId,}) {
    this.labor = labor ?? [];
  }
  //m
  void addTech({required techId, required tech}){
    this.techId = techId;
    this.tech = tech;
  }
  void addLabor(Labor labor){
    this.labor!.add(labor);
  }
  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'techId': techId,
      'customerId': customerId,
      'locationId': locationId,
      'status': status.index,
      'Priority': priority.index,
      'customerNotes': customerNotes,
      'aof': aof.toJson(),
      'labor': labor!.map((l) => l.toJson()).toList(),
    };
  }
  factory Ticket.fromJson(
      Map<String, dynamic> json,
      List<Customer> customers,)
      {
      return Ticket(
          id: json['id'],
          techId: json['techId'],
          status: Status.values[json['status']],
          priority: Priority.values[json['Priority']],
          customer: customers.firstWhere( (c) => c.id == json['customerId']),
          aof: AOF.fromJson(json['aof']),
          customerNotes: json['customerNotes'],
          locationId: json['locationId'],
          customerId: json['customerId'],
          labor: (json['labor'] as List).map((l) => Labor.fromJson(l)).toList(),
      );
    }
}
class Customer{
  //f
  int id;
  String name;
  String address;
  List<Location> locations = [];
  //c
  Customer({required this.id, required this.name, required this.address});
  //m
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'address': address,
    };
  }
  factory Customer.fromJson(Map<String, dynamic> json){
    return Customer(
        id: json['id'],
        name: json['name'],
        address: json['address'],
    );
  }
  void addLocations(List<Location> locations){
    for(int i = 0; i < locations.length; i++){
      if(locations[i].customerId == this.id){
        this.locations.add(locations[i]);
      }
    }
  }
  void addLocation(Location location){
    locations.add(location);
  }
}
class Location{
  //f
  int id;
  int customerId;
  String address;
  String name;
  List<Lane> lanes = [];
  //c
  Location({required this.id, required this.address, required this.name, required this.customerId});
  //m
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'address': address,
      //'lanes': lanes.map((l) => l.toJson()).toList(),
      'name': name,
    };
  }
  factory Location.fromJson(Map<String, dynamic> json){
    return Location(
        id: json['id'],
        address: json['address'],
        name: json['name'],
        customerId: json['customerId'],
    );
  }
  void addLane(Lane lane){
    this.lanes.add(lane);
  }
}
class Labor{
  //f
  String id;
  int techId;
  int ticketId;
  String techName;
  String? notes;
  String start;
  String? end;
  //c
  Labor({required this.id, required this.techId, required this.ticketId, required this.techName, required this.start, this.notes, this.end});
  //m
  void update({required start, required end, required notes}){
    this.start = start;
    this.end = end;
    this.notes = notes;
  }
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ticketId': ticketId,
      'techName': techName,
      'techId': techId,
      'start': start,
      'end': end,
      'notes': notes
    };
  }
  factory Labor.fromJson(Map<String, dynamic> json) => Labor(
    id: json['id'],
    techId: json['techId'],
    ticketId: json['ticketId'],
    techName: json['techName'],
    start: json['start'],
    end: json["end"],
    notes: json['notes'],
  );
}
class Tech{
  //f
  int id;
  String name;
  List<Ticket> tickets = [];
  //c
  Tech({required this.id, required this.name});
  //m
}
class Lane{
  //f
  String id;
  int customerId;
  int locationId;
  String type;
  String label;
  List<String> equipment = [];
  //c
  Lane({required this.id, required this.type, required this.locationId, required this.label, required this.customerId});
  //m
  Map<String, dynamic> toJson(){
    return {
      'id': id,
      'customerId': customerId,
      'locationId': locationId,
      'type': type,
      'label': label,
    };
  }
  factory Lane.fromJson(Map<String, dynamic> json) => Lane(
    id: json['id'],
    type: json['type'],
    locationId: json['locationId'],
    customerId: json['customerId'],
    label: json['label'],
  );
}
class AOF{
  //f
  String type;
  String major;
  String minor;
  int laneID;
  //c
  AOF({required this.type, required this.major, required this.minor, required this.laneID});
  //m
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'major': major,
      'minor': minor,
      'laneId': laneID
    };
  }
  factory AOF.fromJson(Map<String, dynamic> json) => AOF(
    type: json['type'],
    major: json['major'],
    minor: json['minor'],
    laneID: json['laneId'],
  );
}
enum Status{
  open,pending,dispatched,hold,closed;
}
enum Priority{
  emergency,high,medium,normal,project;
}
enum LaneType{
  mannedLane,sco;
}