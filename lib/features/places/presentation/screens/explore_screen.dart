import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/places_bloc.dart';
import '../bloc/places_event.dart';
import '../bloc/places_state.dart';
import '../widgets/place_card.dart';
import '../widgets/sponsored_place_card.dart';
import 'place_details_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('استكشف الأماكن'),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'ابحث عن مكان...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          context.read<PlacesBloc>().add(
                            const FetchAllPlacesEvent(),
                          );
                        },
                      )
                    : null,
              ),
              onChanged: (query) {
                if (query.length > 2) {
                  context.read<PlacesBloc>().add(
                    SearchPlacesEvent(query),
                  );
                } else if (query.isEmpty) {
                  context.read<PlacesBloc>().add(
                    const FetchAllPlacesEvent(),
                  );
                }
                setState(() {});
              },
            ),
          ),
          
          // Filter Chips
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildFilterChip('الكل', null),
                _buildFilterChip('غابات', 'forest'),
                _buildFilterChip('تراث', 'heritage'),
                _buildFilterChip('منتزهات', 'park'),
                _buildFilterChip('جبال', 'mountain'),
              ],
            ),
          ),
          
          const SizedBox(height: 8),
          
          // Places List
          Expanded(
            child: BlocBuilder<PlacesBloc, PlacesState>(
              builder: (context, state) {
                if (state is PlacesLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state is PlacesError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: AppColors.error,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.message,
                            style: const TextStyle(color: AppColors.error),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {
                              context.read<PlacesBloc>().add(
                                const RefreshPlacesEvent(),
                              );
                            },
                            child: const Text('إعادة المحاولة'),
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is PlacesEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 64,
                            color: AppColors.textSecondary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            state.message,
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                } else if (state is PlacesLoaded) {
                  // Sort places: sponsored first, then by rating
                  final sortedPlaces = List.from(state.places)
                    ..sort((a, b) {
                      if (a.isSponsored && !b.isSponsored) return -1;
                      if (!a.isSponsored && b.isSponsored) return 1;
                      return b.rating.compareTo(a.rating);
                    });
                  
                  return ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: sortedPlaces.length,
                    itemBuilder: (context, index) {
                      final place = sortedPlaces[index];
                      
                      // Use SponsoredPlaceCard for sponsored places
                      if (place.isSponsored) {
                        return SponsoredPlaceCard(place: place);
                      }
                      
                      return PlaceCard(
                        place: place,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PlaceDetailsScreen(place: place),
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                
                return const SizedBox();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String? type) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: false, // TODO: Track selected filter
        onSelected: (selected) {
          if (type == null) {
            context.read<PlacesBloc>().add(const FetchAllPlacesEvent());
          } else {
            context.read<PlacesBloc>().add(FilterPlacesByTypeEvent(type));
          }
        },
        selectedColor: AppColors.primary.withOpacity(0.2),
        checkmarkColor: AppColors.primary,
      ),
    );
  }
}
