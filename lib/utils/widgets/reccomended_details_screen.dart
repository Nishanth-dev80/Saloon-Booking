import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:groomglam/feautures/models/shop_image_model.dart';
import 'package:groomglam/repo/auth_provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

final shopimgProvider = FutureProvider.autoDispose<ShopImageModel>((ref) async {
  return await AuthRepo.shopimgRepo();
});

class DetailsScreen extends ConsumerStatefulWidget {
  final String image;
  final String title;
  final String subtitle;
  final String location;
  final String phone;

  const DetailsScreen({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.location,
    required this.phone,
  });

  @override
  ConsumerState<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends ConsumerState<DetailsScreen> {
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    final shopImgAsync = ref.watch(shopimgProvider);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            minimumSize: const Size.fromHeight(50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {},
          child: Text(
            "Book Appointment",
            style: GoogleFonts.ubuntu(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            shopImgAsync.when(
              data: (shopImageModel) {
                final images =
                    shopImageModel.data
                        .expand((e) => e.shopImages)
                        .map((img) {
                          return img;
                        })
                        .toList()
                        .cast<String>();
                print(images); 
                return _buildCarousel(
                  images.isEmpty ? ["assets/images/saloony.jpg"] : images,
                );
              },
              loading:
                  () => SizedBox(
                    height: 300,
                    child: const Center(child: CircularProgressIndicator()),
                  ),
              error: (_, __) => _buildCarousel(["assets/images/saloony.jpg"]),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.title,
                          style: GoogleFonts.ubuntu(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.share, color: Colors.teal),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.favorite_border,
                          color: Colors.teal,
                        ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 18,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          widget.location,
                          style: GoogleFonts.ubuntu(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.phone, size: 16, color: Colors.teal[700]),
                      const SizedBox(width: 6),
                      Text(
                        widget.phone,
                        style: GoogleFonts.ubuntu(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  const TabBar(
                    labelColor: Colors.teal,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.teal,
                    tabs: [
                      Tab(text: "Services"),
                      Tab(text: "Reviews"),
                      Tab(text: "Details"),
                    ],
                  ),
                  SizedBox(
                    height: 400,
                    child: TabBarView(
                      children: [_servicesTab(), _reviewsTab(), _detailsTab()],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCarousel(List<String> images) {
    return SizedBox(
      height: 300,
      child: Stack(
        children: [
          CarouselSlider.builder(
            itemCount: images.length,
            itemBuilder: (context, index, realIndex) {
              final imageUrl = images[index];
              return imageUrl.startsWith("http")
                  ? Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) {
                      print('Failed to load image: $imageUrl, error: $error');
                      return Image.asset(
                        'assets/images/saloony.jpg',
                        fit: BoxFit.cover,
                      );
                    },
                  )
                  : Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  );
            },
            options: CarouselOptions(
              height: 300,
              viewportFraction: 1,
              enableInfiniteScroll: true,
              autoPlay: true,
              onPageChanged: (index, reason) {
                setState(() => activeIndex = index);
              },
            ),
          ),
          Container(height: 300, color: Colors.black.withOpacity(0.3)),
          Positioned(
            top: 40,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Colors.grey[100],
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedSmoothIndicator(
                activeIndex: activeIndex,
                count: images.length,
                effect: const ExpandingDotsEffect(
                  dotHeight: 8,
                  dotWidth: 8,
                  activeDotColor: Colors.white,
                  dotColor: Colors.white54,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Services Tab
  static Widget _servicesTab() {
    final services = [
      {
        "name": "Haircut",
        "desc": "Classic style haircut by experts",
        "price": "₹500",
        "time": "30m",
      },
      {
        "name": "Facial",
        "desc": "Glowing skin facial treatment",
        "price": "₹800",
        "time": "40m",
      },
      {
        "name": "Manicure",
        "desc": "Hand & nail care package",
        "price": "₹400",
        "time": "25m",
      },
      {
        "name": "Massage",
        "desc": "Relaxing full body massage",
        "price": "₹1200",
        "time": "60m",
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.white,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search services...",
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 18,
                    horizontal: 20,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Popular Services",
                  style: GoogleFonts.ubuntu(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Flexible(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: services.length,
                itemBuilder: (context, index) {
                  final service = services[index];
                  return Card(
                    color: Colors.white,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Checkbox(value: false, onChanged: (_) {}),
                      title: Text(
                        service["name"]!,
                        style: GoogleFonts.ubuntu(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        service["desc"]!,
                        style: GoogleFonts.ubuntu(color: Colors.black),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            service["price"]!,
                            style: GoogleFonts.ubuntu(
                              fontWeight: FontWeight.bold,
                              color: Colors.teal,
                            ),
                          ),
                          Text(
                            service["time"]!,
                            style: GoogleFonts.ubuntu(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reviews Tab
  static Widget _reviewsTab() {
    final reviews = [
      {
        "name": "Virat A.",
        "date": "May 10, 2025",
        "rating": 4.5,
        "comment":
            "Amazing service! The staff was very friendly and professional.",
      },
      {
        "name": "Chiraq S.",
        "date": "May 8, 2025",
        "rating": 4.0,
        "comment": "Good experience. Clean place and quick service.",
      },
      {
        "name": "Ragu R.",
        "date": "May 5, 2025",
        "rating": 5.0,
        "comment": "Loved the service, highly recommended!",
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Customer Reviews",
            style: GoogleFonts.ubuntu(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Text(
                    "4.5",
                    style: GoogleFonts.ubuntu(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: List.generate(
                      5,
                      (index) => Icon(
                        index < 4 ? Icons.star : Icons.star_half,
                        color: Colors.amber,
                      ),
                    ),
                  ),
                  Text("9 Reviews", style: GoogleFonts.ubuntu(fontSize: 14)),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [
                    _ratingBar(5, 3),
                    _ratingBar(4, 6),
                    _ratingBar(3, 0),
                    _ratingBar(2, 0),
                    _ratingBar(1, 0),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Flexible(
            child: ListView.builder(
              itemCount: reviews.length,
              itemBuilder: (context, index) {
                final review = reviews[index];
                return Card(
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              review["name"].toString(),
                              style: GoogleFonts.ubuntu(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.star,
                                  size: 16,
                                  color: Colors.amber,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  review["rating"].toString(),
                                  style: GoogleFonts.ubuntu(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          review["date"].toString(),
                          style: GoogleFonts.ubuntu(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          review["comment"].toString(),
                          style: GoogleFonts.ubuntu(fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  static Widget _ratingBar(int stars, int count) {
    return Row(
      children: [
        Text("★ $stars"),
        const SizedBox(width: 6),
        Expanded(
          child: LinearProgressIndicator(
            value: count / 6,
            backgroundColor: Colors.grey[200],
            color: Colors.teal,
            minHeight: 6,
          ),
        ),
        const SizedBox(width: 6),
        Text("$count"),
      ],
    );
  }

  static Widget _detailsTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Description",
            style: GoogleFonts.ubuntu(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Groom & Glam offers premium grooming and salon services. "
            "Our experienced professionals ensure the best customer experience "
            "with high-quality products and personalized care.",
            style: GoogleFonts.ubuntu(fontSize: 14, color: Colors.black87),
          ),
          const SizedBox(height: 20),
          Text(
            "Location",
            style: GoogleFonts.ubuntu(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 200,
              width: double.infinity,
              child: GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: LatLng(11.0168, 76.9558),
                  zoom: 14,
                ),
                markers: {
                  const Marker(
                    markerId: MarkerId("salonLocation"),
                    position: LatLng(11.0168, 76.9558),
                    infoWindow: InfoWindow(title: "Groom & Glam Salon"),
                  ),
                },
                zoomControlsEnabled: false,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _infoCard(
            "Address",
            Icons.location_on,
            "123, Main Street, Anna Nagar, Chennai, Tamil Nadu, 600040",
          ),
          _infoCard(
            "Contact Information",
            Icons.phone,
            "+91 12345 67890\n\n📧 glowbeauty@salon.com",
          ),
          _hoursCard(),
          _socialCard(),
          _amenitiesCard(),
        ],
      ),
    );
  }

  static Widget _infoCard(String title, IconData icon, String content) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.ubuntu(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: Colors.teal),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(content, style: GoogleFonts.ubuntu(fontSize: 14)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _hoursCard() {
    final hours = {
      "Monday": "9:00 AM - 8:00 PM",
      "Tuesday": "9:00 AM - 8:00 PM",
      "Wednesday": "9:00 AM - 8:00 PM",
      "Thursday": "9:00 AM - 8:00 PM",
      "Friday": "9:00 AM - 8:00 PM",
      "Saturday": "9:00 AM - 8:00 PM",
      "Sunday": "10:00 AM - 6:00 PM",
    };

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Operating Hours",
              style: GoogleFonts.ubuntu(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            ...hours.entries.map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.key, style: GoogleFonts.ubuntu(fontSize: 14)),
                    Text(
                      e.value,
                      style: GoogleFonts.ubuntu(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _socialCard() {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Social Media",
              style: GoogleFonts.ubuntu(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Icon(Icons.facebook, color: Colors.blue, size: 30),
                SizedBox(width: 16),
                Icon(Icons.camera_alt, color: Colors.pink, size: 30),
                SizedBox(width: 16),
                Icon(Icons.video_library, color: Colors.red, size: 30),
                SizedBox(width: 16),
                Icon(Icons.language, color: Colors.teal, size: 30),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget _amenitiesCard() {
    final amenities = [
      {"icon": Icons.wifi, "label": "Wi-Fi"},
      {"icon": Icons.local_parking, "label": "Parking Space"},
      {"icon": Icons.credit_card, "label": "Credit Card Accepted"},
      {"icon": Icons.spa, "label": "Spa Facilities"},
    ];

    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Venue Amenities",
              style: GoogleFonts.ubuntu(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            ...amenities.map(
              (a) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    Icon(a["icon"] as IconData, color: Colors.teal),
                    const SizedBox(width: 10),
                    Text(
                      a["label"] as String,
                      style: GoogleFonts.ubuntu(fontSize: 14),
                    ),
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
