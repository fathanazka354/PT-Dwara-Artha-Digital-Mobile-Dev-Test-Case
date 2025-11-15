import 'package:flutter/foundation.dart';
import 'package:ticket_app/ticket/models/ticket.dart';

class TicketProvider with ChangeNotifier {
  final List<Ticket> _tickets = [];
  TicketStatus? _selectedFilter;

  List<Ticket> get tickets {
    if (_selectedFilter == null) {
      return List.unmodifiable(_tickets);
    }
    return List.unmodifiable(
      _tickets.where((ticket) => ticket.status == _selectedFilter).toList(),
    );
  }

  TicketStatus? get selectedFilter => _selectedFilter;

  void setFilter(TicketStatus? status) {
    _selectedFilter = status;
    notifyListeners();
  }

  void addTicket(Ticket ticket) {
    _tickets.add(ticket);
    notifyListeners();
  }

  void updateTicket(String id, Ticket updatedTicket) {
    final index = _tickets.indexWhere((ticket) => ticket.id == id);
    if (index != -1) {
      _tickets[index] = updatedTicket;
      notifyListeners();
    }
  }

  void updateTicketStatus(String id, TicketStatus status) {
    final index = _tickets.indexWhere((ticket) => ticket.id == id);
    if (index != -1) {
      _tickets[index] = _tickets[index].copyWith(status: status);
      notifyListeners();
    }
  }

  void deleteTicket(String id) {
    _tickets.removeWhere((ticket) => ticket.id == id);
    notifyListeners();
  }

  Ticket? getTicketById(String id) {
    try {
      return _tickets.firstWhere((ticket) => ticket.id == id);
    } on StateError {
      return null;
    }
  }
}


