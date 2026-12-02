import 'package:flutter/material.dart';
import 'bloc.dart';
import 'package:go_router/go_router.dart';

import 'models.dart';

class TicketList extends StatelessWidget{
  TicketList({super.key});
  DataBloc bloc = DataBloc();

  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text("Ticket List"),
          backgroundColor: Colors.blueAccent,
          leading: TextButton(onPressed: () => context.go("/"),
            child: Text("logout",
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Colors.yellow,
              ),
            ),
          ),
        ),
        body: StreamBuilder<DataAction>(
          stream: bloc.output,
          builder: (context, snapshot) {
            final data;
            if(snapshot.data is FullLoad) {
              data = snapshot.data!;
            }else{
              data = FullLoad(tickets: []);
              bloc.input.add(FullLoad());
            }
            List<Ticket> dataList = data.tickets;

            return ListView.builder(
                itemCount: dataList.length,
                itemBuilder: (context, index) {
                  final ticket = dataList[index];

                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    color: Colors.white70,
                    child:
                      ListTile(
                        title: Text("${ticket.id}"),
                        subtitle: Row(
                          children: [
                            Container(
                              width: 12,
                              height: 32,
                              color: switch(ticket.priority){
                                Priority.emergency => Colors.red,
                                Priority.high => Colors.orange,
                                Priority.medium => Colors.yellow,
                                Priority.normal => Colors.green,
                                Priority.project => Colors.grey,
                              } ,
                            ),
                            Text(" ${ticket.customer.name} #${ticket.locationId} |"),
                            Text(" ${ticket.aof.type} | ${ticket.aof.major} | ${ticket.aof.minor} ")
                          ],
                        ),
                        onTap: () {
                          context.go("/ticket/${ticket.id}");
                        },
                      ),
                  );
                }
            );
          },
      )
    );
  }
}