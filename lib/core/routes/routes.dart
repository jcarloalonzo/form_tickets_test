import 'package:form_prueba/app/domain/entities/ticket.dart';
import 'package:form_prueba/app/presentation/pages/form/form_page.dart';
import 'package:form_prueba/app/presentation/pages/home/home_page.dart';
import 'package:form_prueba/app/presentation/pages/ticket_created/ticket_created_page.dart';
import 'package:form_prueba/app/presentation/pages/tickets/tickets_page.dart';
import 'package:go_router/go_router.dart';

// Rutas app..
final appRoute = GoRouter(
  initialLocation: HomePage.route,
  routes: [
    GoRoute(
      path: HomePage.route,
      builder: (context, state) {
        return const HomePage();
      },
    ),
    GoRoute(
      path: FormPage.route,
      builder: (context, state) {
        return const FormPage();
      },
    ),
    GoRoute(
      path: TicketsPage.route,
      builder: (context, state) {
        return const TicketsPage();
      },
    ),

    GoRoute(
      path: TicketCreatedPage.route,
      builder: (context, state) {
        final Ticket ticket = state.extra as Ticket;
        return TicketCreatedPage(ticket: ticket);
      },
    ),
  ],
);
