

import 'package:cartools/AppBar/appbar.dart';
import 'package:cartools/Drawer/account_drawer.dart';
import 'package:cartools/Cars/HyundaiPage.dart';
import 'package:cartools/Cars/LexusPage.dart';
import 'package:cartools/Cars/MercedesPage.dart';
import 'package:cartools/Cars/bmw.dart';
import 'package:cartools/Cars/toyota_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // بيانات الشركات مع الوصف النصي للصور
  final List<CarCompany> _companies = [
    CarCompany(
      name: 'تويوتا',
      imagePath: 'assets/images/toyota.png',
      color: Colors.red,
      imageDescription: 'شعار شركة تويوتا اليابانية',
    ),
    CarCompany(
      name: 'مرسيدس',
      imagePath: 'assets/images/mercedes.png',
      color: Colors.black,
      imageDescription: 'شعار شركة مرسيدس الألمانية',
    ),
    CarCompany(
      name: 'بي إم دبليو',
      imagePath: 'assets/images/bmw.png',
      color: Colors.blue,
      imageDescription: 'شعار شركة بي إم دبليو الألمانية',
    ),
    CarCompany(
      name: 'هيونداي',
      imagePath: 'assets/images/hyundai.png',
      color: Color(0xFF002D5B), // أزرق داكن مخصص لهيونداي
      imageDescription: 'شعار شركة هيونداي الكورية',
    ),
    CarCompany(
      name: 'لكزس',
      imagePath: 'assets/images/lexus.png',
      color: Color(0xFF1A1A1A), // رمادي داكن مخصص للكزس
      imageDescription: 'شعار شركة لكزس اليابانية',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // حساب أبعاد الشاشة لتكيف التصميم
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
    // تحديد حجم البطاقات بناءً على حجم الشاشة
    final cardSize = screenWidth * 0.4;
    final fontSize = screenWidth < 600 ? 16.0 : 20.0;
    final titleFontSize = screenWidth < 600 ? 22.0 : 26.0;
    
    return Scaffold(
      appBar: CustomAppBar(
        title: "الرئيسية",
      ),
      drawer: AccountDrawer(userEmail: "zain@gmail.com"),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.grey[50]!,
                Colors.grey[100]!,
              ],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth < 600 ? 12.0 : 24.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // شعار التطبيق أو عنوان مميز
                _buildAppHeader(context, titleFontSize),
                
                SizedBox(height: screenHeight * 0.02),
                
                // عنوان الصفحة
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.02,
                  ),
                  child: Text(
                    'اختر ماركة سيارتك',
                    style: TextStyle(
                      fontSize: titleFontSize,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[900],
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
                
                SizedBox(height: screenHeight * 0.02),
                
                // وصف الصفحة
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.02,
                  ),
                  child: Text(
                    'اختر شركتك المفضلة ',
                    style: TextStyle(
                      fontSize: fontSize * 0.85,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
                
                SizedBox(height: screenHeight * 0.04),
                
                // شبكة بطاقات الشركات
                Expanded(
                  child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: screenWidth < 600 ? 2 : 3,
                      crossAxisSpacing: screenWidth * 0.04,
                      mainAxisSpacing: screenWidth * 0.04,
                      childAspectRatio: 0.85,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.02,
                      vertical: screenWidth * 0.02,
                    ),
                    itemCount: _companies.length,
                    itemBuilder: (context, index) {
                      return _buildCompanyCard(
                        context,
                        _companies[index],
                        cardSize,
                        fontSize,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // بناء رأس التطبيق مع الشعار
  Widget _buildAppHeader(BuildContext context, double titleFontSize) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // يمكنك إضافة أيقونة القائمة هنا إذا أردت
          Container(),
          
          // شعار التطبيق
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.directions_car,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              SizedBox(width: 12),
              Text(
                'CarTools',
                style: TextStyle(
                  fontSize: titleFontSize * 1.1,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // بناء بطاقة الشركة مع تحسينات التصميم
  Widget _buildCompanyCard(
    BuildContext context,
    CarCompany company,
    double cardSize,
    double fontSize,
  ) {
    return Semantics(
      // إضافة وصف نصي للصورة لتحسين إمكانية الوصول
      label: 'بطاقة ${company.name} - ${company.imageDescription}',
      button: true,
      child: GestureDetector(
        onTap: () => _navigateToCompanyPage(company.name),
        onTapDown: (_) {
          setState(() {});
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              shadowColor: company.color.withOpacity(0.3),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      company.color.withOpacity(0.08),
                      company.color.withOpacity(0.04),
                      Colors.white,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: company.color.withOpacity(0.2),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // حاوية الصورة مع وصف نصي
                    Semantics(
                      label: company.imageDescription,
                      child: Container(
                        width: cardSize * 0.6,
                        height: cardSize * 0.6,
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: company.color.withOpacity(0.1),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: company.color.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: Image.asset(
                          company.imagePath,
                          fit: BoxFit.contain,
                          semanticLabel: company.imageDescription,
                        ),
                      ),
                    ),
                    
                    SizedBox(height: cardSize * 0.08),
                    
                    // اسم الشركة
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        company.name,
                        style: TextStyle(
                          fontSize: fontSize,
                          fontWeight: FontWeight.w700,
                          color: company.color,
                          height: 1.3,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    
                    SizedBox(height: cardSize * 0.05),
                    
                    // زر التنقل مع أيقونة
                    Container(
                      width: cardSize * 0.4,
                      height: cardSize * 0.12,
                      decoration: BoxDecoration(
                        color: company.color.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: fontSize * 0.9,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'الدخول',
                            style: TextStyle(
                              fontSize: fontSize * 0.8,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // دالة التنقل مع تحسين الأداء
  void _navigateToCompanyPage(String companyName) {
    switch (companyName) {
      case 'تويوتا':
        Get.to(() => const ToyotaPage());
        break;
      case 'مرسيدس':
        Get.to(() => const MercedesPage());
        break;
      case 'بي إم دبليو':
        Get.to(() => const BmwPage());
        break;
      case 'هيونداي':
        Get.to(() => const HyundaiPage());
        break;
      case 'لكزس':
        Get.to(() => const LexusPage());
        break;
    }
  }
}

// نموذج بيانات الشركة
class CarCompany {
  final String name;
  final String imagePath;
  final Color color;
  final String imageDescription;

  CarCompany({
    required this.name,
    required this.imagePath,
    required this.color,
    required this.imageDescription,
  });
}