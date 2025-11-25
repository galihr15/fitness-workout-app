import 'package:flutter/material.dart';
import '../widgets/program_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final neon = const Color(0xFF9CFF3B);
  int selectedDayIndex = 24; // Start at day 25 (index 24)
  int selectedCategory = 0;
  int _currentImageIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isNotificationAnimating = false;

  final List<String> _dailyChallengeImages = [
    'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800',
    'https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=800',
    'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?w=800',
    'https://images.unsplash.com/photo-1605296867304-46d5465a13f1?w=800',
  ];

  final categories = [
    'All Type',
    'Chest',
    'Arms',
    'Cardio',
    'Legs',
    'Back',
    'Shoulders',
    'Core'
  ];

  @override
  void initState() {
    super.initState();
    _startImageSlider();

    // Initialize animation controller
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _startImageSlider() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _currentImageIndex =
              (_currentImageIndex + 1) % _dailyChallengeImages.length;
        });
        _startImageSlider();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070707),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12),
              child: _buildHeader(),
            ),
            const SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: _buildDailyChallenge(),
            ),
            const SizedBox(height: 16),
            _buildDaySelector(),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: _buildCategoryChips(),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: _buildProgramGrid(),
              ),
            ),
            const SizedBox(height: 8),
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        // Profile Avatar with Scale Animation
        AnimatedScale(
          duration: const Duration(milliseconds: 400),
          scale: 1.0,
          child: CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
                'https://cdn-icons-png.flaticon.com/512/9203/9203764.png'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Hello, Galih',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 2),
              Text('Today 25 Nov',
                  style: TextStyle(color: Colors.white54, fontSize: 12)),
            ],
          ),
        ),
        // Notification Icon with Rotation Animation
        GestureDetector(
          onTap: () {
            setState(() {
              _isNotificationAnimating = true;
            });
            _showNotifications(context);
            Future.delayed(const Duration(milliseconds: 500), () {
              if (mounted) {
                setState(() {
                  _isNotificationAnimating = false;
                });
              }
            });
          },
          child: AnimatedRotation(
            duration: const Duration(milliseconds: 500),
            turns: _isNotificationAnimating ? 0.25 : 0,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white10,
                shape: BoxShape.circle,
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(Icons.notifications_outlined,
                        color: Colors.white70),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: AnimatedScale(
                      duration: const Duration(milliseconds: 300),
                      scale: _isNotificationAnimating ? 0.8 : 1.0,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDailyChallenge() {
    return GestureDetector(
      onTap: () {
        // Tampilkan dialog info Daily Challenge
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: const Color(0xFF101010),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            title: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: neon,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.fitness_center,
                      color: Colors.black, size: 28),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Daily Challenge',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Complete your workout plan before 09:00 AM to maintain your streak!',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: neon.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: neon),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.local_fire_department, color: neon, size: 24),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Current Streak',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              '7 Days',
                              style: TextStyle(
                                color: neon,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Later',
                    style: TextStyle(color: Colors.white54)),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Starting Daily Challenge...'),
                      backgroundColor: neon,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: neon,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Start Now',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        );
      },
      child: AnimatedScale(
        duration: const Duration(milliseconds: 300),
        scale: 1.0,
        child: Container(
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            color: Colors.black,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Stack(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 800),
                  child: Positioned.fill(
                    key: ValueKey<int>(_currentImageIndex),
                    child: Image.network(
                      _dailyChallengeImages[_currentImageIndex],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: const Color(0xFF1a1a1a),
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        stops: const [0.0, 0.6],
                        colors: [
                          Colors.black.withOpacity(0.85),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  top: 0,
                  bottom: 0,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Daily\nChallenge',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Colors.black,
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Do your plan before 09:00 AM',
                        style: TextStyle(
                          color: Colors.white70,
                          shadows: [
                            Shadow(
                              color: Colors.black,
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                        child: Row(
                          children: [
                            AnimatedScale(
                              duration: const Duration(milliseconds: 1000),
                              scale: _currentImageIndex % 2 == 0 ? 1.3 : 1.0,
                              child: Icon(Icons.local_fire_department,
                                  color: neon, size: 18),
                            ),
                            const SizedBox(width: 6),
                            AnimatedOpacity(
                              duration: const Duration(milliseconds: 500),
                              opacity: _currentImageIndex % 2 == 0 ? 1.0 : 0.8,
                              child: Text(
                                '7 Day Streak',
                                style: TextStyle(
                                  color: neon,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Positioned(
                  right: 16,
                  bottom: 16,
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 400),
                    scale: 1.0,
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: neon.withOpacity(0.95),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: neon.withOpacity(0.4),
                            blurRadius: 8,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.black,
                        size: 28,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDaySelector() {
    final days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];

    final now = DateTime.now();
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;

    List<int> dates = List.generate(daysInMonth, (index) => index + 1);

    return Container(
      height: 80,
      width: double.infinity,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: dates.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final isSelected = index == selectedDayIndex;
          final date = DateTime(now.year, now.month, dates[index]);
          final dayOfWeek = days[date.weekday - 1];

          return GestureDetector(
            onTap: () => setState(() => selectedDayIndex = index),
            child: AnimatedScale(
              duration: const Duration(milliseconds: 300),
              scale: isSelected ? 1.1 : 1.0,
              child: Container(
                width: 52,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: isSelected ? neon : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: isSelected ? neon : Colors.white12),
                      ),
                      child: Center(
                        child: Text(
                          dayOfWeek,
                          style: TextStyle(
                            color: isSelected ? Colors.black : Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dates[index].toString(),
                      style: TextStyle(
                        color: isSelected ? neon : Colors.white54,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final selected = selectedCategory == index;
          return GestureDetector(
            onTap: () => setState(() => selectedCategory = index),
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 400),
              opacity: selected ? 1.0 : 0.8,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 300),
                scale: selected ? 1.05 : 1.0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: selected ? neon : const Color(0xFF101010),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: selected ? neon : Colors.white12),
                  ),
                  child: Text(categories[index],
                      style: TextStyle(
                          color: selected ? Colors.black : Colors.white70,
                          fontWeight: FontWeight.w600)),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProgramGrid() {
    final allPrograms = [
      {
        'title': 'Chest Program',
        'subtitle': 'Intermediate',
        'duration': '22 mins',
        'imageUrl':
            'https://images.pexels.com/photos/3838381/pexels-photo-3838381.jpeg?auto=compress&w=600',
        'category': 'Chest',
        'exercises': [
          {'name': 'Bench Press', 'sets': '4 x 12', 'rest': '90 sec'},
          {
            'name': 'Incline Dumbbell Press',
            'sets': '3 x 10',
            'rest': '60 sec'
          },
          {'name': 'Cable Flyes', 'sets': '3 x 15', 'rest': '45 sec'},
          {'name': 'Push-ups', 'sets': '3 x 20', 'rest': '30 sec'},
        ],
      },
      {
        'title': 'Arms Program',
        'subtitle': 'Intermediate',
        'duration': '18 mins',
        'imageUrl':
            'https://images.pexels.com/photos/1552242/pexels-photo-1552242.jpeg?auto=compress&w=600',
        'category': 'Arms',
        'exercises': [
          {'name': 'Barbell Curl', 'sets': '4 x 12', 'rest': '60 sec'},
          {'name': 'Tricep Dips', 'sets': '4 x 10', 'rest': '60 sec'},
          {'name': 'Hammer Curl', 'sets': '3 x 12', 'rest': '45 sec'},
          {'name': 'Overhead Extension', 'sets': '3 x 12', 'rest': '45 sec'},
        ],
      },
      {
        'title': 'Cardio Program',
        'subtitle': 'Beginner',
        'duration': '30 mins',
        'imageUrl':
            'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=600',
        'category': 'Cardio',
        'exercises': [
          {'name': 'Running', 'sets': '10 mins', 'rest': 'Steady pace'},
          {'name': 'Jump Rope', 'sets': '5 mins', 'rest': '1 min'},
          {'name': 'Burpees', 'sets': '3 x 15', 'rest': '60 sec'},
          {'name': 'Mountain Climbers', 'sets': '3 x 20', 'rest': '45 sec'},
        ],
      },
      {
        'title': 'Legs Program',
        'subtitle': 'Advanced',
        'duration': '25 mins',
        'imageUrl':
            'https://images.pexels.com/photos/2261482/pexels-photo-2261482.jpeg?auto=compress&w=600',
        'category': 'Legs',
        'exercises': [
          {'name': 'Squats', 'sets': '4 x 12', 'rest': '90 sec'},
          {'name': 'Leg Press', 'sets': '4 x 15', 'rest': '60 sec'},
          {'name': 'Lunges', 'sets': '3 x 12', 'rest': '60 sec'},
          {'name': 'Calf Raises', 'sets': '4 x 20', 'rest': '45 sec'},
        ],
      },
      {
        'title': 'Back Program',
        'subtitle': 'Intermediate',
        'duration': '20 mins',
        'imageUrl':
            'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?w=600',
        'category': 'Back',
        'exercises': [
          {'name': 'Pull-ups', 'sets': '4 x 10', 'rest': '90 sec'},
          {'name': 'Bent Over Row', 'sets': '4 x 12', 'rest': '60 sec'},
          {'name': 'Lat Pulldown', 'sets': '3 x 12', 'rest': '60 sec'},
          {'name': 'Deadlift', 'sets': '3 x 8', 'rest': '120 sec'},
        ],
      },
      {
        'title': 'Shoulders Program',
        'subtitle': 'Beginner',
        'duration': '15 mins',
        'imageUrl':
            'https://images.unsplash.com/photo-1515378791036-0648a3ef77b2?w=600',
        'category': 'Shoulders',
        'exercises': [
          {'name': 'Shoulder Press', 'sets': '4 x 12', 'rest': '60 sec'},
          {'name': 'Lateral Raises', 'sets': '3 x 15', 'rest': '45 sec'},
          {'name': 'Front Raises', 'sets': '3 x 12', 'rest': '45 sec'},
          {'name': 'Shrugs', 'sets': '3 x 15', 'rest': '30 sec'},
        ],
      },
      {
        'title': 'Core Program',
        'subtitle': 'Intermediate',
        'duration': '17 mins',
        'imageUrl':
            'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=600',
        'category': 'Core',
        'exercises': [
          {'name': 'Plank', 'sets': '3 x 60 sec', 'rest': '30 sec'},
          {'name': 'Russian Twist', 'sets': '3 x 20', 'rest': '45 sec'},
          {'name': 'Leg Raises', 'sets': '3 x 15', 'rest': '60 sec'},
          {'name': 'Bicycle Crunches', 'sets': '3 x 20', 'rest': '30 sec'},
        ],
      },
    ];

    List<Map<String, dynamic>> filteredPrograms = allPrograms;
    if (selectedCategory != 0) {
      final selected = categories[selectedCategory];
      filteredPrograms =
          allPrograms.where((p) => p['category'] == selected).toList();
    }

    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      itemCount: filteredPrograms.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.82,
      ),
      itemBuilder: (context, index) {
        final p = filteredPrograms[index];
        return GestureDetector(
          onTap: () {
            _showExerciseList(context, p);
          },
          child: AnimatedScale(
            duration: const Duration(milliseconds: 300),
            scale: 1.0,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                image: DecorationImage(
                  image: NetworkImage(p['imageUrl'] as String),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.9),
                    ],
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p['title'] as String,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      p['subtitle'] as String,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.access_time,
                            size: 14, color: Colors.white60),
                        const SizedBox(width: 4),
                        Text(
                          p['duration'] as String,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.white60,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void _showExerciseList(BuildContext context, Map<String, dynamic> program) {
    final exercises = program['exercises'] as List<Map<String, String>>;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => AnimatedSlide(
        duration: const Duration(milliseconds: 400),
        offset: const Offset(0, 0),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.75,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFF0F0F0F),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              AnimatedScale(
                duration: const Duration(milliseconds: 300),
                scale: 1.0,
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    AnimatedScale(
                      duration: const Duration(milliseconds: 300),
                      scale: 1.0,
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: NetworkImage(program['imageUrl'] as String),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            program['title'] as String,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Text(
                                program['subtitle'] as String,
                                style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Icon(Icons.access_time, size: 14, color: neon),
                              const SizedBox(width: 4),
                              Text(
                                program['duration'] as String,
                                style: TextStyle(
                                  color: neon,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Exercises',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  itemCount: exercises.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final exercise = exercises[index];
                    return AnimatedSlide(
                      duration: Duration(milliseconds: 200 + (index * 100)),
                      offset: const Offset(0, 0),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1a1a1a),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Row(
                          children: [
                            AnimatedScale(
                              duration: const Duration(milliseconds: 300),
                              scale: 1.0,
                              child: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: neon.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    '${index + 1}',
                                    style: TextStyle(
                                      color: neon,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    exercise['name']!,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(Icons.fitness_center,
                                          size: 14, color: Colors.white54),
                                      const SizedBox(width: 4),
                                      Text(
                                        exercise['sets']!,
                                        style: const TextStyle(
                                          color: Colors.white54,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Icon(Icons.timer,
                                          size: 14, color: Colors.white54),
                                      const SizedBox(width: 4),
                                      Text(
                                        exercise['rest']!,
                                        style: const TextStyle(
                                          color: Colors.white54,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            AnimatedScale(
                              duration: const Duration(milliseconds: 300),
                              scale: 1.0,
                              child: Icon(Icons.play_circle_outline,
                                  color: neon, size: 28),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 300),
                    scale: 1.0,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Starting ${program['title']}...'),
                            backgroundColor: neon,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: neon,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Start Workout',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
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

  void _showNotifications(BuildContext context) {
    final notifications = [
      {
        'title': 'Daily Challenge',
        'message': 'Complete your workout before 9:00 AM',
        'time': '5 min ago',
        'icon': Icons.fitness_center,
        'color': neon,
      },
      {
        'title': 'New Achievement',
        'message': 'You\'ve completed 7 day streak!',
        'time': '1 hour ago',
        'icon': Icons.emoji_events,
        'color': Colors.orange,
      },
      {
        'title': 'Workout Reminder',
        'message': 'Time for your legs workout',
        'time': '3 hours ago',
        'icon': Icons.alarm,
        'color': Colors.blue,
      },
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => AnimatedSlide(
        duration: const Duration(milliseconds: 400),
        offset: const Offset(0, 0),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.7,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFF0F0F0F),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              AnimatedScale(
                duration: const Duration(milliseconds: 300),
                scale: 1.0,
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Notifications',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content:
                                const Text('All notifications marked as read'),
                            backgroundColor: neon,
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: 1.0,
                        child: const Text(
                          'Mark all as read',
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: notifications.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(40.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(
                              Icons.notifications_off_outlined,
                              size: 64,
                              color: Colors.white24,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'Tidak ada notifikasi saat ini',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 20),
                        itemCount: notifications.length,
                        separatorBuilder: (_, __) => const Divider(
                          color: Colors.white12,
                          height: 1,
                        ),
                        itemBuilder: (context, index) {
                          final notif = notifications[index];
                          return AnimatedSlide(
                            duration:
                                Duration(milliseconds: 300 + (index * 100)),
                            offset: const Offset(0, 0),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 8,
                              ),
                              leading: AnimatedScale(
                                duration: const Duration(milliseconds: 300),
                                scale: 1.0,
                                child: Container(
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: (notif['color'] as Color)
                                        .withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    notif['icon'] as IconData,
                                    color: notif['color'] as Color,
                                  ),
                                ),
                              ),
                              title: Text(
                                notif['title'] as String,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 4),
                                  Text(
                                    notif['message'] as String,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notif['time'] as String,
                                    style: const TextStyle(
                                      color: Colors.white38,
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
      ),
    );
  }

  Widget _buildBottomNav() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Center(
        child: AnimatedScale(
          duration: const Duration(milliseconds: 500),
          scale: 1.0,
          child: Container(
            height: 64,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: const Color(0xFF0F0F0F),
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.6), blurRadius: 10)
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedScale(
                  duration: const Duration(milliseconds: 300),
                  scale: 1.0,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration:
                        BoxDecoration(color: neon, shape: BoxShape.circle),
                    child: const Icon(Icons.home, color: Colors.black),
                  ),
                ),
                const SizedBox(width: 40),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const ProfileScreen()),
                    );
                  },
                  child: AnimatedScale(
                    duration: const Duration(milliseconds: 300),
                    scale: 1.0,
                    child: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.person_outline,
                          color: Colors.white70),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  final Color neon = const Color(0xFF9CFF3B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070707),
      body: SafeArea(
        child: Column(
          children: [
            // Header dengan back button
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: AnimatedScale(
                      duration: const Duration(milliseconds: 300),
                      scale: 1.0,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child:
                            const Icon(Icons.arrow_back, color: Colors.white70),
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Profile',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 40), // Untuk balance layout
                ],
              ),
            ),

            // Content Profile
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  children: [
                    // Profile Card
                    AnimatedScale(
                      duration: const Duration(milliseconds: 500),
                      scale: 1.0,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF101010),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Column(
                          children: [
                            const CircleAvatar(
                              radius: 50,
                              backgroundImage: NetworkImage(
                                'https://cdn-icons-png.flaticon.com/512/9203/9203764.png',
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Galih Rahayu',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Fitness Enthusiast',
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: neon.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: neon),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.emoji_events,
                                      color: neon, size: 18),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Level 12',
                                    style: TextStyle(
                                      color: neon,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Simple Stats
                    const Text(
                      'Coming Soon...',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 16,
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
}
