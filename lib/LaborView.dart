import 'dart:math';

import 'package:flutter/material.dart';
import 'bloc.dart';
import 'package:go_router/go_router.dart';
import 'models.dart';

class LaborView extends StatelessWidget{
  LaborView({super.key, required this.ticketId});
  final int ticketId;
  final DataBloc bloc = DataBloc();
  final StartController = TextEditingController();
  final EndController = TextEditingController();
  final NotesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Labors"),
        backgroundColor: Colors.tealAccent,
        leading: IconButton
            (onPressed: () => context.go("/ticket/${ticketId}"),
              icon: Icon(Icons.arrow_back),
            ),
      ),
      body: StreamBuilder<DataAction>(
        stream: bloc.output,
        builder: (context, snapshot) {
          if (snapshot.data == null || snapshot.data is! TicketLoaded) {
            bloc.input.add(LoadTicket(ticketID: ticketId));
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          final data = snapshot.data as TicketLoaded;
          final Ticket ticket = data.ticket;

          return Container(
            color: Colors.grey,
            child: SingleChildScrollView(
              child: Column(
                  children: [
                       ListView.builder(
                         shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: ticket.labor.length,
                          itemBuilder: (context, index){
                            final entry = ticket.labor[index];
                            
                            return Card(
                              child: Column(
                                children: [
                                  Text("${entry.techName} | ${entry.techId}",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),),
                                  Divider(),
                                  Text("Start: ",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  Text("${entry.start}"),
                                  Text("End: ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  Text("${entry.end}"),
                                  Text("Notes: ",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  Text("${entry.notes}"),
                                  ElevatedButton(
                                      onPressed: () {
                                        
                                      }, child: Text("Edit")
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      Card(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child:
                          Column(
                          children: [
                            Text("Labor Entry",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),),
                            Divider(),
                            SizedBox(
                              width: 300,
                              child:
                            TextField(
                              controller: StartController,
                              decoration: InputDecoration(
                                labelText: "Start Time: ",
                                border: OutlineInputBorder(),
                              ),
                            ),
                            ),
                            SizedBox(
                              width: 300,
                              child:
                              TextField(
                                controller: EndController,
                                decoration: InputDecoration(
                                  labelText: "End Time: ",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            TextField(
                              controller: NotesController,
                              decoration: InputDecoration(
                                labelText: "Notes: ",
                                border: OutlineInputBorder(),
                              ),
                            ),
                            ElevatedButton(
                                onPressed: () {
                                  
                                }, child: Text("Submit")
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
              ),
            ),
          );
        }
      ),
    );
  }
}