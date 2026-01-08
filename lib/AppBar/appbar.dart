import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final Widget? leading;
  final Color? backgroundColor;
  final Color? titleColor;
  final bool centerTitle;
  final double elevation;
  final double height;
  final Widget? flexibleSpace;
  final bool showLogo;
  final String? logoAssetPath;
  final double logoSize;
  final Gradient? gradient;
  final bool showProfileIcon;
  final VoidCallback? onProfilePressed;
  final String? profileImageUrl;
  final bool showNotificationIcon;
  final VoidCallback? onNotificationPressed;
  final int? notificationCount;
  final bool showMenuIcon;
  final VoidCallback? onMenuPressed;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.showBackButton = false,
    this.onBackPressed,
    this.leading,
    this.backgroundColor,
    this.titleColor,
    this.centerTitle = true,
    this.elevation = 3.0,
    this.height = 70.0, // تم تصغير الحجم
    this.flexibleSpace,
    this.showLogo = false,
    this.logoAssetPath,
    this.logoSize = 30,
    this.gradient,
    this.showProfileIcon = false,
    this.onProfilePressed,
    this.profileImageUrl,
    this.showNotificationIcon = false,
    this.onNotificationPressed,
    this.notificationCount,
    this.showMenuIcon = true, // إضافة زر القائمة لفتح الدراور
    this.onMenuPressed,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? Colors.white,
      elevation: elevation,
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      flexibleSpace: flexibleSpace ?? _buildFlexibleSpace(context),
      title: _buildTitle(context),
      leading: _buildLeading(context),
      actions: _buildActions(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(15), // حواف أقل استدارة
        ),
      ),
      toolbarHeight: height,
    );
  }

  Widget _buildFlexibleSpace(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient ?? _buildDefaultGradient(),
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(15),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 6,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }

  Gradient _buildDefaultGradient() {
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.blue.shade800,
        Colors.indigo.shade700,
      ],
    );
  }

  Widget? _buildLeading(BuildContext context) {
    if (leading != null) return leading;

    if (showBackButton) {
      return Container(
        margin: const EdgeInsets.only(left: 8),
        child: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
          onPressed: onBackPressed ?? () => Navigator.pop(context),
        ),
      );
    }

    // زر القائمة لفتح الدراور
    if (showMenuIcon) {
      return Builder(
        builder: (context) {
          return Container(
            margin: const EdgeInsets.only(left: 8),
            child: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.menu_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
              onPressed: onMenuPressed ??
                  () {
                    Scaffold.of(context).openDrawer();
                  },
            ),
          );
        },
      );
    }

    if (showLogo && logoAssetPath != null) {
      return Container(
        margin: const EdgeInsets.only(left: 12),
        child: Image.asset(
          logoAssetPath!,
          width: logoSize,
          height: logoSize,
          fit: BoxFit.contain,
        ),
      );
    }

    return null;
  }

  Widget _buildTitle(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showLogo && logoAssetPath != null && !showBackButton)
            Container(
              margin: const EdgeInsets.only(right: 8),
              child: Image.asset(
                logoAssetPath!,
                width: 28,
                height: 28,
                fit: BoxFit.contain,
              ),
            ),
          Flexible(
            child: Text(
              title,
              style: TextStyle(
                color: titleColor ?? Colors.white,
                fontSize: _getTitleFontSize(context),
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: centerTitle ? TextAlign.center : TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    final List<Widget> actionWidgets = [];

    // زر الإشعارات
    if (showNotificationIcon) {
      actionWidgets.add(
        _buildNotificationButton(context),
      );
    }

    // زر البروفايل
    if (showProfileIcon) {
      actionWidgets.add(
        _buildProfileButton(context),
      );
    }

    // الإجراءات المخصصة
    if (actions != null && actions!.isNotEmpty) {
      actionWidgets.addAll(actions!);
    }

    // زر إضافي إذا لم يكن هناك إجراءات
    if (actionWidgets.isEmpty && !showNotificationIcon && !showProfileIcon) {
      actionWidgets.add(
        Container(
          margin: const EdgeInsets.only(right: 8),
          child: IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.more_vert_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
            onPressed: () {
              _showMoreOptions(context);
            },
          ),
        ),
      );
    }

    return actionWidgets;
  }

  Widget _buildNotificationButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.notifications_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
            onPressed: onNotificationPressed ??
                () {
                  _showNotifications(context);
                },
          ),
          if (notificationCount != null && notificationCount! > 0)
            Positioned(
              right: 6,
              top: 6,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(
                  minWidth: 18,
                  minHeight: 18,
                ),
                child: Text(
                  notificationCount! > 9 ? '9+' : notificationCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildProfileButton(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: onProfilePressed ??
            () {
              _showProfileOptions(context);
            },
        child: CircleAvatar(
          radius: 18,
          backgroundColor: Colors.white.withOpacity(0.25),
          backgroundImage: profileImageUrl != null
              ? NetworkImage(profileImageUrl!)
              : null,
          child: profileImageUrl == null
              ? Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 20,
                )
              : null,
        ),
      ),
    );
  }

  double _getTitleFontSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    
    if (width > 600) {
      return 20; // للأجهزة الكبيرة
    } else if (width > 400) {
      return 18; // للأجهزة المتوسطة
    } else {
      return 16; // للأجهزة الصغيرة
    }
  }

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.search, color: Colors.indigo),
                title: const Text('بحث'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('بحث'),
                      backgroundColor: Colors.indigo,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.indigo),
                title: const Text('الإعدادات'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('الإعدادات'),
                      backgroundColor: Colors.indigo,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.help_outline, color: Colors.indigo),
                title: const Text('المساعدة'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('المساعدة'),
                      backgroundColor: Colors.indigo,
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  void _showNotifications(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'الإشعارات',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (notificationCount != null && notificationCount! > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          notificationCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Icon(Icons.info, color: Colors.white, size: 18),
                ),
                title: Text('مرحباً بك في التطبيق'),
                subtitle: Text('منذ 5 دقائق'),
              ),
              const ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.green,
                  child: Icon(Icons.check, color: Colors.white, size: 18),
                ),
                title: Text('تم تحديث المعلومات'),
                subtitle: Text('منذ ساعة'),
              ),
              const ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.warning, color: Colors.white, size: 18),
                ),
                title: Text('تذكير بالتحديث'),
                subtitle: Text('منذ يوم'),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _showProfileOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(20),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.indigo.shade100,
                      child: const Icon(
                        Icons.person,
                        size: 30,
                        color: Colors.indigo,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'زين محمد',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'zain@gmail.com',
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.edit, color: Colors.indigo),
                title: const Text('تعديل الملف الشخصي'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تعديل الملف الشخصي'),
                      backgroundColor: Colors.indigo,
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.lock, color: Colors.indigo),
                title: const Text('تغيير كلمة المرور'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تغيير كلمة المرور'),
                      backgroundColor: Colors.indigo,
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }
}