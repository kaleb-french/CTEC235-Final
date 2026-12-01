import 'package:flutter/material.dart';
import 'dart:async';
import "models.dart";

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

class DataBloc {
  //f
  static final DataBloc _instance = DataBloc._internal();

  final StreamController<DataAction> _input = StreamController<DataAction>();
  final StreamController<DataAction> _output = StreamController<DataAction>.broadcast();
  StreamSink<DataAction> get input => _input.sink;
  Stream<DataAction> get output => _output.stream;

  late final Tech _tech;

  List<Ticket> _tickets = [];
  List<Customer> _customers = [];
  Customer testCustomer = Customer(id: 666, name: "BallMart", address: "666 Long dr, Nowhereville, LA 71199");
  List<Location> _locations = [];
  List<Ticket> testTicket = [
    Ticket(id: 8675309, status: Status.open, priority: Priority.normal,
      customer: Customer(id: 666, name: "BallMart", address: "666 Long dr, Nowhereville, LA 71199"),
        aof: AOF(major: "non-functional", minor: "Won't Print", type: "Printer" , laneID: 1),
        customerNotes: "It happened", locationId: 1),
    Ticket(id: 8675310, status: Status.open, priority: Priority.normal, customer:
        Customer(id: 666, name: "BallMart", address: "666 Long dr, Nowhereville, LA 71199"),
        aof: AOF(major: "non-functional", minor: "Won't Print", type: "Printer", laneID: 1 ),
        customerNotes: "It happened Again", locationId: 2)];

  //c
  factory DataBloc() => _instance;

  DataBloc._internal(){
    _input.stream.listen( (action) {
        if (action is LoginTech){
         _tech = Tech(id: action.techId, name: action.name);
        }else if (action is FullLoad){
          testTicket[0].addTech(techId: _tech.id, tech: _tech);
          _output.add(FullLoad(tickets: testTicket));
        }else if (action is UpdateTicket){

        }else if (action is LoadTicket){
          _output.add(TicketLoaded(ticket: testTicket[0]));
        }
      }
    );
  }
}