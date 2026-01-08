import 'package:cartools/Login/login.dart';
import 'package:flutter/material.dart';

class AccountDrawer extends StatefulWidget {
  final String userEmail;
  
  const AccountDrawer({
    super.key,
    required this.userEmail,
  });

  @override
  State<AccountDrawer> createState() => _AccountDrawerState();
}

class _AccountDrawerState extends State<AccountDrawer> {
  // معلومات الحساب المزيفة (يمكن استبدالها بمعلومات حقيقية)
  Map<String, String> userInfo = {
    'الاسم': 'زين العابدين',
    'البريد الإلكتروني': '',
    'رقم الهاتف': '+967772076915',
    'المدينة': 'إب',
    'تاريخ التسجيل': '2026-01-1',
    'الحالة': 'نشط',
  };

  @override
  void initState() {
    super.initState();
    // تعيين البريد الإلكتروني المستلم
    userInfo[''] = widget.userEmail;
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            // رأس الدراور (Header)
            _buildDrawerHeader(),
            
            // معلومات الحساب
            _buildAccountInfoSection(),
            
            const Divider(height: 1, color: Colors.grey),
            
            // قائمة الخيارات
            _buildMenuItems(),
            
            const Spacer(),
            
            // زر تسجيل الخروج
            _buildLogoutButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return Container(
      color: Colors.indigo[900],
      padding: const EdgeInsets.only(
        top: 50,
        bottom: 20,
        left: 20,
        right: 20,
      ),
      child: Column(
        children: [
          // صورة البروفايل
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(
              Icons.person,
              size: 50,
              color: Colors.indigo,
            ),
          ),
          const SizedBox(height: 15),
          // اسم المستخدم
          Text(
            userInfo['الاسم']!,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          // البريد الإلكتروني
          Text(
            widget.userEmail,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildAccountInfoSection() {
    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'معلومات الحساب',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 15),
            
            // عرض معلومات الحساب
            ...userInfo.entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 30,
                      alignment: Alignment.center,
                      child: Icon(
                        _getIconForField(entry.key),
                        size: 20,
                        color: Colors.indigo[700],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.key,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            entry.value,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItems() {
    final List<Map<String, dynamic>> menuItems = [
      {'title': 'الإعدادات', 'icon': Icons.settings},
      {'title': 'تغيير كلمة المرور', 'icon': Icons.lock_reset},
      {'title': 'المفضلة', 'icon': Icons.favorite_border},
      {'title': 'سجل النشاطات', 'icon': Icons.history},
      {'title': 'المساعدة', 'icon': Icons.help_outline},
    ];

    return Column(
      children: menuItems.map((item) {
        return ListTile(
          leading: Icon(
            item['icon'],
            color: Colors.indigo[700],
          ),
          title: Text(
            item['title'],
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
          trailing: const Icon(Icons.chevron_left, color: Colors.grey),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('تم النقر على ${item['title']}'),
                backgroundColor: Colors.indigo[900],
              ),
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: ElevatedButton.icon(
        onPressed: _handleLogout,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          elevation: 5,
        ),
        icon: const Icon(Icons.logout),
        label: const Text(
          'تسجيل الخروج',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  IconData _getIconForField(String field) {
    switch (field) {
      case 'الاسم':
        return Icons.person_outline;
      case 'البريد الإلكتروني':
        return Icons.email_outlined;
      case 'رقم الهاتف':
        return Icons.phone_outlined;
      case 'المدينة':
        return Icons.location_on_outlined;
      case 'تاريخ التسجيل':
        return Icons.calendar_today_outlined;
      case 'الحالة':
        return Icons.check_circle_outline;
      default:
        return Icons.info_outline;
    }
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('هل أنت متأكد أنك تريد تسجيل الخروج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // إغلاق الـ AlertDialog
              
              // إغلاق الدراور أولاً
              Navigator.pop(context);
              
              // الانتقال إلى صفحة تسجيل الدخول مع إزالة جميع الصفحات من الـ Stack
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
                (route) => false,
              );
              
              // إظهار رسالة نجاح
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم تسجيل الخروج بنجاح'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
  }
}