import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const NethraApp());
}

class NethraApp extends StatelessWidget {
  const NethraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nethra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A140F),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      ),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const FallingLeavesBackground(),
          SingleChildScrollView(
            child: Column(
              children: [
                const Navbar(),
                const HeroSection(),
                const FeaturesSection(),
                const SizedBox(height: 100),
                Text(
                  '© 2024 Nethra Smart Farming',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.3), fontSize: 12),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF4C7B53).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.eco, color: Color(0xFF4C7B53), size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                'Nethra',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          OutlinedButton.icon(
            onPressed: () => _showComingSoon(context),
            icon: const Icon(Icons.cloud_outlined, size: 18, color: Color(0xFF4C7B53)),
            label: const Text('Get Started', style: TextStyle(color: Colors.white)),
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            ),
          ),
        ],
      ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF4C7B53).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: const Color(0xFF4C7B53).withValues(alpha: 0.3)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome, color: Color(0xFF4C7B53), size: 14),
                SizedBox(width: 8),
                Text(
                  'Smart Agriculture Platform',
                  style: TextStyle(color: Color(0xFF4C7B53), fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: GoogleFonts.playfairDisplay(
                fontSize: 52,
                fontWeight: FontWeight.bold,
                height: 1.1,
                color: Colors.white,
              ),
              children: const [
                TextSpan(text: 'Grow Smarter,\n'),
                TextSpan(text: 'Harvest ', style: TextStyle(color: Color(0xFFC5A059))),
                TextSpan(text: 'Better', style: TextStyle(color: Color(0xFF4C7B53))),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'The vision of smart farming',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white.withValues(alpha: 0.5),
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () => _showComingSoon(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4C7B53),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 18),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Start Predicting', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Text(
            'Powered by Intelligence',
            style: GoogleFonts.playfairDisplay(
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Everything you need to make data-driven decisions for your farm.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.5), height: 1.5),
          ),
          const SizedBox(height: 50),
          GridView.count(
            crossAxisCount: MediaQuery.of(context).size.width > 600 ? 2 : 1,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 20,
            crossAxisSpacing: 20,
            childAspectRatio: 1.3,
            children: const [
              FeatureCard(
                icon: Icons.eco_outlined,
                title: 'Yield Prediction',
                tag: 'AI Powered',
                tagColor: Color(0xFF4C7B53),
                description: 'AI-powered crop yield forecasting using soil data, weather patterns, and historical records.',
              ),
              FeatureCard(
                icon: Icons.center_focus_weak,
                title: 'Disease Detection',
                tag: 'Image AI',
                tagColor: Color(0xFFC5A059),
                description: 'Upload photos of your crops and get instant disease diagnosis with treatment recommendations.',
              ),
              FeatureCard(
                icon: Icons.trending_up,
                title: 'Mandi Prices',
                tag: 'Live Data',
                tagColor: Colors.blueAccent,
                description: 'Real-time commodity prices from mandis across India. Compare rates and track trends.',
              ),
              FeatureCard(
                icon: Icons.add,
                title: 'More Features',
                tag: 'Coming Soon',
                tagColor: Colors.grey,
                description: 'Soil health monitoring, irrigation planning, weather alerts, and more features launching soon.',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String tag;
  final Color tagColor;
  final String description;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.tag,
    required this.tagColor,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showComingSoon(context),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF131E19),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: tagColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: tagColor, size: 22),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: tagColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: tagColor.withValues(alpha: 0.3)),
                  ),
                  child: Text(
                    tag,
                    style: TextStyle(color: tagColor, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                height: 1.4,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text('Explore', style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13)),
                const SizedBox(width: 4),
                Icon(Icons.arrow_forward, color: Colors.white.withValues(alpha: 0.8), size: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class FallingLeavesBackground extends StatefulWidget {
  const FallingLeavesBackground({super.key});

  @override
  State<FallingLeavesBackground> createState() => _FallingLeavesBackgroundState();
}

class _FallingLeavesBackgroundState extends State<FallingLeavesBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Leaf> _leaves = [];
  final Random _random = Random();
  Size? _size;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 16),
    )..repeat();

    for (int i = 0; i < 35; i++) {
      _leaves.add(Leaf(_random));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _size = Size(constraints.maxWidth, constraints.maxHeight);
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            for (var leaf in _leaves) {
              leaf.update(_size!);
            }
            return CustomPaint(
              painter: LeavesPainter(_leaves, _size!),
              size: Size.infinite,
            );
          },
        );
      },
    );
  }
}

class Leaf {
  late double x;
  late double y;
  late double size;
  late double speed;
  late double angle;
  late double swing;
  late double swingSpeed;
  final Random random;

  Leaf(this.random) {
    x = random.nextDouble() * 1000;
    y = random.nextDouble() * 1000;
    size = random.nextDouble() * 15 + 10;
    speed = random.nextDouble() * 1.5 + 0.5;
    angle = random.nextDouble() * pi * 2;
    swing = random.nextDouble() * 40 + 20;
    swingSpeed = random.nextDouble() * 0.002 + 0.001;
  }

  void reset(Size screenSize) {
    x = random.nextDouble() * screenSize.width;
    y = -50;
    size = random.nextDouble() * 15 + 10;
    speed = random.nextDouble() * 1.5 + 0.5;
    angle = random.nextDouble() * pi * 2;
    swing = random.nextDouble() * 40 + 20;
    swingSpeed = random.nextDouble() * 0.002 + 0.001;
  }

  void update(Size screenSize) {
    y += speed;
    angle += 0.01;
    if (y > screenSize.height + 50) {
      reset(screenSize);
    }
  }
}

class LeavesPainter extends CustomPainter {
  final List<Leaf> leaves;
  final Size screenSize;
  LeavesPainter(this.leaves, this.screenSize);

  @override
  void paint(Canvas canvas, Size size) {
    final leafPaint = Paint()
      ..color = const Color(0xFF4C7B53).withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    // Draw subtle rain streaks
    final streakPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.03)
      ..strokeWidth = 1;
    for (int i = 0; i < 40; i++) {
      double rx = (i * (size.width / 40));
      double ry = (i * 73.0) % size.height;
      canvas.drawLine(Offset(rx, ry), Offset(rx - 4, ry + 15), streakPaint);
    }

    for (var leaf in leaves) {
      canvas.save();
      double xOffset = sin(DateTime.now().millisecondsSinceEpoch * leaf.swingSpeed) * leaf.swing;
      canvas.translate((leaf.x + xOffset) % size.width, leaf.y);
      canvas.rotate(leaf.angle);
      
      final path = Path();
      path.moveTo(0, -leaf.size / 2);
      path.quadraticBezierTo(leaf.size / 1.5, 0, 0, leaf.size / 2);
      path.quadraticBezierTo(-leaf.size / 1.5, 0, 0, -leaf.size / 2);
      
      canvas.drawPath(path, leafPaint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

void _showComingSoon(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: const Text('Feature coming soon to Nethra!'),
      backgroundColor: const Color(0xFF4C7B53),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  );
}
