import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fun Signup App',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: const SignupPage(),
    );
  }
}

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Avatar options and currently selected avatar
  final List<String> _avatars = ['😊', '🚀', '🦄', '😎', '🐱'];
  String _selectedAvatar = '😊';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Join Us Today for the Cash Money!'),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                'Create Your Account',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Name
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter your name';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Email
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email Address',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter your email';
                  if (!value.contains('@')) return 'Please enter a valid email';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Password
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please enter a password';
                  if (value.length < 6) return 'Password must be at least 6 characters';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Confirm password
              TextFormField(
                controller: _confirmPasswordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Please confirm your password';
                  if (value != _passwordController.text) return 'Passwords do not match';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Avatar picker
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Pick an avatar',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: _avatars.map((emoji) {
                  final selected = emoji == _selectedAvatar;
                  return ChoiceChip(
                    label: Text(
                      emoji,
                      style: const TextStyle(fontSize: 20),
                    ),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedAvatar = emoji),
                    selectedColor: Colors.purple.shade100,
                    backgroundColor: Colors.grey.shade200,
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              // Sign Up button
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => WelcomePage(
                          name: _nameController.text,
                          avatar: _selectedAvatar,
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                ),
                child: const Text('Sign Up', style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}

class WelcomePage extends StatefulWidget {
  final String? name;
  final String? avatar;
  const WelcomePage({super.key, this.name, this.avatar});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> with TickerProviderStateMixin {
  late final AnimationController _introController;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  late final AnimationController _confettiController;
  bool _showConfetti = true;

  @override
  void initState() {
    super.initState();
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnim = CurvedAnimation(parent: _introController, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _introController, curve: Curves.easeIn);
    _introController.forward();

    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    _confettiController.forward().whenComplete(() {
      setState(() => _showConfetti = false);
    });
  }

  @override
  void dispose() {
    _introController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome'),
        backgroundColor: Colors.purple,
      ),
      body: Stack(
        children: [
          // Confetti overlay
          if (_showConfetti) Positioned.fill(child: ConfettiOverlay(controller: _confettiController)),

          // Main content with fade+scale intro
          Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.avatar ?? '',
                      style: const TextStyle(fontSize: 64),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Welcome, ${widget.name ?? ''}!',
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ConfettiOverlay extends StatefulWidget {
  final Animation<double> controller;
  const ConfettiOverlay({super.key, required this.controller});

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay> {
  final Random _rand = Random();
  late final List<_Piece> _pieces;

  @override
  void initState() {
    super.initState();
    _pieces = List.generate(12, (i) {
      final emojiOptions = ['🎉', '✨', '🎈', '🥳', '💫', '🌟'];
      return _Piece(
        emoji: emojiOptions[i % emojiOptions.length],
        leftFactor: _rand.nextDouble(),
        speed: 0.6 + _rand.nextDouble() * 1.2,
        rotation: _rand.nextDouble() * pi * 2,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final height = constraints.maxHeight;
      final width = constraints.maxWidth;
      return AnimatedBuilder(
        animation: widget.controller,
        builder: (context, child) {
          final t = widget.controller.value;
          return Stack(
            children: _pieces.map((p) {
              final dy = (t * p.speed) * (height + 100) - 50; // move from slightly above to below
              final left = (p.leftFactor * (width - 24)).clamp(0.0, width - 24.0);
              final opacity = (1.0 - t * p.speed).clamp(0.0, 1.0);
              return Positioned(
                left: left,
                top: dy,
                child: Opacity(
                  opacity: opacity,
                  child: Transform.rotate(
                    angle: p.rotation * t,
                    child: Text(
                      p.emoji,
                      style: const TextStyle(fontSize: 28),
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        },
      );
    });
  }
}

class _Piece {
  final String emoji;
  final double leftFactor;
  final double speed;
  final double rotation;
  _Piece({required this.emoji, required this.leftFactor, required this.speed, required this.rotation});
}