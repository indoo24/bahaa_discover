import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _locationEnabled = true;
  bool _offlineMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الإعدادات'),
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          
          // General Settings
          _buildSectionHeader(context, 'الإعدادات العامة'),
          SwitchListTile(
            title: const Text('الإشعارات'),
            subtitle: const Text('تلقي إشعارات حول الفعاليات الجديدة'),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('خدمات الموقع'),
            subtitle: const Text('السماح للتطبيق بالوصول إلى موقعك'),
            value: _locationEnabled,
            onChanged: (value) {
              setState(() {
                _locationEnabled = value;
              });
            },
          ),
          SwitchListTile(
            title: const Text('الوضع دون اتصال'),
            subtitle: const Text('استخدام البيانات المحفوظة محلياً'),
            value: _offlineMode,
            onChanged: (value) {
              setState(() {
                _offlineMode = value;
              });
            },
          ),

          const Divider(height: 32),

          // App Info
          _buildSectionHeader(context, 'معلومات التطبيق'),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('الإصدار'),
            trailing: const Text('1.0.0'),
          ),
          ListTile(
            leading: const Icon(Icons.code),
            title: const Text('رقم البناء'),
            trailing: const Text('100'),
          ),

          const Divider(height: 32),

          // Cache
          _buildSectionHeader(context, 'التخزين'),
          ListTile(
            leading: const Icon(Icons.delete_outline),
            title: const Text('مسح ذاكرة التخزين المؤقت'),
            subtitle: const Text('حذف البيانات المحفوظة مؤقتاً'),
            onTap: () {
              _showClearCacheDialog();
            },
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey[600],
        ),
      ),
    );
  }

  void _showClearCacheDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('مسح ذاكرة التخزين'),
        content: const Text('هل أنت متأكد من حذف البيانات المؤقتة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم مسح ذاكرة التخزين')),
              );
            },
            child: const Text('مسح', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
