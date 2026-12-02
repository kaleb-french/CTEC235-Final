import 'dart:io';
import 'package:path_provider/path_provider.dart';
import "dart:convert";
import 'models.dart';

class API {
  List<Customer> _customers = [];
  List<Ticket> _tickets = [];
  List<Lane> _lanes = [];
  List<Location> _locations = [];

  Future<File> getDataFile() async {
    final directory = await getApplicationDocumentsDirectory();

    return File('${directory.path}/app_data.json');
  }
  Map<String, dynamic> createPayload() {
    return {
      'customers': _customers.map((c) => c.toJson()).toList(),
      'locations': _locations.map((l) => l.toJson()).toList(),
      'tickets': _tickets.map((t) => t.toJson()).toList(),
      'lanes': _lanes.map((l) => l.toJson()).toList(),
    };
  }
  Future<void> saveData() async{
    final file = await getDataFile();
    final payload = createPayload();
    final jsonString = jsonEncode(payload);
    print(jsonString);
    await file.writeAsString(jsonString);
  }
  Future<DataObject> loadData() async{
    final file = await getDataFile();
    if (!await file.exists()){
      return DataObject(customers: [], lanes: [], locations: [], tickets: []);
    }
    final contents = await file.readAsString();
    final payload = jsonDecode(contents) as Map<String, dynamic>;

    print("Raw customers: ${payload['customers']}");
    print("Raw locations: ${payload['locations']}");
    print("Raw lanes: ${payload['lanes']}");
    print("Raw tickets: ${payload['tickets']}");

    _customers = (payload['customers'] as List).map((c) => Customer.fromJson(c)).toList();
    _locations = (payload['locations'] as List).map((l) => Location.fromJson(l)).toList();
    _lanes = (payload['lanes'] as List).map((l) => Lane.fromJson(l)).toList();
    _tickets = (payload['tickets'] as List).map((t) => Ticket.fromJson(t,_customers)).toList();
    print("Cusomers: ${_customers}");
    print("Locations ${_locations}");
    print("Tickets ${_tickets}");
    return DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets);
  }
  void updateData(DataObject d){
    _customers = d.customers;
    _tickets = d.tickets;
    _locations = d.locations;
    _lanes = d.lanes;
  }
}

class DataObject{
  //f
  final List<Customer> customers;
  final List<Ticket> tickets;
  final List<Lane> lanes;
  final List<Location> locations;
  //c
  DataObject({required this.customers, required this.lanes, required this.locations, required this.tickets});
}
