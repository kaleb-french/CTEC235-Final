import 'package:flutter/material.dart';
import 'dart:async';
import "models.dart";
import 'API.dart';
import 'package:uuid/uuid.dart';

abstract class DataAction {}

class FullLoad extends DataAction{
  //f
  final int? status;
  final List<Ticket>? tickets;
  //c
  FullLoad({this.tickets, this.status});
}

class LoginTech extends DataAction{
  //f
  final int techId;
  final String name;
  //c
  LoginTech({required this.techId, required this.name});
}

class UpdateTicket extends DataAction{
  //f
  final Ticket ticket;
  //c
  UpdateTicket({required this.ticket});
}

class LoadTicket extends DataAction{
  //f
  final int ticketID;
  //c
  LoadTicket({required this.ticketID});
}
class TicketLoaded extends DataAction{
  //f
  final Ticket ticket;
  //c
  TicketLoaded({required this.ticket});
}

class UpdateLabor extends DataAction{
  //f
  final Labor labor;
  //c
  UpdateLabor({required this.labor});
}

class NewLabor extends DataAction{
  //f
  final int ticketId;
  final String start;
  final String? end;
  final String? notes;
  //c
  NewLabor({required this.ticketId, required this.start, this.end, this.notes});
}
class NewCustomer extends DataAction{
  //f
  String name;
  String address;
  //c
  NewCustomer({required this.name, required this.address});

}
class NewTicket extends DataAction{
  //f
  String customerId;
  String locationId;
  AOF aof;
  String notes;
  String priority;
  //c
  NewTicket({required this.customerId, required this.locationId, required this.aof, required this.notes, required this.priority});
}
class NewLocation extends DataAction{
  //f
  String customerId;
  String locationId;
  String name;
  String address;
  //c
  NewLocation({required this.customerId, required this.locationId, required this.address, required this.name});
}
class NewLane extends DataAction{
  //f
  String customerId;
  String locationId;
  String type;
  String label;
  //c
  NewLane({required this.customerId, required this.locationId, required this.label, required this.type});
}
class AssignTicketAction extends DataAction{
  //f
  String ticketId;
  String techId;
  //c
  AssignTicketAction({required this.ticketId, required this.techId});
}
class DataBloc {
  //f
  static final DataBloc _instance = DataBloc._internal();

  final StreamController<DataAction> _input = StreamController<DataAction>();
  final StreamController<DataAction> _output = StreamController<DataAction>.broadcast();
  StreamSink<DataAction> get input => _input.sink;
  Stream<DataAction> get output => _output.stream;
  final uuid = Uuid();
  late Tech _tech;

  final API api = API();
  List<Ticket> _tickets = [];
  List<Customer> _customers = [];
  Customer testCustomer = Customer(id: 666, name: "BallMart", address: "666 Long dr, Nowhereville, LA 71199");
  List<Location> _locations = [];
  List<Lane> _lanes = [];
  //List<Ticket> testTicket = [
  //  Ticket(id: 8675309, status: Status.open, priority: Priority.normal,
  //    customer: Customer(id: 666, name: "BallMart", address: "666 Long dr, Nowhereville, LA 71199"),
  //      aof: AOF(major: "non-functional", minor: "Won't Print", type: "Printer" , laneID: 1),
  //      customerNotes: "It happened", locationId: 1),
  //  Ticket(id: 8675310, status: Status.open, priority: Priority.normal, customer:
  //      Customer(id: 666, name: "BallMart", address: "666 Long dr, Nowhereville, LA 71199"),
  //      aof: AOF(major: "non-functional", minor: "Won't Print", type: "Printer", laneID: 1 ),
  //      customerNotes: "It happened Again", locationId: 2)];

  //c
  factory DataBloc() => _instance;

