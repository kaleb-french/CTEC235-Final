import 'package:final_project/AdminView.dart';
import 'package:final_project/LaborView.dart';
import 'package:final_project/TicketView.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'login.dart';
import 'TicketList.dart';

final GoRouter appRouter = GoRouter(
    routes: [
  GoRoute(
      path: '/',
      builder: (context, state) => Login(),
    ),
  GoRoute(path: "/tickets",
      builder: (context, state) => TicketList(),
    ),
  GoRoute(path: "/ticket/:id",
      builder: (context, state) {
        final ticketNumber = int.parse(state.pathParameters["id"]!);
        return TicketView(ticketNumber: ticketNumber);
      }
    ),
  GoRoute(path: "/ticket/:id/labors",
    builder: (context, state) {
      final ticketNumber = int.parse(state.pathParameters["id"]!);
      return LaborView(ticketId: ticketNumber);
      }
    ),
      GoRoute(path: "/admin",
      builder: (context, state) {
        return AdminView();
      }
    )
  ],
);