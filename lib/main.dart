import 'package:flutter/material.dart';

void main() {
  runApp(const CarelyApp());
}

class CarelyApp extends StatelessWidget {
  const CarelyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF182A3A);
    const teal = Color(0xFF17A99B);

    return MaterialApp(
      title: 'Carely',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F9FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: teal,
          primary: teal,
          surface: Colors.white,
        ),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            color: ink,
            fontSize: 26,
            fontWeight: FontWeight.w800,
            height: 1.15,
          ),
          titleLarge: TextStyle(
            color: ink,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
          titleMedium: TextStyle(
            color: ink,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
          bodyMedium: TextStyle(color: Color(0xFF82909C), fontSize: 13),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class Doctor {
  const Doctor({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.reviews,
    required this.image,
    required this.fee,
    required this.available,
  });

  final String name;
  final String specialty;
  final String rating;
  final String reviews;
  final String image;
  final String fee;
  final String available;
}

const doctors = <Doctor>[
  Doctor(
    name: 'Dr. Emily Carter',
    specialty: 'Cardiologist',
    rating: '4.9',
    reviews: '120',
    image: 'assets/doctors/doctor_1.png',
    fee: '\$40',
    available: 'Today, 10:30 AM',
  ),
  Doctor(
    name: 'Dr. sarah Chen',
    specialty: 'Dentist',
    rating: '4.8',
    reviews: '98',
    image: 'assets/doctors/doctor_2.png',
    fee: '\$35',
    available: 'Today, 12:00 PM',
  ),
  Doctor(
    name: 'Dr. Michael Wilson',
    specialty: 'Dermatologist',
    rating: '4.9',
    reviews: '156',
    image: 'assets/doctors/doctor_3.png',
    fee: '\$50',
    available: 'Tomorrow, 9:00 AM',
  ),
  Doctor(
    name: 'Dr. James Miller',
    specialty: 'Neurologist',
    rating: '4.7',
    reviews: '84',
    image: 'assets/doctors/doctor_4.png',
    fee: '\$45',
    available: 'Today, 2:30 PM',
  ),
  Doctor(
    name: 'Dr. david Brown',
    specialty: 'Pediatrician',
    rating: '4.9',
    reviews: '132',
    image: 'assets/doctors/doctor_5.png',
    fee: '\$38',
    available: 'Tomorrow, 11:00 AM',
  ),
  Doctor(
    name: 'Dr. Daniel Kim',
    specialty: 'Orthopedist',
    rating: '4.8',
    reviews: '107',
    image: 'assets/doctors/doctor_6.png',
    fee: '\$42',
    available: 'Today, 4:00 PM',
  ),
];

const specialties = <_Specialty>[
  _Specialty(
    'Dentist',
    Icons.health_and_safety_outlined,
    Color(0xFFE9F4FF),
    Color(0xFF4F91D5),
  ),
  _Specialty(
    'Cardio',
    Icons.favorite_border,
    Color(0xFFFFEEEE),
    Color(0xFFE36F7A),
  ),
  _Specialty(
    'Brain',
    Icons.psychology_outlined,
    Color(0xFFF1EDFF),
    Color(0xFF8A71D4),
  ),
  _Specialty('Skin', Icons.spa_outlined, Color(0xFFFFF3E7), Color(0xFFD7974C)),
  _Specialty(
    'Kids',
    Icons.child_care_outlined,
    Color(0xFFE8F8F3),
    Color(0xFF47A98B),
  ),
];

class _Specialty {
  const _Specialty(this.name, this.icon, this.background, this.foreground);

  final String name;
  final IconData icon;
  final Color background;
  final Color foreground;
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _searchController = TextEditingController();
  final _favorites = <String>{};
  String? _selectedSpecialty;
  int _selectedTab = 0;
  bool _showAllDoctors = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Doctor> get _filteredDoctors {
    final query = _searchController.text.trim().toLowerCase();
    const specialtyMatches = {
      'Cardio': 'Cardiologist',
      'Brain': 'Neurologist',
      'Skin': 'Dermatologist',
      'Kids': 'Pediatrician',
    };
    final specialtyQuery =
        specialtyMatches[_selectedSpecialty] ?? _selectedSpecialty;
    return doctors.where((doctor) {
      final matchesSearch =
          query.isEmpty ||
          doctor.name.toLowerCase().contains(query) ||
          doctor.specialty.toLowerCase().contains(query);
      final matchesSpecialty =
          specialtyQuery == null ||
          doctor.specialty.toLowerCase().contains(specialtyQuery.toLowerCase());
      final matchesTab = _selectedTab != 2 || _favorites.contains(doctor.name);
      return matchesSearch && matchesSpecialty && matchesTab;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final appWidth = width > 520 ? 480.0 : width;

    return Scaffold(
      body: Center(
        child: SizedBox(
          width: appWidth,
          child: Column(
            children: [
              Expanded(
                child: SafeArea(
                  bottom: false,
                  child: _selectedTab == 3
                      ? _buildProfile()
                      : _buildDiscoveryPage(),
                ),
              ),
              _buildBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDiscoveryPage() {
    final isSaved = _selectedTab == 2;
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 26),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _buildTopBar(),
              const SizedBox(height: 27),
              Text(
                isSaved
                    ? 'Your saved doctors'
                    : 'Find your\nhealthcare partner',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 18),
              _buildSearchField(),
              if (!isSaved) ...[
                const SizedBox(height: 20),
                _buildAppointmentBanner(),
                const SizedBox(height: 25),
                _buildSectionHeader(
                  'Specialties',
                  'See all',
                  onSeeAll: () {
                    setState(() {
                      _selectedSpecialty = null;
                      _selectedTab = 1;
                    });
                  },
                ),
                const SizedBox(height: 14),
                _buildSpecialties(),
                const SizedBox(height: 27),
              ] else
                const SizedBox(height: 24),
              _buildSectionHeader(
                isSaved ? 'Saved doctors' : 'Top doctors',
                _showAllDoctors ? 'Show less' : 'See all',
                onSeeAll: () =>
                    setState(() => _showAllDoctors = !_showAllDoctors),
              ),
              const SizedBox(height: 14),
              _buildDoctorResults(),
              const SizedBox(height: 24),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFE4F6F3),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.location_on_rounded,
            color: Color(0xFF17A99B),
            size: 21,
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'YOUR LOCATION',
                style: TextStyle(
                  color: Colors.blueGrey.shade400,
                  fontSize: 9,
                  letterSpacing: 1,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              const Row(
                children: [
                  Text(
                    'San Francisco, CA',
                    style: TextStyle(
                      color: Color(0xFF263746),
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 3),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 17,
                    color: Color(0xFF536675),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF0E7),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(
            Icons.person_rounded,
            color: Color(0xFFDB8A60),
            size: 25,
          ),
        ),
      ],
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _searchController,
      onChanged: (_) => setState(() {}),
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search doctors, specialties...',
        hintStyle: const TextStyle(color: Color(0xFF9AA7B3), fontSize: 13),
        prefixIcon: const Icon(
          Icons.search_rounded,
          color: Color(0xFF70828F),
          size: 22,
        ),
        suffixIcon: Container(
          margin: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: const Color(0xFF17A99B),
            borderRadius: BorderRadius.circular(11),
          ),
          child: const Icon(Icons.tune_rounded, color: Colors.white, size: 19),
        ),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildAppointmentBanner() {
    return Container(
      height: 160,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF17A99B), Color(0xFF128E9C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -24,
            top: -34,
            child: Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: .12),
                  width: 25,
                ),
              ),
            ),
          ),
          Positioned(
            right: 24,
            bottom: 14,
            child: Icon(
              Icons.medical_services_rounded,
              size: 77,
              color: Colors.white.withValues(alpha: .2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 19, 20, 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'HEALTHCARE, MADE SIMPLE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      letterSpacing: .8,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 9),
                const Text(
                  'A healthier you\nstarts with one tap.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    height: 1.18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => setState(() => _selectedTab = 1),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Book appointment',
                          style: TextStyle(
                            color: Color(0xFF168F8B),
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Color(0xFF168F8B),
                          size: 13,
                        ),
                      ],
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

  Widget _buildSectionHeader(
    String title,
    String action, {
    required VoidCallback onSeeAll,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        TextButton(
          onPressed: onSeeAll,
          style: TextButton.styleFrom(
            foregroundColor: const Color(0xFF17A99B),
            padding: const EdgeInsets.symmetric(horizontal: 2),
            minimumSize: const Size(40, 30),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            action,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  Widget _buildSpecialties() {
    return SizedBox(
      height: 91,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: specialties.length,
        separatorBuilder: (_, _) => const SizedBox(width: 11),
        itemBuilder: (context, index) {
          final specialty = specialties[index];
          final selected = _selectedSpecialty == specialty.name;
          return InkWell(
            borderRadius: BorderRadius.circular(17),
            onTap: () => setState(() {
              _selectedSpecialty = selected ? null : specialty.name;
              _selectedTab = 1;
            }),
            child: Container(
              width: 73,
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: BoxDecoration(
                color: selected
                    ? specialty.background.withValues(alpha: .65)
                    : Colors.white,
                borderRadius: BorderRadius.circular(17),
                border: selected
                    ? Border.all(color: specialty.foreground, width: 1.2)
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(specialty.icon, size: 23, color: specialty.foreground),
                  const SizedBox(height: 6),
                  Text(
                    specialty.name,
                    style: const TextStyle(
                      color: Color(0xFF415260),
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDoctorResults() {
    final matches = _filteredDoctors;
    if (matches.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            const Icon(
              Icons.search_off_rounded,
              size: 34,
              color: Color(0xFF9AA7B3),
            ),
            const SizedBox(height: 8),
            Text(
              _selectedTab == 2
                  ? 'No saved doctors yet'
                  : 'No doctors match your search',
              style: const TextStyle(
                color: Color(0xFF536675),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Try another name or specialty.',
              style: TextStyle(color: Color(0xFF9AA7B3), fontSize: 12),
            ),
          ],
        ),
      );
    }

    if (_showAllDoctors || _selectedTab == 2 || _selectedTab == 1) {
      return Column(
        children: [
          for (final doctor in matches) ...[
            _DoctorListTile(
              doctor: doctor,
              isFavorite: _favorites.contains(doctor.name),
              onFavorite: () => _toggleFavorite(doctor),
              onBook: () => _showBookingConfirmation(doctor),
            ),
            const SizedBox(height: 11),
          ],
        ],
      );
    }

    return SizedBox(
      height: 221,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: matches.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final doctor = matches[index];
          return _DoctorCard(
            doctor: doctor,
            isFavorite: _favorites.contains(doctor.name),
            onFavorite: () => _toggleFavorite(doctor),
            onTap: () => _showBookingConfirmation(doctor),
          );
        },
      ),
    );
  }

  void _toggleFavorite(Doctor doctor) {
    setState(() {
      if (!_favorites.add(doctor.name)) {
        _favorites.remove(doctor.name);
      }
    });
  }

  void _showBookingConfirmation(Doctor doctor) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 8, 22, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(doctor.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 5),
            Text(
              '${doctor.specialty}  ·  ${doctor.rating} ★',
              style: const TextStyle(color: Color(0xFF71818D)),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                const Icon(
                  Icons.calendar_today_rounded,
                  size: 17,
                  color: Color(0xFF17A99B),
                ),
                const SizedBox(width: 8),
                Text(
                  'Next available: ${doctor.available}',
                  style: const TextStyle(
                    color: Color(0xFF334756),
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                Text(
                  doctor.fee,
                  style: const TextStyle(
                    color: Color(0xFF17A99B),
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF17A99B),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Confirm appointment'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    const items = [
      (Icons.home_rounded, 'Home'),
      (Icons.medical_services_outlined, 'Doctors'),
      (Icons.favorite_border_rounded, 'Saved'),
      (Icons.person_outline_rounded, 'Profile'),
    ];
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF25394A).withValues(alpha: .06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 9, 12, 7),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              for (var index = 0; index < items.length; index++)
                _NavItem(
                  icon: items[index].$1,
                  label: items[index].$2,
                  selected: _selectedTab == index,
                  onTap: () => setState(() {
                    _selectedTab = index;
                    _showAllDoctors = index == 1 || index == 2;
                    if (index == 0) _selectedSpecialty = null;
                  }),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfile() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 24),
      children: [
        _buildTopBar(),
        const SizedBox(height: 30),
        Text('My profile', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: Color(0xFFE4F6F3),
                child: Icon(
                  Icons.person_rounded,
                  size: 39,
                  color: Color(0xFF17A99B),
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Alex Morgan',
                style: TextStyle(
                  color: Color(0xFF182A3A),
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'alex.morgan@email.com',
                style: TextStyle(color: Color(0xFF82909C), fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        for (final item in const [
          (Icons.calendar_month_outlined, 'My appointments'),
          (Icons.notifications_none_rounded, 'Notifications'),
          (Icons.help_outline_rounded, 'Help & support'),
          (Icons.settings_outlined, 'Settings'),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(item.$1, color: const Color(0xFF17A99B)),
                title: Text(
                  item.$2,
                  style: const TextStyle(
                    color: Color(0xFF334756),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: Color(0xFF9AA7B3),
                ),
                onTap: () {},
              ),
            ),
          ),
      ],
    );
  }
}

class _DoctorCard extends StatelessWidget {
  const _DoctorCard({
    required this.doctor,
    required this.isFavorite,
    required this.onFavorite,
    required this.onTap,
  });

  final Doctor doctor;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(19),
      onTap: onTap,
      child: Container(
        width: 174,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(19),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(13),
                  child: Image.asset(
                    doctor.image,
                    width: double.infinity,
                    height: 113,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => _imagePlaceholder(),
                  ),
                ),
                Positioned(
                  right: 7,
                  top: 7,
                  child: _FavoriteButton(
                    selected: isFavorite,
                    onTap: onFavorite,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 9),
            Text(
              doctor.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFF253746),
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 3),
            Row(
              children: [
                Expanded(
                  child: Text(
                    doctor.specialty,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF87949F),
                      fontSize: 10,
                    ),
                  ),
                ),
                const Icon(
                  Icons.star_rounded,
                  color: Color(0xFFFFB648),
                  size: 14,
                ),
                const SizedBox(width: 2),
                Text(
                  doctor.rating,
                  style: const TextStyle(
                    color: Color(0xFF526371),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${doctor.fee}/visit',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF17A99B),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    '${doctor.reviews} reviews',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Color(0xFFA0AAB3),
                      fontSize: 9,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DoctorListTile extends StatelessWidget {
  const _DoctorListTile({
    required this.doctor,
    required this.isFavorite,
    required this.onFavorite,
    required this.onBook,
  });

  final Doctor doctor;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: Image.asset(
              doctor.image,
              width: 72,
              height: 78,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _imagePlaceholder(),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.name,
                  style: const TextStyle(
                    color: Color(0xFF253746),
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  doctor.specialty,
                  style: const TextStyle(
                    color: Color(0xFF82909C),
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: Color(0xFFFFB648),
                      size: 14,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '${doctor.rating} (${doctor.reviews})',
                      style: const TextStyle(
                        color: Color(0xFF63727E),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _FavoriteButton(selected: isFavorite, onTap: onFavorite),
              const SizedBox(height: 8),
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: onBook,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F7F4),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Book',
                    style: TextStyle(
                      color: Color(0xFF139C90),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.selected, required this.onTap});

  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: .94),
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(
            selected ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            color: selected ? const Color(0xFFE56D7C) : const Color(0xFF778794),
            size: 17,
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xFF17A99B) : const Color(0xFF9AA7B3);
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 21, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 9,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _imagePlaceholder() {
  return Container(
    color: const Color(0xFFE9F2F4),
    alignment: Alignment.center,
    child: const Icon(Icons.person_rounded, size: 34, color: Color(0xFF91A9B2)),
  );
}
