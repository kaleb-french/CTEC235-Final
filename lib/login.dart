import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'bloc.dart';

class Login extends StatelessWidget{
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Tickets System"),
        backgroundColor: Colors.cyan,
      ),
      body: LoginField(),
    );
  }
}

class LoginField extends StatelessWidget{
  LoginField({super.key});
  DataBloc bloc = DataBloc();
  String? tech;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownMenu(
                dropdownMenuEntries: [
                  DropdownMenuEntry(value: "1 Kaleb", label: "Kaleb"),
                  DropdownMenuEntry(value: "2 Gerald", label: "Gerald"),
                  DropdownMenuEntry(value: "3 Jordan", label: "Jordan"),
                  DropdownMenuEntry(value: "99 Admin", label: "Admin")
                ],
                onSelected: (value){
                tech = value;
              },
            ),
            ElevatedButton(onPressed: () {
              if (tech != null) {
                List<String> techId = tech!.split(" ");
                bloc.input.add(LoginTech(techId: int.parse(techId[0]), name: techId[1]));
                if(techId[0] != "99") {
                  context.go("/tickets");
                }else if(techId[0] == "99"){
                  context.go("/admin");
                }
              }
            }, child: Text("Login"))
          ],
        ),
    );
  }

}