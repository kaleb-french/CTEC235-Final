import 'dart:math';

import 'package:flutter/material.dart';
import 'bloc.dart';
import 'package:go_router/go_router.dart';
import 'models.dart';

class AdminView extends StatefulWidget{
  const AdminView({super.key});

  @override
  State<AdminView> createState() => _AdminViewState();
}

class _AdminViewState extends State<AdminView>{
  String? selectedForm;
  bool? submitted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Admin Panel"),
        backgroundColor: Colors.deepOrange,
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
      body: Container(
        color: Colors.grey,
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: Colors.white70,
              child: Column(
                children: [
                  Text("Create",
                  style: TextStyle(
                      fontSize: 22,
                    ),
                  ),
                  Divider(),
                  Row(
                    children: [
                      ElevatedButton(
                          onPressed: (){
                            setState(() {
                              selectedForm = "customer";
                            });
                          }, child: Text("Customer")),
                      ElevatedButton(onPressed: () {
                            setState(() {
                            selectedForm = "location";
                          });
                      }, child: Text("Location")),
                      ElevatedButton(onPressed: (){
                            setState(() {
                            selectedForm = "lane";
                         });
                      }, child: Text("Lane")),
                      ElevatedButton(onPressed: (){
                          setState(() {
                            selectedForm = "ticket";
                        });
                      }, child: Text("Ticket")),
                    ],
                  ),
                  ElevatedButton(onPressed: (){
                    setState(() {
                      selectedForm = "assign";
                    });
                  }, child: Text("Assign Ticket")),
                ],
              ),
            ),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              color: Colors.white70,
              child:
              switch(selectedForm){
                "customer" => CustomerForm(onSubmitted: formSubmitted),
                "location" => LocationForm(onSubmitted: formSubmitted),
                "lane" => LaneForm(onSubmitted: formSubmitted),
                "ticket" => TicketForm(onSubmitted: formSubmitted),
                "assign" => AssignTicket(onSubmitted: formSubmitted,),
                  _ => Container(),
              },
            ),
          ],
        ),
      ),
    );
  }
  void formSubmitted(){
    setState(() {
      selectedForm = null;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Submitted Successfully!"),
      ),
    );
  }
}

class CustomerForm extends StatelessWidget{
  CustomerForm({super.key, required this.onSubmitted});
  final DataBloc bloc = DataBloc();
  final NameFormController = TextEditingController();
  final AddressFormController = TextEditingController();
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Add Customer",
        style: TextStyle(
          fontSize: 18,
          ),
        ),
        Divider(),
        TextField(
          controller: NameFormController,
          decoration: InputDecoration(
          labelText: "Name: ",
          border: OutlineInputBorder(),
          ),
        ),
        TextField(
          controller: AddressFormController,
          decoration: InputDecoration(
            labelText: "Billing Address: ",
            border: OutlineInputBorder(),
          ),
        ),
        ElevatedButton(onPressed: (){
              bloc.input.add(NewCustomer(name: NameFormController.text, address: AddressFormController.text));
              onSubmitted();
        }, child: Text("Submit")),
      ]
    );
  }
}
class LocationForm extends StatelessWidget{
  LocationForm({super.key, required this.onSubmitted});
  final DataBloc bloc = DataBloc();
  final CustomerFormController = TextEditingController();
  final IdFormController = TextEditingController();
  final NameFormController = TextEditingController();
  final AddressFormController = TextEditingController();
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Text("Add Location",
            style: TextStyle(
              fontSize: 18,
            ),
          ),
          Divider(),
          TextField(
            controller: CustomerFormController,
            decoration: InputDecoration(
              labelText: "Customer ID: ",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: IdFormController,
            decoration: InputDecoration(
              labelText: "Location ID: ",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: NameFormController,
            decoration: InputDecoration(
              labelText: "Name: ",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: AddressFormController,
            decoration: InputDecoration(
              labelText: "Address: ",
              border: OutlineInputBorder(),
            ),
          ),
          ElevatedButton(onPressed: (){
            bloc.input.add(NewLocation(customerId: CustomerFormController.text, locationId: IdFormController.text, name: NameFormController.text, address: AddressFormController.text));
            onSubmitted();
          }, child: Text("Submit")),
        ]
    );
  }
}
class LaneForm extends StatelessWidget{
  LaneForm({super.key, required this.onSubmitted});
  final DataBloc bloc = DataBloc();
  final CustomerIdFormController = TextEditingController();
  final IdFormController = TextEditingController();
  final NameFormController = TextEditingController();
  final TypeFormController = TextEditingController();
  final VoidCallback onSubmitted;

