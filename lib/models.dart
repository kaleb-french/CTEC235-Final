class Ticket{
  //f
  int id;
  int? techId;
  Tech? tech;
  Customer customer;
  int locationId;
  List<Labor> labor = [];
  Status status;
  Priority priority;
  AOF aof;
  String customerNotes;
  //c
  Ticket({required this.id, required this.status, required this.priority, required this.customer,
    required this.aof, required this.customerNotes, required this.locationId});
  //m
  void addTech({required techId, required tech}){
    this.techId = techId;
    this.tech = tech;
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
}
class Location{
  //f
  int id;
  String address;
  List<Lane> lanes = [];
  //c
  Location({required this.id, required this.address});
  //m
}
class Labor{
  //f
  int id;
  int techId;
  String techName;
  String? notes;
  String start;
  String? end;
  //c
  Labor({required this.id, required this.techId, required this.techName, required this.start});
  //m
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
  int id;
  LaneType type;
  List<String> equipment;
  //c
  Lane({required this.id, required this.type, required this.equipment});
  //m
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