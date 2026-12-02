import 'package:flutter/material.dart';
import 'bloc.dart';
import 'package:go_router/go_router.dart';

import 'models.dart';

class TicketView extends StatelessWidget {
  TicketView({super.key, required this.ticketNumber});
  final int ticketNumber;
  final DataBloc bloc = DataBloc();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Ticket View"),
        backgroundColor: Colors.tealAccent,
        leading: IconButton
          (onPressed: () => context.go("/tickets"),
            icon: Icon(Icons.arrow_back),
        ),
      ),
      body: StreamBuilder<DataAction>(
          stream: bloc.output,
          builder: (context, snapshot) {
            if(snapshot.data == null || snapshot.data is! TicketLoaded){
              bloc.input.add(LoadTicket(ticketID: ticketNumber));
              return Center(
                child: CircularProgressIndicator(),
              );
            }
            final data = snapshot.data as TicketLoaded;
            final Ticket ticket = data.ticket;

            return Container(
              padding: EdgeInsets.all(6),
              color: Colors.grey,
              child: SingleChildScrollView(
                child:
                Column(
                children: [
                  Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      color: Colors.white70,
                      child:
                      Padding(padding: const EdgeInsets.all(48),
                        child:
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child:
                                Text("Ticket",
                                    style: TextStyle(
                                      fontSize: 22,
                                    )
                                ),
                              ),
                              Divider(),
                              Column(
                                  children: [
                                    Text("Ticket ID:",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        )),
                                    Text("${ticket.id}"),
                                  ]
                              ),
                              Column(
                                  children: [
                                    Text("Ticket Status:",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text("${ticket.status}")
                                  ]
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text("Ticket Priortiy: ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text("${ticket.priority}"),
                                ],
                              ),
                              Row(
                                children: [
                              ElevatedButton(
                                  onPressed: (){
                                    context.go("/ticket/${ticketNumber}/labors");
                                  }, child: Text("Labors")
                              ),
                              ElevatedButton(
                                  onPressed: (){

                                }, child: Text("Equipment")
                              ),
                              ElevatedButton(
                                  onPressed: (){
                                    //if has labors, notes, and end.
                                    if(ticket.labor!.isNotEmpty){
                                      if(ticket.labor!.last.end != "" && ticket.labor!.last.notes != ""){
                                        //do the thing
                                        ticket.tech = null;
                                        ticket.techId = 99;
                                        ticket.status = Status.closed;
                                        bloc.input.add(UpdateTicket(ticket: ticket));
                                        context.go("/tickets");
                                      }else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text("Labor needs end and notes!"),
                                            ),
                                        );
                                        return;
                                      }
                                    }else{
                                      ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text("No Labor Entry!"),
                                          ),
                                      );
                                      return;
                                    }

                                    //edit ticket
                                    //send ticket update
                                    //go to ticketsList
                                }, child: Text("Close")
                              ),
                                ]
                              ),
                            ]
                        ),
                      )
                  ),
                  Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.white70,
                    child:
                    Padding(padding: const EdgeInsets.all(48),
                        child:
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                            Center(
                              child:
                            Text("Customer",
                            style: TextStyle(
                              fontSize: 22,
                              )
                            ),
                          ),
                     Divider(),
                     Column(
                          children: [
                            Text("Customer ID:",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            )),
                            Text("${ticket.customer.id}"),
                      ]
                      ),
                      Column(
                        children: [
                          Text("Customer Name:",
                            style: TextStyle(
                            fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("${ticket.customer.name}")
                        ]
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text("Customer Address: ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("${ticket.customer.address}"),
                          ],
                      ),
                    ]
                  ),
                  )
                  ),
                  Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      color: Colors.white70,
                      child:
                      Padding(padding: const EdgeInsets.all(48),
                        child:
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child:
                                Text("Location",
                                    style: TextStyle(
                                      fontSize: 22,
                                    )
                                ),
                              ),
                              Divider(),
                              Column(
                                  children: [
                                    Text("Location ID:",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        )),
                                    Text("${ticket.locationId}"),
                                  ]
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text("Location Address: ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text("${ticket.customer.address}"),
                                ],
                              ),
                            ]
                        ),
                      )
                  ),
                  Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      color: Colors.white70,
                      child:
                      Padding(padding: const EdgeInsets.all(48),
                        child:
                        Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child:
                                Text("Issue",
                                    style: TextStyle(
                                      fontSize: 22,
                                    )
                                ),
                              ),
                              Divider(),
                              Column(
                                  children: [
                                    Text("Lane ID:",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        )),
                                    Text("${ticket.aof.laneID}"),
                                  ]
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Type | Major | Minor ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text("${ticket.aof.type} | ${ticket.aof.major} | ${ticket.aof.minor}"),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Customer Notes:",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text("${ticket.customerNotes}"),
                                ],
                              ),
                            ]
                        ),
                      )
                  )
                ],
              ),
              ),
            );
          }
      )
    );
  }
}