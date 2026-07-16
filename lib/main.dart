import 'package:flutter/material.dart';
import 'foul_model.dart';

void main() {
  runApp(const LacrosseCodeApp());
}

class LacrosseCodeApp extends StatelessWidget {
  const LacrosseCodeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lacrosse Code',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D1B2A),
        primaryColor: const Color(0xFFF4B942),
      ),
      home: const AuthGateScreen(),
    );
  }
}

// ─── 1. CORE AUTHENTICATION ROUTER (WITH PERSISTENT DEV MODE) ───
class AuthGateScreen extends StatefulWidget {
  const AuthGateScreen({super.key});

  @override
  State<AuthGateScreen> createState() => _AuthGateScreenState();
}

class _AuthGateScreenState extends State<AuthGateScreen> {
  // Static state tracking to preserve login across screen pops
  static String _currentScreen = "login"; 
  static String _userEmail = "";
  
  // Single global set to keep starred rules consistent across all dashboard instances
  static final Set<String> _globalFavorites = {};

  final TextEditingController _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _emailController.text = _userEmail;
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentScreen) {
      case "login":
        return buildLoginScreen();
      case "register":
        return buildRegisterScreen();
      case "paywall":
        return buildPaywallScreen();
      case "app":
        return LacrosseCategoryHubScreen(
          favoritedFoulIds: _globalFavorites,
          onSignOut: () {
            setState(() {
              _userEmail = "";
              _currentScreen = "login";
            });
          },
        );
      default:
        return buildLoginScreen();
    }
  }

  Widget buildLoginScreen() {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            color: const Color(0xFF16283D),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Welcome Back", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFFF4B942))),
                  const SizedBox(height: 4),
                  const Text("Sign in to your Lacrosse Code account.", style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 24),
                  const Text("EMAIL", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      hintText: "you@example.com",
                      filled: true,
                      fillColor: const Color(0xFF0D1B2A),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text("PASSWORD", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "••••••••",
                      filled: true,
                      fillColor: const Color(0xFF0D1B2A),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF4B942),
                      foregroundColor: const Color(0xFF0D1B2A),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () {
                      final inputEmail = _emailController.text.trim().toLowerCase();
                      setState(() {
                        _userEmail = inputEmail.isEmpty ? "parent@lax.com" : inputEmail;
                        
                        // DEVELOPER MODE BYPASS TRIGGER
                        if (_userEmail == "austin@laxcode.com" || _userEmail == "developer") {
                          _currentScreen = "app"; // Skip paywall directly
                        } else {
                          _currentScreen = "paywall"; // Regular user flow
                        }
                      });
                    },
                    child: const Text("Sign In", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: () => setState(() => _currentScreen = "register"),
                      child: const Text("No account? Create one", style: TextStyle(color: Color(0xFFF4B942), decoration: TextDecoration.underline)),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildRegisterScreen() {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            color: const Color(0xFF16283D),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Create Account", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFFF4B942))),
                  const SizedBox(height: 4),
                  const Text("Join Lacrosse Code and understand every call.", style: TextStyle(color: Colors.grey, fontSize: 14)),
                  const SizedBox(height: 24),
                  const Text("FULL NAME", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  TextField(
                    decoration: InputDecoration(
                      hintText: "Jane Smith",
                      filled: true,
                      fillColor: const Color(0xFF0D1B2A),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text("EMAIL ADDRESS", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  TextField(
                    decoration: InputDecoration(
                      hintText: "you@example.com",
                      filled: true,
                      fillColor: const Color(0xFF0D1B2A),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text("PASSWORD", style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Min. 6 characters",
                      filled: true,
                      fillColor: const Color(0xFF0D1B2A),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF4B942),
                      foregroundColor: const Color(0xFF0D1B2A),
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                    onPressed: () => setState(() => _currentScreen = "paywall"),
                    child: const Text("Create Account", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: () => setState(() => _currentScreen = "login"),
                      child: const Text("Already have an account? Sign in", style: TextStyle(color: Color(0xFFF4B942), decoration: TextDecoration.underline)),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildPaywallScreen() {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text(
          "CHOOSE YOUR ACCESS",
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select a plan to unlock premium officiating insights and interactive rule databases.",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 24),
            _buildPremiumTierCard(
              title: "1 YEAR ALL-ACCESS PASS",
              price: "\$25.00/yr",
              subtitle: "Complete access to all Boys, Girls, Youth, High School, and NCAA modules.",
              isBestValue: true,
              onTap: () => _handlePurchaseComplete("All-Access Master"),
            ),
            const SizedBox(height: 28),
            const Text(
              "DISCIPLINE PACKS (ALL AGES)",
              style: TextStyle(color: Color(0xFFF4B942), fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1.1),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStandardTierCard(
                    title: "BOYS PASS",
                    price: "\$18.00/yr",
                    subtitle: "Youth, HS, & NCAA Mechanics",
                    icon: Icons.male,
                    onTap: () => _handlePurchaseComplete("Boys"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStandardTierCard(
                    title: "GIRLS PASS",
                    price: "\$18.00/yr",
                    subtitle: "Youth, HS, & NCAA Mechanics",
                    icon: Icons.female,
                    onTap: () => _handlePurchaseComplete("Girls"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text(
              "INDIVIDUAL AGE SUB-TIERS",
              style: TextStyle(color: Color(0xFFF4B942), fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 1.1),
            ),
            const SizedBox(height: 12),
            _buildALaCarteRow("Youth Boys Pass", "\$8.00/yr", "Youth Girls Pass", "\$8.00/yr"),
            const SizedBox(height: 10),
            _buildALaCarteRow("HS Boys Pass", "\$8.00/yr", "HS Girls Pass", "\$8.00/yr"),
            const SizedBox(height: 10),
            _buildALaCarteRow("College Boys (NCAA)", "\$12.00/yr", "College Girls (NCAA)", "\$12.00/yr"),
          ],
        ),
      ),
    );
  }

  void _handlePurchaseComplete(String tierName) {
    setState(() {
      _currentScreen = "app";
    });
  }

  Widget _buildPremiumTierCard({
    required String title,
    required String price,
    required String subtitle,
    required bool isBestValue,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF1E3A8A), Color(0xFF3B82F6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFF4B942), width: 2),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFF4B942), borderRadius: BorderRadius.circular(4)),
                  child: const Text("★ BEST VALUE", style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w900, fontSize: 10)),
                ),
                Text(price, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
              ],
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
            const SizedBox(height: 6),
            Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildStandardTierCard({
    required String title,
    required String price,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
        ),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: const Color(0xFFF4B942), size: 24),
                Text(price, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 11)),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildALaCarteRow(String leftTitle, String leftPrice, String rightTitle, String rightPrice) {
    return Row(
      children: [
        Expanded(child: _buildMiniRowItem(leftTitle, leftPrice)),
        const SizedBox(width: 10),
        Expanded(child: _buildMiniRowItem(rightTitle, rightPrice)),
      ],
    );
  }

  Widget _buildMiniRowItem(String title, String price) {
    return GestureDetector(
      onTap: () => _handlePurchaseComplete(title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title, 
                maxLines: 1, 
                overflow: TextOverflow.ellipsis, 
                style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500)
              ),
            ),
            Text(price, style: const TextStyle(color: Color(0xFFF4B942), fontSize: 12, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// ─── 3. CATEGORY HUB SCREEN (WITH FAVORITES PASS-THROUGH) ───
class LacrosseCategoryHubScreen extends StatelessWidget {
  final VoidCallback onSignOut;
  final Set<String> favoritedFoulIds;

  const LacrosseCategoryHubScreen({
    super.key, 
    required this.onSignOut,
    required this.favoritedFoulIds,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text(
          "LACROSSE CODE",
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.2),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.book_rounded, color: Color(0xFFF4B942)),
            tooltip: 'View Dictionary & Saved Rules',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LacrosseGlossaryScreen(favoritedFoulIds: favoritedFoulIds),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.white70),
            onPressed: () {
              onSignOut(); 
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const AuthGateScreen()),
                (Route<dynamic> route) => false,
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Select Discipline",
              style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  _buildCategoryCard(
                    context,
                    title: "BOYS RULES",
                    subtitle: "Youth, High School, & Men's Mechanics",
                    icon: Icons.male,
                    gradientColors: [const Color(0xFF1E40AF), const Color(0xFF3B82F6)],
                    onTap: () => _navigateToAgeSelection(context, "Boys"),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    context,
                    title: "GIRLS RULES",
                    subtitle: "Youth, High School, & Women's Mechanics",
                    icon: Icons.female,
                    gradientColors: [const Color(0xFF9D174D), const Color(0xFFEC4899)],
                    onTap: () => _navigateToAgeSelection(context, "Girls"),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    context,
                    title: "COLLEGE / CLUB",
                    subtitle: "NCAA & Elite Tier Variances",
                    icon: Icons.gavel,
                    gradientColors: [const Color(0xFF065F46), const Color(0xFF10B981)],
                    onTap: () => _navigateToAgeSelection(context, "College"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToAgeSelection(BuildContext context, String genderCategory) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LacrosseAgeSelectionScreen(genderCategory: genderCategory, favoritedFoulIds: favoritedFoulIds),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Color> gradientColors,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            Icon(icon, size: 50, color: Colors.white24),
          ],
        ),
      ),
    );
  }
}

// ─── 4. SUB-CATEGORY AGE SELECTION SCREEN ───
class LacrosseAgeSelectionScreen extends StatelessWidget {
  final String genderCategory;
  final Set<String> favoritedFoulIds;

  const LacrosseAgeSelectionScreen({
    super.key, 
    required this.genderCategory,
    required this.favoritedFoulIds,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> ageBrackets = genderCategory == "College" 
        ? ["Men's NCAA", "Women's NCAA", "MCLA / Club"]
        : ["Youth", "High School", "College"];

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: Text(
          "$genderCategory Levels".toUpperCase(),
          style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.1),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white70, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select age rules framework for $genderCategory:",
              style: const TextStyle(color: Colors.white70, fontSize: 15, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: ageBrackets.length,
                itemBuilder: (context, index) {
                  final age = ageBrackets[index];
                  
                  String desc = "Standard Rule Framework";
                  IconData leadIcon = Icons.shield_rounded;
                  if (age == "Youth") {
                    desc = "6U to 14U Youth Group Adjustments";
                    leadIcon = Icons.child_care_rounded;
                  } else if (age == "High School") {
                    desc = "NFHS Varsity & JV Safety Rules";
                    leadIcon = Icons.school_rounded;
                  } else if (age.contains("NCAA") || age == "College") {
                    desc = "Elite Collegiate Timing & Shot Clock";
                    leadIcon = Icons.gavel_rounded;
                  }

                  return Card(
                    color: const Color(0xFF1E293B),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      leading: Icon(leadIcon, color: const Color(0xFFF4B942), size: 28),
                      title: Text(
                        age,
                        style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(desc, style: const TextStyle(color: Colors.white60, fontSize: 13)),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFFF4B942), size: 16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MainOfficiatingDashboard(
                              gender: genderCategory == "College" ? (age.contains("Women") ? "Girls" : "Boys") : genderCategory,
                              ageGroup: age,
                              favoritedFoulIds: favoritedFoulIds,
                            ),
                          ),
                        );
                      },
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
}

// ─── 5. THE 4-TAB OFFICIATING DASHBOARD FRAME WITH LIVE FILTER SEARCH ───
class MainOfficiatingDashboard extends StatefulWidget {
  final String gender;
  final String ageGroup;
  final Set<String> favoritedFoulIds;

  const MainOfficiatingDashboard({
    super.key,
    required this.gender,
    required this.ageGroup,
    required this.favoritedFoulIds,
  });

  @override
  State<MainOfficiatingDashboard> createState() => _MainOfficiatingDashboardState();
}

class _MainOfficiatingDashboardState extends State<MainOfficiatingDashboard> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Foul> _getFilteredFouls({required bool getPersonal}) {
    final masterList = getPersonal ? personalFouls : technicalFouls;
    final isBoysTarget = widget.gender == "Boys" || widget.gender == "College";
    final isGirlsTarget = widget.gender == "Girls";
    
    return masterList.where((foul) {
      if (isBoysTarget && !foul.applicableToBoys) return false;
      if (isGirlsTarget && !foul.applicableToGirls) return false;

      if (widget.ageGroup == "Youth" && !foul.isYouth) return false;
      if (widget.ageGroup == "High School" && !foul.isHighSchool) return false;
      if (widget.ageGroup == "College" && !foul.isCollege) return false;
      if (widget.ageGroup.contains("NCAA") && !foul.isCollege) return false;

      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final matchName = foul.name.toLowerCase().contains(query);
        final matchDesc = foul.description.toLowerCase().contains(query);
        if (!matchName && !matchDesc) return false;
      }

      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredPersonal = _getFilteredFouls(getPersonal: true);
    final filteredTechnical = _getFilteredFouls(getPersonal: false);

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: const Color(0xFF0F172A),
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${widget.gender} - ${widget.ageGroup}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
              ),
              const Text(
                "Official Rules Engine",
                style: TextStyle(fontSize: 12, color: Colors.white60),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF1E293B),
          actions: [
            if (_searchQuery.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.clear_rounded),
                onPressed: () {
                  setState(() {
                    _searchController.clear();
                    _searchQuery = "";
                  });
                },
              )
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(104),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6.0),
                  child: SizedBox(
                    height: 42,
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) {
                        setState(() {
                          _searchQuery = val;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: "Search calls, keys or penalties...",
                        hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
                        prefixIcon: const Icon(Icons.search_rounded, color: Colors.white38, size: 18),
                        filled: true,
                        fillColor: const Color(0xFF0D1B2A),
                        contentPadding: EdgeInsets.zero,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),
                const TabBar(
                  isScrollable: true,
                  indicatorColor: Color(0xFFF4B942),
                  labelColor: Color(0xFFF4B942),
                  unselectedLabelColor: Colors.white60,
                  tabs: [
                    Tab(icon: Icon(Icons.warning_amber_rounded), text: "PERSONAL"),
                    Tab(icon: Icon(Icons.gavel), text: "TECHNICAL"),
                    Tab(icon: Icon(Icons.accessibility_new), text: "SIGNALS"),
                    Tab(icon: Icon(Icons.compare_arrows), text: "DIFFERENCES"),
                  ],
                ),
              ],
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildFoulTabList(filteredPersonal),
            _buildFoulTabList(filteredTechnical),
            _buildSignalsGrid(),
            _buildVarianceList(),
          ],
        ),
      ),
    );
  }

  Widget _buildFoulTabList(List<Foul> fouls) {
    if (fouls.isEmpty) {
      return const Center(
        child: Text("No matching calls found for this filter.", style: TextStyle(color: Colors.white60)),
      );
    }

    return ListView.builder(
      itemCount: fouls.length,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        final foul = fouls[index];
        final isFavorited = widget.favoritedFoulIds.contains(foul.id);

        return Card(
          color: const Color(0xFF1E293B),
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ExpansionTile(
            iconColor: const Color(0xFFF4B942),
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    foul.name,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
                IconButton(
                  icon: Icon(
                    isFavorited ? Icons.star_rounded : Icons.star_border_rounded,
                    color: isFavorited ? const Color(0xFFF4B942) : Colors.white30,
                    size: 24,
                  ),
                  onPressed: () {
                    setState(() {
                      if (isFavorited) {
                        widget.favoritedFoulIds.remove(foul.id);
                      } else {
                        widget.favoritedFoulIds.add(foul.id);
                      }
                    });
                  },
                ),
              ],
            ),
            subtitle: Text(
              foul.penalty,
              style: const TextStyle(color: Color(0xFFF4B942), fontSize: 13, fontWeight: FontWeight.w500),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                key: ValueKey(foul.id),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("RULE BOOK DEFINITION:", style: TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(foul.description, style: const TextStyle(color: Colors.white, fontSize: 14)),
                    const SizedBox(height: 14),
                    const Text("PARENT & COACH SUMMARY:", style: TextStyle(color: Color(0xFF3B82F6), fontSize: 11, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(foul.parentNote, style: const TextStyle(color: Colors.white70, fontSize: 14, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 14),
                    const Text("WHY WASN'T IT CALLED?", style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(foul.whyNotCalled, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }

  Widget _buildSignalsGrid() {
    final displaySignals = _searchQuery.isEmpty 
        ? officialSignals 
        : officialSignals.where((s) => s.title.toLowerCase().contains(_searchQuery.toLowerCase()) || s.description.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

    if (displaySignals.isEmpty) {
      return const Center(child: Text("No matching referee signals found.", style: TextStyle(color: Colors.white60)));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.82,
      ),
      itemCount: displaySignals.length,
      itemBuilder: (context, index) {
        final signal = displaySignals[index];
        return GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: const Color(0xFF1E293B),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (context) {
                return Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(2)),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Text(signal.visualIcon, style: const TextStyle(fontSize: 36)),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "SIGNAL #${signal.number}".toUpperCase(),
                                  style: const TextStyle(color: Color(0xFFF4B942), fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.1),
                                ),
                                Text(
                                  signal.title,
                                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Divider(color: Colors.white10, height: 28),
                      const Text(
                        "WHEN & HOW IT IS EXECUTED:",
                        style: TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        signal.description,
                        style: const TextStyle(color: Color(0xFFEDEDED), fontSize: 15, height: 1.4),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.accessibility_new_rounded, color: Colors.blueAccent, size: 16),
                          const SizedBox(width: 6),
                          Text(
                            "Stance Mechanic: ${signal.stanceType.replaceAll('_', ' ')}",
                            style: const TextStyle(color: Colors.white60, fontSize: 12, fontStyle: FontStyle.italic),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                );
              },
            );
          },
          child: Card(
            color: const Color(0xFF1E293B),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: const BorderSide(color: Colors.white10, width: 1),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D1B2A),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        "#${signal.number}",
                        style: const TextStyle(color: Color(0xFFF4B942), fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Text(signal.visualIcon, style: const TextStyle(fontSize: 34)),
                  const SizedBox(height: 8),
                  Text(
                    signal.title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Text(
                      signal.description,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white60, fontSize: 11, height: 1.3),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Tap to expand •",
                    style: TextStyle(color: Colors.blueAccent, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildVarianceList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: lacrosseVariancesDatabase.length,
      itemBuilder: (context, index) {
        final variance = lacrosseVariancesDatabase[index];
        return Card(
          color: const Color(0xFF1E293B),
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  variance.category.toUpperCase(),
                  style: const TextStyle(color: Color(0xFFF4B942), fontWeight: FontWeight.w900, fontSize: 16),
                ),
                const Divider(color: Colors.white10, height: 16),
                _buildVarianceRow("YOUTH", variance.youthRule, const Color(0x26FFC107)),
                const SizedBox(height: 8),
                _buildVarianceRow("HIGH SCHOOL", variance.highSchoolRule, const Color(0x262196F3)),
                const SizedBox(height: 8),
                _buildVarianceRow("COLLEGE / CLUB", variance.collegeRule, const Color(0x264CAF50)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildVarianceRow(String level, String ruleText, Color labelBg) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 95,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(color: labelBg, borderRadius: BorderRadius.circular(4)),
          child: Text(
            level,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            ruleText,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ),
      ],
    );
  }
}

// ─── 6. INTERACTIVE TERMINOLOGY GLOSSARY & SAVED BOOKMARKS VIEW ───
class LacrosseGlossaryScreen extends StatefulWidget {
  final Set<String> favoritedFoulIds;

  const LacrosseGlossaryScreen({super.key, required this.favoritedFoulIds});

  @override
  State<LacrosseGlossaryScreen> createState() => _LacrosseGlossaryScreenState();
}

class _LacrosseGlossaryScreenState extends State<LacrosseGlossaryScreen> {
  final TextEditingController _glossarySearchController = TextEditingController();
  String _glossaryQuery = "";
  int _activePanelTab = 0; // 0 = Lingo Dictionary, 1 = Starred Rules Bookmarks

  @override
  void dispose() {
    _glossarySearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredTerms = glossaryTerms.where((item) {
      if (_glossaryQuery.isEmpty) return true;
      final query = _glossaryQuery.toLowerCase();
      return item.term.toLowerCase().contains(query) || item.def.toLowerCase().contains(query);
    }).toList();

    final allMasterFouls = [...personalFouls, ...technicalFouls];
    
    // Dynamically query only what has been favorited using the shared pointer reference pass
    final filteredBookmarkedFouls = allMasterFouls.where((foul) {
      if (!widget.favoritedFoulIds.contains(foul.id)) return false;
      if (_glossaryQuery.isNotEmpty) {
        return foul.name.toLowerCase().contains(_glossaryQuery.toLowerCase());
      }
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text(
          "FIELD UTILITY HUB",
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.1),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white70, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: _buildSegmentButton(
                    title: "LINGO DICTIONARY",
                    isActive: _activePanelTab == 0,
                    onTap: () => setState(() => _activePanelTab = 0),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildSegmentButton(
                    title: "STARRED RULES",
                    isActive: _activePanelTab == 1,
                    onTap: () => setState(() => _activePanelTab = 1),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: SizedBox(
              height: 44,
              child: TextField(
                controller: _glossarySearchController,
                onChanged: (val) {
                  setState(() {
                    _glossaryQuery = val;
                  });
                },
                decoration: InputDecoration(
                  hintText: _activePanelTab == 0 
                      ? "Search field lingo (e.g., Crease, X, Ride)..." 
                      : "Search your pinned rules database...",
                  hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
                  prefixIcon: const Icon(Icons.search_rounded, color: Color(0xFFF4B942), size: 18),
                  suffixIcon: _glossaryQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear_rounded, size: 18, color: Colors.white54),
                          onPressed: () {
                            setState(() {
                              _glossarySearchController.clear();
                              _glossaryQuery = "";
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  contentPadding: EdgeInsets.zero,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: _activePanelTab == 0
                ? _buildDictionaryView(filteredTerms)
                : _buildBookmarkedRulesView(filteredBookmarkedFouls),
          ),
        ],
      ),
    );
  }

  Widget _buildSegmentButton({required String title, required bool isActive, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFF4B942) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.white10, width: 1),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? const Color(0xFF0F172A) : Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  Widget _buildDictionaryView(List<GlossaryTerm> terms) {
    if (terms.isEmpty) {
      return const Center(child: Text("No dictionary items match your search.", style: TextStyle(color: Colors.white54)));
    }
    return ListView.builder(
      itemCount: terms.length,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemBuilder: (context, index) {
        final item = terms[index];
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white10, width: 1),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFFF4B942), shape: BoxShape.circle)),
                    const SizedBox(width: 10),
                    Text(item.term, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold)),
                  ],
                ),
                const Padding(padding: EdgeInsets.symmetric(vertical: 8.0), child: Divider(color: Colors.white10, height: 1)),
                Text(item.def, style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.4)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBookmarkedRulesView(List<Foul> fouls) {
    if (fouls.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text(
            "Your saved list is empty.\nStar rules from the main panel to pin them here.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white54, height: 1.4),
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: fouls.length,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemBuilder: (context, index) {
        final foul = fouls[index];
        return Card(
          color: const Color(0xFF1E293B),
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ExpansionTile(
            iconColor: const Color(0xFFF4B942),
            leading: const Icon(Icons.star_rounded, color: Color(0xFFF4B942), size: 20),
            title: Text(
              foul.name,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text(
              foul.penalty,
              style: const TextStyle(color: Color(0xFFF4B942), fontSize: 12, fontWeight: FontWeight.w500),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("RULE BOOK DEFINITION:", style: TextStyle(color: Colors.white54, fontSize: 11, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(foul.description, style: const TextStyle(color: Colors.white, fontSize: 13)),
                    const SizedBox(height: 12),
                    const Text("PARENT SUMMARY:", style: TextStyle(color: Color(0xFF3B82F6), fontSize: 11, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(foul.parentNote, style: const TextStyle(color: Colors.white70, fontSize: 13, fontStyle: FontStyle.italic)),
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}