  @override
      Widget build(BuildContext context) {
        return Column(
            children: [
              Text("Add Lane",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
              Divider(),
              TextField(
                controller: CustomerIdFormController,
                decoration: InputDecoration(
                  labelText: "Customer ID: ",
                  border: OutlineInputBorder(),
                ),
              ),
              TextField(
                controller: IdFormController,
                decoration: InputDecoration(
                  labelText: "Location ID: ",
                  border: OutlineInputBorder(),
                ),
              ),
              TextField(
                controller: NameFormController,
                decoration: InputDecoration(
                  labelText: "Label: ",
                  border: OutlineInputBorder(),
                ),
              ),
              TextField(
                controller: TypeFormController,
                decoration: InputDecoration(
                  labelText: "Type: ",
                  border: OutlineInputBorder(),
                ),
              ),
              ElevatedButton(onPressed: (){
                bloc.input.add(NewLane(customerId: CustomerIdFormController.text, locationId: IdFormController.text,label: NameFormController.text,type: TypeFormController.text));
                onSubmitted();
              }, child: Text("Submit")),
            ]
        );
  }
}
class TicketForm extends StatelessWidget{
  TicketForm({super.key, required this.onSubmitted});
  final DataBloc bloc = DataBloc();
  final CustomerIdFormController = TextEditingController();
  final LocationIdFormController = TextEditingController();
  final AddressFormController = TextEditingController();
  final TypeFormController = TextEditingController();
  final MajorFormController = TextEditingController();
  final MinorFormController = TextEditingController();
  final LaneFormController = TextEditingController();
  final NotesFormController = TextEditingController();
  final PriorityFormController = TextEditingController();
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Text("Add Lane",
            style: TextStyle(
              fontSize: 18,
            ),
          ),
          Divider(),
          TextField(
            controller: CustomerIdFormController,
            decoration: InputDecoration(
              labelText: "Customer ID: ",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: LocationIdFormController,
            decoration: InputDecoration(
              labelText: "Location ID: ",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: PriorityFormController,
            decoration: InputDecoration(
              labelText: "Priority: ",
              hintText: "1-5",
              border: OutlineInputBorder(),
            ),
          ),
          Divider(),
          Text("Area Of Failure",
            style:TextStyle(
              fontSize: 18,
            ),
          ),
          TextField(
            controller: TypeFormController,
            decoration: InputDecoration(
              labelText: "Type: ",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: MajorFormController,
            decoration: InputDecoration(
              labelText: "Major: ",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: MinorFormController,
            decoration: InputDecoration(
              labelText: "Minor: ",
              border: OutlineInputBorder(),
            ),
          ),
          TextField(
            controller: LaneFormController,
            decoration: InputDecoration(
              labelText: "Lane ID: ",
              border: OutlineInputBorder(),
            ),
          ),
          Divider(),
          Text("Notes",
            style: TextStyle(
              fontSize: 18,
            ),
          ),
          TextField(
            controller: NotesFormController,
            decoration: InputDecoration(
              labelText: "Customer Notes: ",
              border: OutlineInputBorder(),
            ),
          ),
          ElevatedButton(onPressed: (){
            bloc.input.add(NewTicket(customerId: CustomerIdFormController.text, locationId: LocationIdFormController.text,
                aof:AOF(type: TypeFormController.text ,major: MajorFormController.text ,minor: MinorFormController.text ,laneID: int.parse(LaneFormController.text))
                ,notes: NotesFormController.text, priority: PriorityFormController.text));
            onSubmitted();
          }, child: Text("Submit")),
        ]
    );
  }
}

class AssignTicket extends StatelessWidget{
  AssignTicket({super.key, required this.onSubmitted});
  final VoidCallback onSubmitted;
  final DataBloc bloc = DataBloc();
  final techIdController = TextEditingController();
  final ticketIdController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Assign Ticket",
          style: TextStyle(
            fontSize: 18,
          ),
        ),
        Divider(),
        TextField(
          controller: ticketIdController,
          decoration: InputDecoration(
            labelText: "Ticket Number: ",
            border: OutlineInputBorder(),
          ),
        ),
        TextField(
          controller: techIdController,
          decoration: InputDecoration(
            labelText: "Tech Id: ",
            border: OutlineInputBorder(),
          ),
        ),
        ElevatedButton(onPressed: (){
          bloc.input.add(AssignTicketAction(ticketId: ticketIdController.text, techId: techIdController.text));
          onSubmitted();
        }, child: Text("Submit")),
      ],
    );
  }

}