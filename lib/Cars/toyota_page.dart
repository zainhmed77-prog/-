import 'package:cartools/AppBar/appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ToyotaPage extends StatelessWidget {
  const ToyotaPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[50],
      // appBar: AppBar(
      //   title: const Text(
      //     'تويوتا - معرض السيارات',
      //     style: TextStyle(
      //       fontWeight: FontWeight.bold,
      //     ),
      //   ),
      //   centerTitle: true,
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back_ios_new_rounded),
      //     onPressed: () => Get.back(),
      //   ),
      //   backgroundColor: Colors.red[900],
      //   elevation: 0,
      //   flexibleSpace: Container(
      //     decoration: BoxDecoration(
      //       gradient: LinearGradient(
      //         colors: [Colors.red[900]!, Colors.red[700]!],
      //         begin: Alignment.topLeft,
      //         end: Alignment.bottomRight,
      //       ),
      //     ),
      //   ),
      // ),
      // appBar: CustomAppBar(title: "الرئسية",),
          //  drawer: AccountDrawer(userEmail: "zain@gmail.com",),

          appBar: CustomAppBar(
  title: "Toyota",
  showBackButton: true, // ← هذا يضيف زر الرجوع
  showMenuIcon: true, // يضيف زر القائمة لفتح الدراور
  showNotificationIcon: true,
  notificationCount: 3,
  showProfileIcon: true,
),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.red[900]!, Colors.red[700]!],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  '🚗',
                  style: TextStyle(fontSize: 50),
                ),
                const SizedBox(height: 10),
                const Text(
                  'رؤية جديدة للقيادة الفاخرة',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'الجودة والابتكار منذ 1937',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _buildStatCard('⭐', 'الجودة', 'الأولى عالمياً'),
                const SizedBox(width: 10),
                _buildStatCard('🚀', 'المبيعات', '+10 مليون سنوياً'),
                const SizedBox(width: 10),
                _buildStatCard('🛡️', 'الضمان', '10 سنوات'),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Text(
              '🚙 السيارات المتاحة',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ),
          
          const SizedBox(height: 15),
          
          // Cars List with CORRECTED image paths
          _buildCarCard(
            'تويوتا كامري 2024',
            'assets/images/cars/toyota/1.jpg',
            4.8,
            25000,
            'سيارة سيدان فاخرة بتصميم عصري',
            {
              'المحرك': '2.5 لتر - 4 سلندر',
              'القوة': '203 حصان',
              'ناقل الحركة': 'أوتوماتيك 8 سرعات',
              'الوقود': 'هايبرد - 22 كم/لتر',
              'الأمان': '5 نجوم',
              'الضمان': '5 سنوات',
            },
            ['أحمر', 'أسود', 'أبيض', 'فضي'],
          ),
          
          _buildCarCard(
            'تويوتا لاندكروزر 2024',
             'assets/images/cars/toyota/2.jpg',
            4.9,
            85000,
            'ملك الطرق الوعرة بفخامة لا تقهر',
            {
              'المحرك': '4.0 لتر V6',
              'القوة': '271 حصان',
              'ناقل الحركة': 'أوتوماتيك 6 سرعات',
              'الدفع': 'رباعي 4x4',
              'السعة': '8 ركاب',
              'الضمان': '7 سنوات',
            },
            ['أبيض لؤلؤي', 'أسود', 'بني معدني'],
          ),
          
          _buildCarCard(
            'تويوتا كورولا 2024',
            'assets/images/cars/toyota/3.jpg',
            4.7,
            20000,
            'السيارة الأكثر مبيعاً في العالم',
            {
              'المحرك': '1.8 لتر - 4 سلندر',
              'القوة': '139 حصان',
              'ناقل الحركة': 'CVT',
              'الوقود': '17 كم/لتر',
              'التقنية': 'شاشة 8 بوصة',
              'الضمان': '3 سنوات',
            },
            ['أبيض', 'رمادي', 'أزرق', 'أحمر'],
          ),
          
          _buildCarCard(
            'تويوتا بريوس 2024',
            'assets/images/cars/toyota/4.jpg',
            4.6,
            28000,
            'الهايبرد الأكثر تطوراً',
            {
              'المحرك': 'هايبرد 1.8 لتر',
              'القوة': '121 حصان',
              'الوقود': '27 كم/لتر',
              'البطارية': 'ضمان 10 سنوات',
              'الشحن': 'شحن ذكي',
              'الانبعاثات': 'صديق للبيئة',
            },
            ['أبيض', 'فضي', 'أزرق معدني'],
          ),
          
        
          
          const SizedBox(height: 30),
          
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.red[50]!, Colors.white],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(0.1),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '✨ مميزات تويوتا',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 15),
                _buildFeature('🛡️', 'أعلى معايير الأمان عالمياً'),
                _buildFeature('🔋', 'ضمان بطارية حتى 10 سنوات'),
                _buildFeature('💨', 'كفاءة وقود استثنائية'),
                _buildFeature('📱', 'تقنيات متطورة وذكاء اصطناعي'),
                _buildFeature('🌱', 'مراكز صيانة في كل مدينة'),
              ],
            ),
          ),
          
          const SizedBox(height: 40),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.bottomSheet(
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '📞 تواصل معنا',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  ListTile(
                    leading: Icon(Icons.phone, color: Colors.red),
                    title: Text('800-123-4567'),
                  ),
                  ListTile(
                    leading: Icon(Icons.email, color: Colors.red),
                    title: Text('toyota@showroom.com'),
                  ),
                  ListTile(
                    leading: Icon(Icons.location_on, color: Colors.red),
                    title: Text('الرياض - طريق الملك فهد'),
                  ),
                ],
              ),
            ),
          );
        },
        backgroundColor: Colors.red[900],
        foregroundColor: Colors.white,
        icon: const Icon(Icons.phone),
        label: const Text(
          'اتصل بنا',
        ),
      ),
    );
  }

  Widget _buildStatCard(String emoji, String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 5),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarCard(
    String name,
    String image,
    double rating,
    int price,
    String description,
    Map<String, String> specs,
    List<String> colors,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  image: DecorationImage(
                    image: AssetImage(image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 15,
                left: 15,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        for (int i = 0; i < 5; i++)
                          Icon(
                            i < rating.floor()
                                ? Icons.star
                                : (i < rating ? Icons.star_half : Icons.star_border),
                            color: Colors.amber,
                            size: 20,
                          ),
                        const SizedBox(width: 5),
                        Text(
                          rating.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 15,
                right: 15,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red[900],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '\$$price',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                  ),
                ),
                
                const SizedBox(height: 20),
                
                const Text(
                  '⚙️ المواصفات التقنية',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 3,
                  ),
                  itemCount: specs.length,
                  itemBuilder: (context, index) {
                    final key = specs.keys.elementAt(index);
                    final value = specs[key];
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        children: [
                          Text(
                            '$key: ',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              value!,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                
                const SizedBox(height: 20),
                
                const Text(
                  '🎨 الألوان المتاحة',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: colors
                      .map(
                        (color) => Container(
                          width: 30,
                          height: 30,
                          margin: const EdgeInsets.only(left: 8),
                          decoration: BoxDecoration(
                            color: _getColorFromName(color),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey[300]!),
                          ),
                        ),
                      )
                      .toList(),
                ),
                
                const SizedBox(height: 25),
                
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Get.defaultDialog(
                            title: '🛒 إضافة إلى السلة',
                            middleText: 'تم إضافة $name إلى سلة المشتريات',
                            textConfirm: 'موافق',
                            confirmTextColor: Colors.white,
                            onConfirm: () => Get.back(),
                            buttonColor: Colors.red[900],
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red[900],
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.shopping_cart, size: 20),
                        label: const Text(
                          'أضف إلى السلة',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Get.to(() => const CarDetailsPage());
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: BorderSide(color: Colors.red[900]!),
                        ),
                        icon: Icon(Icons.remove_red_eye, color: Colors.red[900]),
                        label: Text(
                          'عرض التفاصيل',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.red[900],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(String emoji, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'أحمر':
        return Colors.red;
      case 'أسود':
        return Colors.black;
      case 'أبيض':
        return Colors.white;
      case 'فضي':
        return Colors.grey[400]!;
      case 'رمادي':
        return Colors.grey;
      case 'أزرق':
        return Colors.blue;
      case 'أبيض لؤلؤي':
        return const Color(0xFFF5F5F5);
      case 'بني معدني':
        return const Color(0xFF8B4513);
      case 'أزرق معدني':
        return const Color(0xFF4682B4);
      default:
        return Colors.grey;
    }
  }
}

class CarDetailsPage extends StatelessWidget {
  const CarDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل السيارة'),
        backgroundColor: Colors.red[900],
      ),
      body: const Center(
        child: Text('صفحة التفاصيل الكاملة'),
      ),
    );
  }
}