import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app/config/theme/colors_manager.dart';
import 'package:news_app/home/drawer.dart';
import 'package:news_app/newslist/news_list_widget.dart';

// ✅ الإضافات الضرورية
import 'package:news_app/services/api_manger.dart';
import 'package:news_app/services/source_response/source_response.dart';
import 'package:news_app/services/source_response/source.dart';

class NewsScreen extends StatefulWidget {
  final String categoryName;
  const NewsScreen({super.key, required this.categoryName});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen>
    with SingleTickerProviderStateMixin {
  late Future<SourceResponse> _sourcesFuture;
  TabController? _tabController;
  List<Source> _sourcesList = [];

  // 💡 متغير جديد لحفظ المصادر مؤقتاً
  SourceResponse? sourcesResponse;

  @override
  void initState() {
    super.initState();
    _sourcesFuture = ApiManager.getSources(widget.categoryName);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  void _initializeTabController(List<Source> sources) {
    if (_tabController == null && sources.isNotEmpty) {
      _sourcesList = sources;
      _tabController = TabController(length: sources.length, vsync: this);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isControllerReady = _tabController != null;

    return Scaffold(
      backgroundColor: ColorsManager.black,
      drawer: const AppDrawer(),
      appBar: AppBar(
        backgroundColor: ColorsManager.black,
        centerTitle: true,
        title: Text(
          widget.categoryName,
          style: GoogleFonts.inter(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color: ColorsManager.white,
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),

        // 🧱 FutureBuilder لجلب الـ Tabs
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: FutureBuilder<SourceResponse>(
            future: _sourcesFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                    child: LinearProgressIndicator(color: ColorsManager.white));
              }

              if (snapshot.hasError || snapshot.data?.status != 'ok') {
                String errorMessage =
                    snapshot.data?.message ?? snapshot.error.toString();

                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      'API Failed: $errorMessage',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(color: Colors.red, fontSize: 18),
                    ),
                  ),
                );
              }

              final sources = snapshot.data!.sources ?? [];

              _initializeTabController(sources);

              if (isControllerReady) {
                return TabBar(
                  controller: _tabController,
                  isScrollable: true,
                  indicatorColor: ColorsManager.white,
                  labelColor: ColorsManager.white,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  tabAlignment: TabAlignment.start,
                  labelPadding: const EdgeInsets.symmetric(horizontal: 12),
                  tabs: sources
                      .map((source) => Tab(text: source.name ?? 'Unknown'))
                      .toList(),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ),
      ),

      // 🧱 عرض محتوى الـ Tabs
     // 🧱 عرض محتوى الـ Tabs
body: !isControllerReady
    ? const Center(
        child: CircularProgressIndicator(color: ColorsManager.white))
    : TabBarView(
        controller: _tabController,
        children: _sourcesList.map((source) {
          return NewsListWidget(sourceId: source.id ?? '');
        }).toList(),
      ),

    );
  }
}
