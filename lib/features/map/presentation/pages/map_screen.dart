import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../places/presentation/bloc/places_bloc.dart';
import '../../../places/presentation/bloc/places_state.dart';
import '../../../places/presentation/bloc/places_event.dart';
import '../../../events/presentation/bloc/events_bloc.dart';
import '../../../events/presentation/bloc/events_state.dart';
import '../../../events/presentation/bloc/events_event.dart';
import 'package:url_launcher/url_launcher.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  bool _showPlaces = true;
  bool _showEvents = true;

  @override
  void initState() {
    super.initState();
    context.read<PlacesBloc>().add(const FetchAllPlacesEvent());
    context.read<EventsBloc>().add(FetchAllEvents());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الخريطة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.layers),
            onPressed: _showFilterDialog,
          ),
        ],
      ),
      body: Column(
        children: [
          // Map placeholder with open Google Maps button
          Container(
            height: 200,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.map, size: 64, color: Colors.grey[400]),
                      const SizedBox(height: 12),
                      Text(
                        'خريطة منطقة الباحة',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      ElevatedButton.icon(
                        onPressed: _openGoogleMaps,
                        icon: const Icon(Icons.open_in_new),
                        label: const Text('فتح في خرائط Google'),
                      ),
                    ],
                  ),
                ),
                // Legend
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Text('أماكن', style: TextStyle(fontSize: 11)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Text('فعاليات', style: TextStyle(fontSize: 11)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Filter chips
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('عرض الأماكن'),
                  selected: _showPlaces,
                  onSelected: (value) {
                    setState(() {
                      _showPlaces = value;
                    });
                  },
                  avatar: const Icon(Icons.location_on, size: 18),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('عرض الفعاليات'),
                  selected: _showEvents,
                  onSelected: (value) {
                    setState(() {
                      _showEvents = value;
                    });
                  },
                  avatar: const Icon(Icons.event, size: 18),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          // List of locations
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (_showPlaces) ...[
                  Text(
                    'الأماكن',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  BlocBuilder<PlacesBloc, PlacesState>(
                    builder: (context, state) {
                      if (state is PlacesLoaded) {
                        return Column(
                          children: state.places.map((place) {
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                leading: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                title: Text(place.name),
                                subtitle: Text(place.location.address),
                                trailing: IconButton(
                                  icon: const Icon(Icons.directions),
                                  onPressed: () => _openLocationInMaps(
                                    place.location.latitude,
                                    place.location.longitude,
                                    place.name,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ],
                if (_showEvents) ...[
                  const SizedBox(height: 16),
                  Text(
                    'الفعاليات',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  BlocBuilder<EventsBloc, EventsState>(
                    builder: (context, state) {
                      if (state is EventsLoaded) {
                        return Column(
                          children: state.events.map((event) {
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                leading: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: const BoxDecoration(
                                    color: Colors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                title: Text(event.title),
                                subtitle: Text(event.location.address),
                                trailing: IconButton(
                                  icon: const Icon(Icons.directions),
                                  onPressed: () => _openLocationInMaps(
                                    event.location.latitude,
                                    event.location.longitude,
                                    event.title,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openGoogleMaps() async {
    // Open Al Baha region in Google Maps
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=20.0129,41.4677');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void _openLocationInMaps(double lat, double lng, String name) async {
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('تصفية الخريطة'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CheckboxListTile(
                    title: const Text('عرض الأماكن'),
                    value: _showPlaces,
                    onChanged: (value) {
                      setDialogState(() {
                        _showPlaces = value ?? true;
                      });
                      setState(() {
                        _showPlaces = value ?? true;
                      });
                    },
                  ),
                  CheckboxListTile(
                    title: const Text('عرض الفعاليات'),
                    value: _showEvents,
                    onChanged: (value) {
                      setDialogState(() {
                        _showEvents = value ?? true;
                      });
                      setState(() {
                        _showEvents = value ?? true;
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('إغلاق'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
