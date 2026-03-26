import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_error_widget.dart';
import '../../../../core/widgets/app_loading_widget.dart';
import '../bloc/trails_bloc.dart';
import '../bloc/trails_event.dart';
import '../bloc/trails_state.dart';
import '../widgets/difficulty_filter_chip.dart';
import '../widgets/trail_card.dart';
import 'trail_details_screen.dart';

class TrailsListScreen extends StatefulWidget {
  const TrailsListScreen({super.key});

  @override
  State<TrailsListScreen> createState() => _TrailsListScreenState();
}

class _TrailsListScreenState extends State<TrailsListScreen> {
  String? selectedDifficulty;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<TrailsBloc>().add(FetchAllTrails());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onDifficultySelected(String? difficulty) {
    setState(() {
      selectedDifficulty = difficulty;
    });

    if (difficulty == null) {
      context.read<TrailsBloc>().add(FetchAllTrails());
    } else {
      context.read<TrailsBloc>().add(FilterTrailsByDifficulty(difficulty));
    }
  }

  void _onSearch(String query) {
    if (query.isEmpty) {
      context.read<TrailsBloc>().add(FetchAllTrails());
    } else {
      context.read<TrailsBloc>().add(SearchTrails(query));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مسارات المشي'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterBottomSheet(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'ابحث عن مسار...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _onSearch('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onChanged: _onSearch,
            ),
          ),

          // Difficulty Filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                DifficultyFilterChip(
                  label: 'الكل',
                  value: 'all',
                  isSelected: selectedDifficulty == null,
                  onSelected: () => _onDifficultySelected(null),
                ),
                const SizedBox(width: 8),
                DifficultyFilterChip(
                  label: 'سهل',
                  value: 'easy',
                  isSelected: selectedDifficulty == 'easy',
                  onSelected: () => _onDifficultySelected('easy'),
                ),
                const SizedBox(width: 8),
                DifficultyFilterChip(
                  label: 'متوسط',
                  value: 'medium',
                  isSelected: selectedDifficulty == 'medium',
                  onSelected: () => _onDifficultySelected('medium'),
                ),
                const SizedBox(width: 8),
                DifficultyFilterChip(
                  label: 'صعب',
                  value: 'hard',
                  isSelected: selectedDifficulty == 'hard',
                  onSelected: () => _onDifficultySelected('hard'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Trails List
          Expanded(
            child: BlocBuilder<TrailsBloc, TrailsState>(
              builder: (context, state) {
                if (state is TrailsLoading) {
                  return const AppLoadingWidget();
                }

                if (state is TrailsError) {
                  return AppErrorWidget(
                    message: state.message,
                    onRetry: () =>
                        context.read<TrailsBloc>().add(FetchAllTrails()),
                  );
                }

                if (state is TrailsEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.hiking, size: 64, color: Colors.grey[400]),
                        const SizedBox(height: 16),
                        Text(
                          state.message,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (state is TrailsLoaded) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<TrailsBloc>().add(RefreshTrails());
                    },
                    child: ListView.builder(
                      itemCount: state.trails.length,
                      itemBuilder: (context, index) {
                        final trail = state.trails[index];
                        return TrailCard(
                          trail: trail,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    TrailDetailsScreen(trail: trail),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  );
                }

                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'تصفية حسب المسافة',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('قصير (أقل من 3 كم)'),
                onTap: () {
                  Navigator.pop(context);
                  context.read<TrailsBloc>().add(
                        const FilterTrailsByDistance(0, 3),
                      );
                },
              ),
              ListTile(
                title: const Text('متوسط (3-6 كم)'),
                onTap: () {
                  Navigator.pop(context);
                  context.read<TrailsBloc>().add(
                        const FilterTrailsByDistance(3, 6),
                      );
                },
              ),
              ListTile(
                title: const Text('طويل (أكثر من 6 كم)'),
                onTap: () {
                  Navigator.pop(context);
                  context.read<TrailsBloc>().add(
                        const FilterTrailsByDistance(6, 100),
                      );
                },
              ),
              const Divider(),
              ListTile(
                title: const Text('مسارات مميزة فقط'),
                leading: const Icon(Icons.star, color: Colors.amber),
                onTap: () {
                  Navigator.pop(context);
                  context.read<TrailsBloc>().add(LoadPremiumTrails());
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
