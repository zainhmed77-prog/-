



import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart'; // لإضافة نسخ النص

import '../HomePage/home_page.dart'; 

// أنواع قوة كلمة المرور (نقلت خارج الكلاس)
enum PasswordStrength {
  none,
  weak,
  medium,
  strong
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with SingleTickerProviderStateMixin {
  // المتحكمات في نصوص الحقول
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  // مفتاح للتحقق من صحة المدخلات
  final _formKey = GlobalKey<FormState>();

  // متغيرات التحكم
  bool _showLoginPage = false;
  bool _imageLoaded = false;
  bool _showPassword = false;
  bool _rememberMe = false;
  bool _canSkip = false;
  double _animationValue = 0.0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  PasswordStrength _passwordStrength = PasswordStrength.none; // تم التصحيح هنا

  @override
  void initState() {
    super.initState();
    
    // إعداد الأنيميشن
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    
    _fadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
    
    // تشغيل الأنيميشن بعد بدء الصفحة مباشرة
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
    });
    
    // بعد 3 ثواني، إظهار صفحة تسجيل الدخول
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showLoginPage = true;
        });
      }
    });
    
    // بعد 1.5 ثانية، إظهار زر التخطي
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _canSkip = true;
        });
      }
    });
    
    // محاكاة تحميل الصورة
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _imageLoaded = true;
        });
      }
    });
    
    // تحديث قيمة الأنيميشن
    _animationController.addListener(() {
      if (mounted) {
        setState(() {
          _animationValue = _animationController.value;
        });
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  // دالة تحليل قوة كلمة المرور
  void _analyzePasswordStrength(String password) {
    if (password.isEmpty) {
      setState(() {
        _passwordStrength = PasswordStrength.none;
      });
      return;
    }

    int score = 0;
    
    // الطول
    if (password.length >= 8) score++;
    if (password.length >= 12) score++;
    
    // وجود أحرف كبيرة
    if (password.contains(RegExp(r'[A-Z]'))) score++;
    
    // وجود أرقام
    if (password.contains(RegExp(r'[0-9]'))) score++;
    
    // وجود رموز خاصة
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score++;
    
    // تحديد القوة
    setState(() {
      if (score <= 1) {
        _passwordStrength = PasswordStrength.weak;
      } else if (score <= 3) {
        _passwordStrength = PasswordStrength.medium;
      } else {
        _passwordStrength = PasswordStrength.strong;
      }
    });
  }

  // دالة الحصول على لون قوة كلمة المرور
  Color _getPasswordStrengthColor() {
    switch (_passwordStrength) {
      case PasswordStrength.weak:
        return Colors.red;
      case PasswordStrength.medium:
        return Colors.orange;
      case PasswordStrength.strong:
        return Colors.green;
      case PasswordStrength.none:
        return Colors.grey;
    }
  }

  // دالة الحصول على نص قوة كلمة المرور
  String _getPasswordStrengthText() {
    switch (_passwordStrength) {
      case PasswordStrength.weak:
        return 'ضعيفة';
      case PasswordStrength.medium:
        return 'متوسطة';
      case PasswordStrength.strong:
        return 'قوية';
      case PasswordStrength.none:
        return '';
    }
  }

  // دالة نسخ البريد الإلكتروني
  void _copyEmail() {
    if (_emailController.text.isNotEmpty) {
      Clipboard.setData(ClipboardData(text: _emailController.text));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('تم نسخ البريد الإلكتروني'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // دالة تسجيل الدخول
  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      final email = _emailController.text.trim();
      final password = _passwordController.text.trim();

      // التحقق من البيانات المطلوبة
      if (email == "z@gmail.com" && password == "123456") {
        // رسالة نجاح تظهر في الأسفل
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("تم تسجيل دخولك بنجاح ✅"),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );

        // الانتقال لصفحة الهوم بيج
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      } else {
        // رسالة خطأ في حال كانت البيانات غير مطابقة
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("البريد الإلكتروني أو كلمة المرور غير صحيحة! ❌"),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  // دالة التحقق من صحة البريد الإلكتروني
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'الحقل مطلوب';
    }
    
    // تحقق من صيغة البريد الإلكتروني
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) {
      return 'البريد الإلكتروني غير صالح';
    }
    
    return null;
  }

  // دالة التحقق من صحة كلمة المرور
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'الحقل مطلوب';
    }
    
    if (value.length < 6) {
      return 'كلمة المرور قصيرة (6 أحرف على الأقل)';
    }
    
    return null;
  }

  // دالة تخطي شاشة الانتظار
  void _skipSplash() {
    _animationController.stop();
    setState(() {
      _showLoginPage = true;
    });
  }

  // دالة تسجيل حساب جديد
  void _handleSignUp() {
    Get.defaultDialog(
      title: 'إنشاء حساب جديد',
      middleText: 'هذه الميزة قيد التطوير\nسيتم إضافتها قريباً',
      textConfirm: 'حسناً',
      confirmTextColor: Colors.white,
      onConfirm: () => Get.back(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // إذا لم يحن وقت إظهار صفحة تسجيل الدخول، اعرض الصورة
    if (!_showLoginPage) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            // خلفية سوداء كإحتياطي
            Container(
              color: Colors.black,
            ),
            
            // مؤشر تحميل أثناء تحميل الصورة
            if (!_imageLoaded)
              Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              ),
            
            // الصورة التي تملأ الشاشة
            if (_imageLoaded)
              Center(
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    child: Image.asset(
                      'assets/images/cars/zin.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        // في حال وجود خطأ في تحميل الصورة
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.error_outline,
                                color: Colors.white,
                                size: 60,
                              ),
                              SizedBox(height: 16),
                          
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            
            // طبقة تدرج لوني لتحسين مظهر الصورة
            if (_imageLoaded)
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withOpacity(0.3),
                      Colors.transparent,
                      Colors.transparent,
                      Colors.black.withOpacity(0.3),
                    ],
                  ),
                ),
              ),
            
            // مؤشر التحميل مع النسبة المئوية
            Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  // نص ترويجي (اختياري)
                  AnimatedOpacity(
                    opacity: _showLoginPage ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 500),
                    child: const Text(
                      ' إشراف الاستاذ م.عيسى الجماعي ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                            blurRadius: 10,
                            color: Colors.black,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // مؤشر تحميل خطي مع النسبة المئوية
                  AnimatedOpacity(
                    opacity: _showLoginPage ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 500),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Column(
                        children: [
                          // مؤشر تقدم
                          LinearProgressIndicator(
                            value: _animationValue,
                            backgroundColor: Colors.white.withOpacity(0.3),
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                            minHeight: 8,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          const SizedBox(height: 10),
                          
                          // النسبة المئوية
                          Text(
                            '${(_animationValue * 100).toInt()}%',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // زر التخطي
            if (_canSkip)
              Positioned(
                top: 50,
                right: 20,
                child: AnimatedOpacity(
                  opacity: _showLoginPage ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 500),
                  child: GestureDetector(
                    onTap: _skipSplash,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'تخطي',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            Icons.skip_next_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
    }

    // بعد 3 ثواني، اعرض صفحة تسجيل الدخول
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            colors: [
              Colors.indigo.shade900,
              Colors.indigo.shade700,
              Colors.indigo.shade400,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // زر الرجوع (اختياري)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      _showLoginPage = false;
                      _animationController.reset();
                      _animationController.forward();
                      Future.delayed(const Duration(seconds: 3), () {
                        if (mounted) {
                          setState(() {
                            _showLoginPage = true;
                          });
                        }
                      });
                    });
                  },
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
              
              // العنوان
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "تسجيل الدخول", 
                      style: TextStyle(
                        color: Colors.white, 
                        fontSize: 36, 
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "مرحباً بك مجدداً", 
                      style: TextStyle(
                        color: Colors.white, 
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(40), 
                      topRight: Radius.circular(40),
                    ),
                  ),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: <Widget>[
                            const SizedBox(height: 20),
                            
                            // صندوق الحقول مع ظل خفيف
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.indigo.shade100,
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: <Widget>[
                                  // حقل البريد الإلكتروني مع زر النسخ
                                  TextFormField(
                                    controller: _emailController,
                                    decoration: InputDecoration(
                                      hintText: "البريد الإلكتروني",
                                      hintStyle: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 16,
                                      ),
                                      border: InputBorder.none,
                                      prefixIcon: Icon(
                                        Icons.email_outlined,
                                        color: Colors.indigo.shade700,
                                      ),
                                      suffixIcon: _emailController.text.isNotEmpty
                                          ? IconButton(
                                              onPressed: _copyEmail,
                                              icon: Icon(
                                                Icons.copy_outlined,
                                                color: Colors.indigo.shade700,
                                                size: 20,
                                              ),
                                            )
                                          : null,
                                      contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 18,
                                      ),
                                    ),
                                    validator: _validateEmail,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                  
                                  const Divider(height: 1, thickness: 1),
                                  
                                  // حقل كلمة المرور مع زر الإظهار/الإخفاء
                                  TextFormField(
                                    controller: _passwordController,
                                    obscureText: !_showPassword,
                                    decoration: InputDecoration(
                                      hintText: "كلمة المرور",
                                      hintStyle: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 16,
                                      ),
                                      border: InputBorder.none,
                                      prefixIcon: Icon(
                                        Icons.lock_outline,
                                        color: Colors.indigo.shade700,
                                      ),
                                      suffixIcon: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _showPassword = !_showPassword;
                                          });
                                        },
                                        icon: Icon(
                                          _showPassword 
                                              ? Icons.visibility_off_outlined 
                                              : Icons.visibility_outlined,
                                          color: Colors.indigo.shade700,
                                          size: 20,
                                        ),
                                      ),
                                      contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 18,
                                      ),
                                    ),
                                    validator: _validatePassword,
                                    onChanged: _analyzePasswordStrength,
                                    textInputAction: TextInputAction.done,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey.shade800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            // مؤشر قوة كلمة المرور
                            if (_passwordStrength != PasswordStrength.none)
                              Padding(
                                padding: const EdgeInsets.only(top: 12, right: 8, left: 8),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          // شريط التقدم الملون
                                          Container(
                                            height: 6,
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade200,
                                              borderRadius: BorderRadius.circular(3),
                                            ),
                                            child: FractionallySizedBox(
                                              alignment: Alignment.centerLeft,
                                              widthFactor: _passwordStrength == PasswordStrength.weak 
                                                  ? 0.33 
                                                  : _passwordStrength == PasswordStrength.medium 
                                                      ? 0.66 
                                                      : 1.0,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: _getPasswordStrengthColor(),
                                                  borderRadius: BorderRadius.circular(3),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          
                                          // نص القوة
                                          Text(
                                            'قوة كلمة المرور: ${_getPasswordStrengthText()}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: _getPasswordStrengthColor(),
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    
                                    // أيقونة القوة
                                    Icon(
                                      _passwordStrength == PasswordStrength.strong
                                          ? Icons.verified_outlined
                                          : Icons.info_outline_rounded,
                                      color: _getPasswordStrengthColor(),
                                      size: 18,
                                    ),
                                  ],
                                ),
                              ),
                            
                            const SizedBox(height: 16),
                            
                            // صف خيار "تذكرني" و"نسيت كلمة المرور؟"
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  // خيار "تذكرني"
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _rememberMe = !_rememberMe;
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 20,
                                          height: 20,
                                          decoration: BoxDecoration(
                                            color: _rememberMe 
                                                ? Colors.indigo.shade700 
                                                : Colors.transparent,
                                            borderRadius: BorderRadius.circular(4),
                                            border: Border.all(
                                              color: _rememberMe 
                                                  ? Colors.indigo.shade700 
                                                  : Colors.grey.shade400,
                                              width: 2,
                                            ),
                                          ),
                                          child: _rememberMe
                                              ? const Icon(
                                                  Icons.check,
                                                  color: Colors.white,
                                                  size: 14,
                                                )
                                              : null,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          'تذكرني',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey.shade700,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  
                                  // رابط "نسيت كلمة المرور؟"
                                  GestureDetector(
                                    onTap: () {
                                      Get.defaultDialog(
                                        title: 'نسيت كلمة المرور؟',
                                        middleText: 'أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة التعيين',
                                        textConfirm: 'إرسال',
                                        textCancel: 'إلغاء',
                                        confirmTextColor: Colors.white,
                                        onConfirm: () => Get.back(),
                                      );
                                    },
                                    child: Text(
                                      'نسيت كلمة المرور؟',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.indigo.shade700,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 30),
                            
                            // زر تسجيل الدخول
                            GestureDetector(
                              onTap: _handleLogin,
                              child: Container(
                                height: 56,
                                margin: const EdgeInsets.symmetric(horizontal: 20),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.indigo.shade800,
                                      Colors.indigo.shade600,
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                  borderRadius: BorderRadius.circular(28),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.indigo.shade300,
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: const Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "دخول", 
                                        style: TextStyle(
                                          color: Colors.white, 
                                          fontWeight: FontWeight.bold, 
                                          fontSize: 18,
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Icon(
                                        Icons.arrow_forward_rounded,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // أو باستخدام
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                    'أو',
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 24),
                            
                            // زر تسجيل الدخول السريع (للتجربة)
                            GestureDetector(
                              onTap: () {
                                _emailController.text = 'z@gmail.com';
                                _passwordController.text = '123456';
                                _handleLogin();
                              },
                              child: Container(
                                height: 50,
                                margin: const EdgeInsets.symmetric(horizontal: 20),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                    width: 1,
                                  ),
                                ),
                                child: const Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.bolt_rounded,
                                        color: Colors.amber,
                                        size: 20,
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        "تسجيل دخول سريع (تجريبي)", 
                                        style: TextStyle(
                                          color: Colors.grey, 
                                          fontWeight: FontWeight.w500, 
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 32),
                            
                            // رابط التسجيل الجديد
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'ليس لديك حساب؟ ',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 15,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: _handleSignUp,
                                  child: Text(
                                    'سجل الآن',
                                    style: TextStyle(
                                      color: Colors.indigo.shade700,
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            
                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}