import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:groomglam/confiq/app_assets.dart';
import 'package:groomglam/repo/auth_provider.dart';
import 'package:groomglam/utils/pagination.dart';
import 'package:groomglam/utils/widgets/reccomended_details_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    // Future.microtask(() {
    //   ref.read(recommendedProvider.future);
    // });

    _scrollController.addListener(() async {
      final recommendedState = await ref.read(recommendedProvider.future);

      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !recommendedState.isLoading &&
          recommendedState.hasMore) {
        recommendedNotifier.loadMore();
      }
    });
  }

  Future<void> _refreshData() async {
    await ref.read(recommendedProvider.notifier).refresh();
    ref.invalidate(categoriesProvider);
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final recommendedState = ref.watch(recommendedProvider);
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // 🔹 Header
            SliverAppBar(
              pinned: true,
              automaticallyImplyLeading: false,
              expandedHeight: MediaQuery.of(context).size.height * 0.25,
              backgroundColor: Colors.transparent,
              flexibleSpace: FlexibleSpaceBar(background: _buildHeader()),
            ),

            // 🔹 Categories Section
            SliverToBoxAdapter(
              child: categoriesAsync.when(
                data: (data) {
                  final categories = data.data;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: CarouselSlider.builder(
                      itemCount: categories.length,
                      itemBuilder: (context, index, realIndex) {
                        final category = categories[index];
                        return _serviceItem(
                          category.categoryImage,
                          category.categoryName,
                        );
                      },
                      options: CarouselOptions(
                        height: 130,
                        autoPlay: false,
                        viewportFraction: 0.25,
                        enableInfiniteScroll: true,
                      ),
                    ),
                  );
                },
                loading:
                    () => SizedBox(
                      height: 150,
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.teal),
                      ),
                    ),
                error:
                    (err, stack) => Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        "Failed to load categories",
                        style: GoogleFonts.ubuntu(color: Colors.red),
                      ),
                    ),
              ),
            ),

            // 🔹 Recommended Title
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(
                  "Recommended",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

            // 🔹 Recommended Grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.70,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (index < recommendedState.items.length) {
                      final item = recommendedState.items[index];

                      final images =
                          (item.shopImg.isNotEmpty)
                              ? item.shopImg
                                  .split(",")
                                  .map((e) => e.trim())
                                  .toList()
                              : [];

                      final String imageUrl =
                          images.isNotEmpty
                              ? "http://65.2.140.93/${images.first}"
                              : AppAssets.saloonx;

                      return _recommendedCard(
                        image: imageUrl,
                        width: screenWidth * 0.45,
                        title: item.shopName.isNotEmpty ? item.shopName : "N/A",
                        subtitle: item.ownerName,
                        rating:
                            item.avgRating != null
                                ? item.avgRating.toString()
                                : "N/A",
                        phone: item.phoneNumber,
                        location: item.shopAddress,
                      );
                    } else if (recommendedState.hasMore) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.teal),
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                  childCount:
                      recommendedState.items.length +
                      (recommendedState.hasMore ? 1 : 0),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }

  // 🔹 Header
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF007A7A), Color(0xFF007A7A)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(36),
          bottomRight: Radius.circular(36),
        ),
      ),
      padding: const EdgeInsets.only(left: 24, right: 24, top: 40, bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Groom & Glam",
                style: GoogleFonts.ubuntu(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: Colors.black,
                    size: 25,
                  ),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.search, size: 25, color: Colors.black54),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Search services",
                      hintStyle: GoogleFonts.ubuntu(
                        color: Colors.black45,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Category Item
  Widget _serviceItem(String imageUrl, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 32,
          backgroundImage: NetworkImage('http://65.2.140.93/$imageUrl'),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.ubuntu(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  // 🔹 Recommended Card
  Widget _recommendedCard({
    required String image,
    required String title,
    required String subtitle,
    required String rating,
    required String phone,
    required String location,
    double width = 190,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => DetailsScreen(
                  image: image,
                  title: title,
                  subtitle: subtitle,
                  location: location,
                  phone: phone,
                ),
          ),
        );
      },
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 15,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
              child: Image.network(
                image,
                width: double.infinity,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    AppAssets.saloonx,
                    width: double.infinity,
                    height: 120,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title.isNotEmpty ? title : "N/A",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.ubuntu(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    if (subtitle.isEmpty && rating.isEmpty && phone.isEmpty)
                      Text(
                        "N/A",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.ubuntu(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                    if (subtitle.isNotEmpty ||
                        rating.isNotEmpty ||
                        phone.isNotEmpty) ...[
                      Text(
                        subtitle.isNotEmpty ? subtitle : "N/A",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.ubuntu(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                      Text(
                        rating.isNotEmpty ? rating : "N/A",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.ubuntu(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                      Text(
                        phone.isNotEmpty ? phone : "N/A",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.ubuntu(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
