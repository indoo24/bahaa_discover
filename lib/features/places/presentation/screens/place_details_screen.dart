import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/place.dart';

class PlaceDetailsScreen extends StatefulWidget {
  final Place place;

  const PlaceDetailsScreen({super.key, required this.place});

  @override
  State<PlaceDetailsScreen> createState() => _PlaceDetailsScreenState();
}

class _PlaceDetailsScreenState extends State<PlaceDetailsScreen> {
  final PageController _pageController = PageController();
  int _currentImageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Image Carousel
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Image PageView
                  PageView.builder(
                    controller: _pageController,
                    itemCount: widget.place.images.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentImageIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return CachedNetworkImage(
                        imageUrl: widget.place.images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        placeholder: (context, url) => Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey[300],
                          child: const Icon(Icons.image, size: 80, color: Colors.grey),
                        ),
                      );
                    },
                  ),
                  
                  // Page Indicator
                  if (widget.place.images.length > 1)
                    Positioned(
                      bottom: 70,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          widget.place.images.length,
                          (index) => Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _currentImageIndex == index
                                  ? Colors.white
                                  : Colors.white.withOpacity(0.5),
                            ),
                          ),
                        ),
                      ),
                    ),
                  
                  // Gradient overlay
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 150,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Info
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        widget.place.name,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      
                      // Rating and Reviews
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber[700], size: 24),
                          const SizedBox(width: 4),
                          Text(
                            widget.place.rating.toString(),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '(${widget.place.reviewsCount} تقييم)',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      
                      // Visit Count and Crowd Level
                      Row(
                        children: [
                          _buildInfoChip(
                            context,
                            icon: Icons.people,
                            label: '${widget.place.visitCount} زيارة',
                          ),
                          const SizedBox(width: 8),
                          _buildCrowdChip(widget.place.crowdLevel),
                          if (widget.place.isSponsored) ...[
                            const SizedBox(width: 8),
                            _buildInfoChip(
                              context,
                              icon: Icons.star,
                              label: 'مميز',
                              color: Colors.amber,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 16),
                      
                      // Category and Type
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Chip(
                            avatar: Icon(_getCategoryIcon(widget.place.category), size: 18),
                            label: Text(_getCategoryName(widget.place.category)),
                            backgroundColor: _getCategoryColor(widget.place.category).withOpacity(0.1),
                          ),
                          Chip(
                            label: Text(_getTypeName(widget.place.type)),
                            backgroundColor: Colors.grey[200],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Divider(height: 32),

                // Description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'نبذة عن المكان',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.place.description,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              height: 1.6,
                            ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Location Info
                _buildInfoCard(
                  context,
                  icon: Icons.location_on,
                  title: 'الموقع',
                  content: widget.place.location.address,
                  trailing: IconButton(
                    icon: const Icon(Icons.directions),
                    onPressed: () => _openInMaps(
                      widget.place.location.latitude,
                      widget.place.location.longitude,
                    ),
                  ),
                ),

                // Distance
                _buildInfoCard(
                  context,
                  icon: Icons.navigation,
                  title: 'المسافة',
                  content: '${widget.place.distance} كم من موقعك',
                ),

                // Opening Hours
                _buildInfoCard(
                  context,
                  icon: Icons.access_time,
                  title: 'ساعات العمل',
                  content: widget.place.openingHours,
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: widget.place.isOpen ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      widget.place.isOpen ? 'مفتوح' : 'مغلق',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),

                // Entry Fee
                _buildInfoCard(
                  context,
                  icon: Icons.attach_money,
                  title: 'رسوم الدخول',
                  content: widget.place.entryFee,
                ),

                const SizedBox(height: 24),

                // Facilities
                if (widget.place.facilities.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'المرافق والخدمات',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: widget.place.facilities.map((facility) {
                            return _buildFacilityChip(facility);
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],

                // Best Time to Visit
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green[200]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today, color: Colors.green[700]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'أفضل وقت للزيارة',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green[900],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _getBestTimeToVisit(widget.place.bestTimeToVisit),
                              style: TextStyle(color: Colors.green[800]),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Tags
                if (widget.place.tags.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الوسوم',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: widget.place.tags.map((tag) {
                            return Chip(
                              label: Text(_getTagName(tag)),
                              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                              padding: EdgeInsets.zero,
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 32),

                // Action Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _openInMaps(
                            widget.place.location.latitude,
                            widget.place.location.longitude,
                          ),
                          icon: const Icon(Icons.directions),
                          label: const Text('احصل على الاتجاهات'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () {
                          // TODO: Add to favorites
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تمت الإضافة للمفضلة')),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                        ),
                        child: const Icon(Icons.favorite_border),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton(
                        onPressed: () {
                          // TODO: Share functionality
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('مشاركة المكان')),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.all(16),
                        ),
                        child: const Icon(Icons.share),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(BuildContext context, {
    required IconData icon,
    required String label,
    Color? color,
  }) {
    final chipColor = color ?? Theme.of(context).primaryColor;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: chipColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: chipColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: chipColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCrowdChip(String crowdLevel) {
    Color color;
    String text;
    
    switch (crowdLevel.toLowerCase()) {
      case 'low':
        color = Colors.green;
        text = 'ازدحام قليل';
        break;
      case 'medium':
        color = Colors.orange;
        text = 'ازدحام متوسط';
        break;
      case 'high':
        color = Colors.red;
        text = 'ازدحام عالي';
        break;
      default:
        color = Colors.grey;
        text = crowdLevel;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.groups, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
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
      margin: const EdgeInsets.only(bottom: 12, left: 16, right: 16),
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

  Widget _buildFacilityChip(String facility) {
    final facilityInfo = _getFacilityInfo(facility);
    return Chip(
      avatar: Icon(facilityInfo['icon'] as IconData, size: 18),
      label: Text(facilityInfo['name'] as String),
      backgroundColor: Colors.blue[50],
    );
  }

  Map<String, dynamic> _getFacilityInfo(String facility) {
    switch (facility.toLowerCase()) {
      case 'parking':
        return {'icon': Icons.local_parking, 'name': 'موقف سيارات'};
      case 'restrooms':
        return {'icon': Icons.wc, 'name': 'دورات مياه'};
      case 'cafe':
        return {'icon': Icons.local_cafe, 'name': 'مقهى'};
      case 'restaurant':
        return {'icon': Icons.restaurant, 'name': 'مطعم'};
      case 'picnic_areas':
        return {'icon': Icons.deck, 'name': 'مناطق تنزه'};
      case 'playground':
        return {'icon': Icons.toys, 'name': 'ألعاب أطفال'};
      case 'walking_trails':
        return {'icon': Icons.directions_walk, 'name': 'مسارات مشي'};
      case 'viewpoints':
        return {'icon': Icons.landscape, 'name': 'نقاط إطلالة'};
      case 'guide_services':
        return {'icon': Icons.tour, 'name': 'خدمات دليل'};
      case 'souvenir_shop':
        return {'icon': Icons.shopping_bag, 'name': 'متجر تذكارات'};
      case 'bbq_areas':
        return {'icon': Icons.outdoor_grill, 'name': 'مناطق شواء'};
      case 'sports_courts':
        return {'icon': Icons.sports_tennis, 'name': 'ملاعب رياضية'};
      case 'atm':
        return {'icon': Icons.atm, 'name': 'صراف آلي'};
      default:
        return {'icon': Icons.check_circle, 'name': facility};
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'nature':
        return Icons.park;
      case 'culture':
        return Icons.account_balance;
      case 'adventure':
        return Icons.terrain;
      case 'entertainment':
        return Icons.celebration;
      default:
        return Icons.place;
    }
  }

  String _getCategoryName(String category) {
    switch (category.toLowerCase()) {
      case 'nature':
        return 'طبيعة';
      case 'culture':
        return 'ثقافة';
      case 'adventure':
        return 'مغامرة';
      case 'entertainment':
        return 'ترفيه';
      default:
        return category;
    }
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'nature':
        return Colors.green;
      case 'culture':
        return Colors.purple;
      case 'adventure':
        return Colors.orange;
      case 'entertainment':
        return Colors.pink;
      default:
        return Colors.blue;
    }
  }

  String _getTypeName(String type) {
    switch (type.toLowerCase()) {
      case 'forest':
        return 'غابة';
      case 'heritage':
        return 'تراثي';
      case 'park':
        return 'منتزه';
      case 'mountain':
        return 'جبل';
      case 'market':
        return 'سوق';
      case 'museum':
        return 'متحف';
      case 'restaurant':
        return 'مطعم';
      default:
        return type;
    }
  }

  String _getTagName(String tag) {
    switch (tag.toLowerCase()) {
      case 'family_friendly':
        return 'مناسب للعائلات';
      case 'photography':
        return 'تصوير';
      case 'hiking':
        return 'تسلق';
      case 'nature':
        return 'طبيعة';
      case 'heritage':
        return 'تراث';
      case 'culture':
        return 'ثقافة';
      case 'history':
        return 'تاريخ';
      case 'kids':
        return 'أطفال';
      case 'picnic':
        return 'نزهة';
      case 'sports':
        return 'رياضة';
      case 'shopping':
        return 'تسوق';
      case 'food':
        return 'طعام';
      case 'souvenirs':
        return 'تذكارات';
      case 'camping':
        return 'تخييم';
      case 'adventure':
        return 'مغامرة';
      case 'viewpoint':
        return 'إطلالة';
      default:
        return tag;
    }
  }

  String _getBestTimeToVisit(String time) {
    switch (time.toLowerCase()) {
      case 'year_round':
        return 'طوال العام';
      case 'spring_autumn':
        return 'الربيع والخريف';
      case 'spring_summer':
        return 'الربيع والصيف';
      case 'winter':
        return 'الشتاء';
      case 'summer':
        return 'الصيف';
      default:
        return time;
    }
  }

  void _openInMaps(double lat, double lng) async {
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }
}