  DataBloc._internal() {
    _input.stream.listen( (action) async {
        if (action is LoginTech){
         _tech = Tech(id: action.techId, name: action.name);
        }else if (action is FullLoad){
          if(_tickets.isEmpty){
            DataObject load = await api.loadData();
            _customers = load.customers;
            _tickets = load.tickets;
            _locations = load.locations;
            _lanes = load.lanes;
            for(int i = 0; i < _customers.length; i++){
              _customers[i].addLocations(_locations);
            }
            print("First Load ${_customers}");
            print(_locations);
            print(_tickets);
          }else {
            print("Not First Load ${_customers}");
            print(_locations);
            print(_tickets);
          }
          List<Ticket> returnedTickets = [];
          for(int i = 0; i < _tickets.length; i++){
            print("TICKET TECH ID: ${_tickets[i].techId}");
            if(_tickets[i].techId == _tech.id){
              print('Ticket!!!!');
              returnedTickets.add(_tickets[i]);
            }
          }
          print("TECH ID: ${_tech.id}");
          _output.add(FullLoad(tickets: returnedTickets));
        }else if (action is UpdateTicket){
          int index = _tickets.indexWhere( (t) => t.id == action.ticket.id);
          _tickets[index] = action.ticket;
          DataObject payload = DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets);
          api.updateData(payload);
          api.saveData();
          _output.add(TicketLoaded(ticket: action.ticket));
        }else if (action is LoadTicket){
          Ticket returnTicket = _tickets.firstWhere((t) => t.id == action.ticketID);
          if(returnTicket.tech == null){
            returnTicket.tech = _tech;
          }
          _output.add(TicketLoaded(ticket: returnTicket));
        }else if (action is NewLabor){
          Labor newLabor = Labor(id: uuid.v4(), ticketId: action.ticketId, techId: _tech.id, techName: _tech.name, start: action.start, end: action.end, notes: action.notes);
          Ticket ticket = _tickets.firstWhere( (t) => t.id == action.ticketId);
          ticket.addLabor(newLabor);
          api.updateData(DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets));
          api.saveData();
          _output.add(TicketLoaded(ticket: ticket));
        }else if (action is UpdateLabor){
          Ticket ticket = _tickets.firstWhere((t) => t.id == action.labor.ticketId);
          api.updateData(DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets));
          api.saveData();
          _output.add(TicketLoaded(ticket: ticket));
        }else if (action is NewCustomer){
          Customer newCustomer = Customer(id: _customers.length + 1, name: action.name, address: action.address);
          _customers.add(newCustomer);
          api.updateData(DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets));
          api.saveData();
        }else if (action is NewTicket){
          Ticket newTicket = Ticket(id: _tickets.length + 1, status: Status.open, priority: Priority.values[int.parse(action.priority)],
              customer: _customers.firstWhere( (c) => c.id == int.parse(action.customerId)), aof: action.aof, customerNotes: action.notes,
              locationId: int.parse(action.locationId), customerId: int.parse(action.customerId));
          _tickets.add(newTicket);
          print("Yea!!!");
          api.updateData(DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets));
          api.saveData();
        }else if (action is NewLocation){
          Location newLocation = Location(id: int.parse(action.locationId), address: action.address, name: action.name, customerId: int.parse(action.customerId));
          for(int i = 0; i < _customers.length; i++){
            if(_customers[i].id == newLocation.customerId){
              _customers[i].addLocation(newLocation);
            }
          }
          _locations.add(newLocation);
          api.updateData(DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets));
          api.saveData();
        }else if (action is NewLane){
          Lane newLane = Lane(id: uuid.v4(), type: action.type, locationId: int.parse(action.locationId), label: action.label, customerId: int.parse(action.customerId));
          _lanes.add(newLane);
          for(int x = 0; x < _customers.length; x++){
            if(newLane.customerId == _customers[x].id){
              for(int y = 0; y < _customers[x].locations.length; y++){
                if(_customers[x].locations[y].id == newLane.locationId){
                  _customers[x].locations[y].addLane(newLane);
                  break;
                }
                break;
              }
            }
          }
          api.updateData(DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets));
          api.saveData();
        } else if( action is AssignTicketAction){
          Ticket ticket = _tickets.firstWhere( (t) => t.id == int.parse(action.ticketId));
          ticket.techId = int.parse(action.techId);
          api.updateData(DataObject(customers: _customers, lanes: _lanes, locations: _locations, tickets: _tickets));
          api.saveData();
        }
      }
    );
  }
}