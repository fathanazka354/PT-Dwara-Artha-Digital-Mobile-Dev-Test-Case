import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:ticket_app/ticket/models/ticket.dart';
import 'package:ticket_app/ticket/providers/ticket_provider.dart';
import 'package:ticket_app/ticket/view/ticket_detail_page.dart';
import 'package:ticket_app/ticket/view/ticket_form_page.dart';

class TicketListPage extends StatelessWidget {
  const TicketListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ticket List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(context),
          ),
        ],
      ),
      body: Consumer<TicketProvider>(
        builder: (context, provider, child) {
          final tickets = provider.tickets;

          if (tickets.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.inbox_outlined,
                    size: 64,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No tickets yet',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap + to add a new ticket',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: tickets.length,
            itemBuilder: (context, index) {
              final ticket = tickets[index];
              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: ListTile(
                  title: Text(
                    ticket.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(ticket.description),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Chip(
                            label: Text(ticket.category),
                            padding: EdgeInsets.zero,
                            labelPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                            ),
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                          const SizedBox(width: 8),
                          _buildStatusChip(ticket.status),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Created: '
                        '${DateFormat('dd MMM yyyy, HH:mm').format(ticket.createdAt)}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await Navigator.push<void>(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => TicketDetailPage(
                          ticketId: ticket.id,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push<void>(
            context,
            MaterialPageRoute<void>(
              builder: (context) => const TicketFormPage(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildStatusChip(TicketStatus status) {
    final color = switch (status) {
      TicketStatus.open => Colors.blue,
      TicketStatus.inProgress => Colors.orange,
      TicketStatus.done => Colors.green,
    };

    return Chip(
      label: Text(
        status.displayName,
        style: const TextStyle(fontSize: 12),
      ),
      backgroundColor: color.withValues(alpha: 0.2),
      labelStyle: TextStyle(color: color),
      padding: EdgeInsets.zero,
      labelPadding: const EdgeInsets.symmetric(horizontal: 8),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }

  Future<void> _showFilterDialog(BuildContext context) async {
    final provider = Provider.of<TicketProvider>(context, listen: false);
    final currentFilter = provider.selectedFilter;

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter by Status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<TicketStatus?>(
              title: const Text('All'),
              value: null,
              groupValue: currentFilter,
              onChanged: (value) {
                provider.setFilter(value);
                Navigator.pop(context);
              },
            ),
            RadioListTile<TicketStatus>(
              title: const Text('Open'),
              value: TicketStatus.open,
              groupValue: currentFilter,
              onChanged: (value) {
                if (value != null) {
                  provider.setFilter(value);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<TicketStatus>(
              title: const Text('In Progress'),
              value: TicketStatus.inProgress,
              groupValue: currentFilter,
              onChanged: (value) {
                if (value != null) {
                  provider.setFilter(value);
                  Navigator.pop(context);
                }
              },
            ),
            RadioListTile<TicketStatus>(
              title: const Text('Done'),
              value: TicketStatus.done,
              groupValue: currentFilter,
              onChanged: (value) {
                if (value != null) {
                  provider.setFilter(value);
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
