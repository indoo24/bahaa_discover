import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/event.dart';

class EventDetailsScreen extends StatelessWidget {
  final Event event;

  const EventDetailsScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  event.title,
                  style: const TextStyle(fontSize: 16),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              background: Image.network(
                event.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Icon(Icons.event, size: 80, color: Colors.grey),
                  );
                },
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Status and Category
                  Row(
                    children: [
                      _buildStatusChip(),
                      const SizedBox(width: 8),
                      Chip(
                        label: Text(_getCategoryName(event.category)),
                        backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Description
                  Text(
                    'نبذة عن الفعالية',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    event.description,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),

                  // Date Info
                  _buildInfoCard(
                    context,
                    icon: Icons.calendar_today,
                    title: 'التاريخ',
                    content: _formatDateRange(event.startDate, event.endDate),
                  ),
                  const SizedBox(height: 12),

                  // Location Info
                  _buildInfoCard(
                    context,
                    icon: Icons.location_on,
                    title: 'الموقع',
                    content: '${event.location.venue}\n${event.location.address}',
                    trailing: IconButton(
                      icon: const Icon(Icons.map),
                      onPressed: () => _openMap(event.location.latitude, event.location.longitude),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Organizer Info
                  _buildInfoCard(
                    context,
                    icon: Icons.business,
                    title: 'المنظم',
                    content: event.organizer,
                  ),
                  const SizedBox(height: 12),

                  // Entry Fee
                  _buildInfoCard(
                    context,
                    icon: Icons.attach_money,
                    title: 'رسوم الدخول',
                    content: event.entryFee,
                  ),
                  const SizedBox(height: 12),

                  // Registration
                  if (event.registrationRequired)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.info, color: Colors.orange[700]),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'يتطلب هذا الحدث التسجيل المسبق',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),

                  // Badges
                  if (event.badges.isNotEmpty) ...[
                    Text(
                      'مميزات الفعالية',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: event.badges.map((badge) {
                        return Chip(
                          label: Text(_getBadgeName(badge)),
                          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Contact Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _makePhoneCall(event.contactPhone),
                          icon: const Icon(Icons.phone),
                          label: const Text('اتصال'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _sendEmail(event.contactEmail),
                          icon: const Icon(Icons.email),
                          label: const Text('بريد إلكتروني'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip() {
    final now = DateTime.now();
    final isUpcoming = event.startDate.isAfter(now);
    final isOngoing = event.startDate.isBefore(now) && event.endDate.isAfter(now);

    Color color;
    String text;

    if (isOngoing) {
      color = Colors.green;
      text = 'جاري الآن';
    } else if (isUpcoming) {
      color = Colors.blue;
      text = 'قريباً';
    } else {
      color = Colors.grey;
      text = 'انتهى';
    }

    return Chip(
      label: Text(text, style: const TextStyle(color: Colors.white)),
      backgroundColor: color,
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  String _getCategoryName(String category) {
    switch (category.toLowerCase()) {
      case 'festival':
        return 'مهرجان';
      case 'cultural':
        return 'ثقافي';
      case 'entertainment':
        return 'ترفيهي';
      case 'sports':
        return 'رياضي';
      default:
        return category;
    }
  }

  String _getBadgeName(String badge) {
    switch (badge.toLowerCase()) {
      case 'family_event':
        return 'عائلي';
      case 'cultural':
        return 'ثقافي';
      case 'free_entry':
        return 'دخول مجاني';
      case 'registration_required':
        return 'يتطلب تسجيل';
      default:
        return badge;
    }
  }

  String _formatDateRange(DateTime start, DateTime end) {
    final formatter = DateFormat('d MMMM yyyy');
    final startStr = formatter.format(start);
    final endStr = formatter.format(end);

    if (start.year == end.year && start.month == end.month && start.day == end.day) {
      return startStr;
    }

    return '$startStr - $endStr';
  }

  void _openMap(double lat, double lng) async {
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void _makePhoneCall(String phoneNumber) async {
    final url = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _sendEmail(String email) async {
    final url = Uri.parse('mailto:$email');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }
}
