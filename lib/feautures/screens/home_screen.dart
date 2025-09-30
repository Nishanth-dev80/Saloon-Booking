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

  int currentPage = 1;
  final int perPage = 10;

  Future<void> _refreshData() async {
    ref.invalidate(categoriesProvider);
    ref.invalidate(recommendedProvider);
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final recommendedState = ref.watch(recommendedProvider((1)));

    return Scaffold(
      backgroundColor: Colors.white,
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),

              // Categories
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: categoriesAsync.when(
                  data:
                      (categories) => CarouselSlider.builder(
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
                          viewportFraction: 0.25,
                        ),
                      ),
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

              // Recommended title
              const Padding(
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

              // Recommended grid
              recommendedState.when(
                loading:
                    () => SizedBox(
                      height: 300,
                      child: Center(
                        child: CircularProgressIndicator(color: Colors.teal),
                      ),
                    ),
                error:
                    (err, stack) => Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        "Failed to load recommended items",
                        style: GoogleFonts.ubuntu(color: Colors.red),
                      ),
                    ),
                data:
                    (recommended) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: PaginatedListView(
                        scrollController: _scrollController,
                        offset: currentPage,
                        perPage: perPage,
                        totalCount:
                            recommended.data.isEmpty
                                ? null
                                : recommended.data.length,
                        isHorizontal: false,
                        onPaginate: (nextPage) async {
                          ref.invalidate(recommendedProvider((nextPage!)));
                        },
                        itemView: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 15,
                                childAspectRatio: 0.7,
                              ),
                          itemCount: recommended.data.length,
                          itemBuilder: (context, index) {
                            final item = recommended.data[index];
                            return _recommendedCard(
                              image: AppAssets.saloonx,
                              width: MediaQuery.of(context).size.width * 0.45,
                              title:
                                  item.shopName.isNotEmpty
                                      ? item.shopName
                                      : "N/A",
                              subtitle: item.ownerName,
                              rating: item.email,
                              phone: item.phoneNumber,
                              location: '',
                            );
                          },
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
          style: GoogleFonts.ubuntu(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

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
              child: Image.asset(
                image,
                width: double.infinity,
                height: 120,
                fit: BoxFit.cover,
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
