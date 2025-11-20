import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/config/theme/colors_manager.dart';

class NewsTabs extends StatefulWidget {
  final Function(String source) onTabSelected;

  const NewsTabs({super.key, required this.onTabSelected});

  @override
  State<NewsTabs> createState() => _NewsTabsState();
}

class _NewsTabsState extends State<NewsTabs>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<String> newsSources = [
    'ABC News',
    'Aftenposten',
    'ANSA.it',
    'Ary News',
    'Axios',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: newsSources.length, vsync: this);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging == false) {
        widget.onTabSelected(newsSources[_tabController.index]);
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorsManager.black,
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        indicatorColor: Colors.transparent, // 🔹 يشيل الخط الأزرق
        labelColor: ColorsManager.white,
        unselectedLabelColor: ColorsManager.grey,
        labelStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
        unselectedLabelStyle: GoogleFonts.inter(
          fontWeight: FontWeight.w400,
          fontSize: 16,
        ),
        labelPadding: const EdgeInsets.symmetric(horizontal: 16),
        tabs: newsSources.map((source) => Tab(text: source)).toList(),
      ),
    );
  }
}
