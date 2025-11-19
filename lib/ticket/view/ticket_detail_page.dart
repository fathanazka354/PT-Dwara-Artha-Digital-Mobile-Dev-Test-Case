import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:ticket_app/ticket/models/ticket.dart';
import 'package:ticket_app/ticket/providers/ticket_provider.dart';

class TicketDetailPage extends StatelessWidget {
  const TicketDetailPage({
    required this.ticketId,
    super.key,
  });

  final String ticketId;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TicketProvider>(context, listen: false);
    final ticket = provider.getTicketById(ticketId);

    if (ticket == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Ticket Detail'),
        ),
        body: const Center(
          child: Text('Ticket not found'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ticket Detail'),
        actions: [
          PopupMenuButton<TicketStatus>(
            icon: const Icon(Icons.more_vert),
            onSelected: (status) async {
              if (ticket.status == TicketStatus.inProgress &&
                  status == TicketStatus.done) {
                await showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: Text(
                      'Apakah anda yakin untuk mengupdate status Progress ke Done?',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          'Cancel',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          provider.updateTicketStatus(ticketId, status);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Status updated to ${status.displayName}',
                                ),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                        child: Text(
                          'Yes',
                          style: TextStyle(color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                ).then(
                  (value) {
                    Navigator.of(context).pop();
                  },
                );
              } else {
                provider.updateTicketStatus(ticketId, status);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Status updated to ${status.displayName}',
                      ),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: TicketStatus.open,
                child: Row(
                  children: [
                    Icon(Icons.circle, color: Colors.blue, size: 16),
                    SizedBox(width: 8),
                    Text('Open'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: TicketStatus.inProgress,
                child: Row(
                  children: [
                    Icon(Icons.circle, color: Colors.orange, size: 16),
                    SizedBox(width: 8),
                    Text('In Progress'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: TicketStatus.done,
                child: Row(
                  children: [
                    Icon(Icons.circle, color: Colors.green, size: 16),
                    SizedBox(width: 8),
                    Text('Done'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Consumer<TicketProvider>(
        builder: (context, provider, child) {
          final updatedTicket = provider.getTicketById(ticketId);
          if (updatedTicket == null) {
            return const Center(child: Text('Ticket not found'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                updatedTicket.title,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            _buildStatusChip(updatedTicket.status),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 16),
                        _buildDetailRow(
                          icon: Icons.description,
                          label: 'Description',
                          value: updatedTicket.description.isEmpty
                              ? 'No description'
                              : updatedTicket.description,
                        ),
                        const SizedBox(height: 16),
                        _buildDetailRow(
                          icon: Icons.category,
                          label: 'Category',
                          value: updatedTicket.category,
                        ),
                        const SizedBox(height: 16),
                        _buildDetailRow(
                          icon: Icons.calendar_today,
                          label: 'Created At',
                          value: DateFormat(
                            'dd MMMM yyyy, HH:mm:ss',
                          ).format(updatedTicket.createdAt),
                        ),
                        const SizedBox(height: 16),
                        _buildDetailRow(
                          icon: Icons.info,
                          label: 'Status',
                          value: updatedTicket.status.displayName,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  color: Colors.blue.withValues(alpha: 0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          Icons.edit,
                          color: Colors.blue[700],
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Tap the menu icon (⋮) to change status',
                            style: TextStyle(
                              color: Colors.blue[700],
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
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
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
      backgroundColor: color.withValues(alpha: 0.2),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}
