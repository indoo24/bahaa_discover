import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class OfflineSetupScreen extends StatefulWidget {
  const OfflineSetupScreen({super.key});

  @override
  State<OfflineSetupScreen> createState() => _OfflineSetupScreenState();
}

class _OfflineSetupScreenState extends State<OfflineSetupScreen> {
  bool _mapsDownloaded = false;
  bool _placesDownloaded = false;
  bool _trailsDownloaded = false;
  bool _guidesDownloaded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الوضع بدون إنترنت'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header Card
          Card(
            color: AppColors.primary.withOpacity(0.1),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.cloud_off, size: 48, color: AppColors.primary),
                  SizedBox(height: 12),
                  Text(
                    'تصفح بدون إنترنت',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'قم بتحميل المحتوى للوصول إليه في أي وقت بدون اتصال بالإنترنت',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Download Options
          _buildDownloadOption(
            'خرائط المنطقة',
            'تحميل خرائط منطقة الباحة الكاملة',
            Icons.map,
            '45 MB',
            _mapsDownloaded,
            (value) => setState(() => _mapsDownloaded = value),
          ),

          _buildDownloadOption(
            'معلومات الأماكن',
            'تفاصيل جميع الأماكن السياحية',
            Icons.place,
            '12 MB',
            _placesDownloaded,
            (value) => setState(() => _placesDownloaded = value),
          ),

          _buildDownloadOption(
            'مسارات المشي',
            'خرائط ونقاط جميع المسارات',
            Icons.hiking,
            '8 MB',
            _trailsDownloaded,
            (value) => setState(() => _trailsDownloaded = value),
          ),

          _buildDownloadOption(
            'الأدلة السياحية',
            'أدلة PDF الأساسية',
            Icons.book,
            '25 MB',
            _guidesDownloaded,
            (value) => setState(() => _guidesDownloaded = value),
            isPremium: true,
          ),

          const SizedBox(height: 24),

          // Download All Button
          ElevatedButton.icon(
            onPressed: () {
              _downloadAll();
            },
            icon: const Icon(Icons.download),
            label: const Text('تحميل الكل'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),

          const SizedBox(height: 16),

          // Storage Info
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'المساحة المستخدمة',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${_calculateUsedSpace()} MB',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDownloadOption(
    String title,
    String subtitle,
    IconData icon,
    String size,
    bool isDownloaded,
    Function(bool) onChanged, {
    bool isPremium = false,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: SwitchListTile(
        value: isDownloaded,
        onChanged: isPremium
            ? (value) => _showPremiumDialog()
            : (value) {
                onChanged(value);
                if (value) {
                  _showDownloadDialog(title, size);
                }
              },
        title: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      if (isPremium) ...[
                        const SizedBox(width: 8),
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                      ],
                    ],
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8, right: 36),
          child: Text(
            size,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[500],
            ),
          ),
        ),
        activeColor: AppColors.primary,
      ),
    );
  }

  void _downloadAll() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تحميل جميع المحتويات'),
        content: const Text(
          'سيتم تحميل حوالي 90 MB من البيانات. هل تريد المتابعة؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _mapsDownloaded = true;
                _placesDownloaded = true;
                _trailsDownloaded = true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم تحميل جميع المحتويات بنجاح'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
            ),
            child: const Text('تحميل'),
          ),
        ],
      ),
    );
  }

  void _showDownloadDialog(String content, String size) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('جاري تحميل $content ($size)...'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showPremiumDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.star, color: Colors.amber),
            SizedBox(width: 8),
            Text('محتوى مميز'),
          ],
        ),
        content: const Text(
          'هذه الميزة متاحة فقط لأعضاء البريميوم. قم بالترقية للوصول إلى جميع المزايا.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('لاحقاً'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Navigate to premium screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
            ),
            child: const Text('ترقية الآن'),
          ),
        ],
      ),
    );
  }

  int _calculateUsedSpace() {
    int space = 0;
    if (_mapsDownloaded) space += 45;
    if (_placesDownloaded) space += 12;
    if (_trailsDownloaded) space += 8;
    if (_guidesDownloaded) space += 25;
    return space;
  }
}
