import 'package:flutter/material.dart';

void main() {
  runApp(const ZodiacApp());
}

class ZodiacApp extends StatelessWidget {
  const ZodiacApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '12星座アプリ',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        brightness: Brightness.dark,
      ),
      home: const ZodiacHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ZodiacHomePage extends StatefulWidget {
  const ZodiacHomePage({Key? key}) : super(key: key);

  @override
  State<ZodiacHomePage> createState() => _ZodiacHomePageState();
}

class _ZodiacHomePageState extends State<ZodiacHomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F0C29),
              Color(0xFF302B63),
              Color(0xFF24243E),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.stars, color: Colors.amber, size: 32),
                    const SizedBox(width: 12),
                    Text(
                      '12星座',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
              TabBar(
                controller: _tabController,
                indicatorColor: Colors.amber,
                labelColor: Colors.amber,
                unselectedLabelColor: Colors.white70,
                tabs: const [
                  Tab(icon: Icon(Icons.grid_view), text: '星座一覧'),
                  Tab(icon: Icon(Icons.settings), text: '設定'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: const [
                    ZodiacListScreen(),
                    SettingsScreen(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Zodiac {
  final String japanName;
  final String furigana;
  final String latinName;
  final String dateRange;
  final String symbol;
  final int startMonth;
  final int startDay;
  final int endMonth;
  final int endDay;

  const Zodiac({
    required this.japanName,
    required this.furigana,
    required this.latinName,
    required this.dateRange,
    required this.symbol,
    required this.startMonth,
    required this.startDay,
    required this.endMonth,
    required this.endDay,
  });
}

class ZodiacData {
  static const List<Zodiac> zodiacs = [
    Zodiac(
      japanName: '牡羊座',
      furigana: 'おひつじざ',
      latinName: 'Aries',
      dateRange: '3/21 - 4/19',
      symbol: '♈',
      startMonth: 3,
      startDay: 21,
      endMonth: 4,
      endDay: 19,
    ),
    Zodiac(
      japanName: '牡牛座',
      furigana: 'おうしざ',
      latinName: 'Taurus',
      dateRange: '4/20 - 5/20',
      symbol: '♉',
      startMonth: 4,
      startDay: 20,
      endMonth: 5,
      endDay: 20,
    ),
    Zodiac(
      japanName: '双子座',
      furigana: 'ふたござ',
      latinName: 'Gemini',
      dateRange: '5/21 - 6/21',
      symbol: '♊',
      startMonth: 5,
      startDay: 21,
      endMonth: 6,
      endDay: 21,
    ),
    Zodiac(
      japanName: '蟹座',
      furigana: 'かにざ',
      latinName: 'Cancer',
      dateRange: '6/22 - 7/22',
      symbol: '♋',
      startMonth: 6,
      startDay: 22,
      endMonth: 7,
      endDay: 22,
    ),
    Zodiac(
      japanName: '獅子座',
      furigana: 'ししざ',
      latinName: 'Leo',
      dateRange: '7/23 - 8/22',
      symbol: '♌',
      startMonth: 7,
      startDay: 23,
      endMonth: 8,
      endDay: 22,
    ),
    Zodiac(
      japanName: '乙女座',
      furigana: 'おとめざ',
      latinName: 'Virgo',
      dateRange: '8/23 - 9/22',
      symbol: '♍',
      startMonth: 8,
      startDay: 23,
      endMonth: 9,
      endDay: 22,
    ),
    Zodiac(
      japanName: '天秤座',
      furigana: 'てんびんざ',
      latinName: 'Libra',
      dateRange: '9/23 - 10/23',
      symbol: '♎',
      startMonth: 9,
      startDay: 23,
      endMonth: 10,
      endDay: 23,
    ),
    Zodiac(
      japanName: '蠍座',
      furigana: 'さそりざ',
      latinName: 'Scorpio',
      dateRange: '10/24 - 11/21',
      symbol: '♏',
      startMonth: 10,
      startDay: 24,
      endMonth: 11,
      endDay: 21,
    ),
    Zodiac(
      japanName: '射手座',
      furigana: 'いてざ',
      latinName: 'Sagittarius',
      dateRange: '11/22 - 12/21',
      symbol: '♐',
      startMonth: 11,
      startDay: 22,
      endMonth: 12,
      endDay: 21,
    ),
    Zodiac(
      japanName: '山羊座',
      furigana: 'やぎざ',
      latinName: 'Capricorn',
      dateRange: '12/22 - 1/19',
      symbol: '♑',
      startMonth: 12,
      startDay: 22,
      endMonth: 1,
      endDay: 19,
    ),
    Zodiac(
      japanName: '水瓶座',
      furigana: 'みずがめざ',
      latinName: 'Aquarius',
      dateRange: '1/20 - 2/18',
      symbol: '♒',
      startMonth: 1,
      startDay: 20,
      endMonth: 2,
      endDay: 18,
    ),
    Zodiac(
      japanName: '魚座',
      furigana: 'うおざ',
      latinName: 'Pisces',
      dateRange: '2/19 - 3/20',
      symbol: '♓',
      startMonth: 2,
      startDay: 19,
      endMonth: 3,
      endDay: 20,
    ),
  ];

  static Zodiac? getZodiacByDate(int month, int day) {
    for (var zodiac in zodiacs) {
      if (zodiac.startMonth == zodiac.endMonth) {
        if (month == zodiac.startMonth &&
            day >= zodiac.startDay &&
            day <= zodiac.endDay) {
          return zodiac;
        }
      } else {
        if ((month == zodiac.startMonth && day >= zodiac.startDay) ||
            (month == zodiac.endMonth && day <= zodiac.endDay)) {
          return zodiac;
        }
      }
    }
    return null;
  }
}

class ZodiacListScreen extends StatelessWidget {
  const ZodiacListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: ZodiacData.zodiacs.length,
        itemBuilder: (context, index) {
          return ZodiacCard(zodiac: ZodiacData.zodiacs[index]);
        },
      ),
    );
  }
}

class ZodiacCard extends StatelessWidget {
  final Zodiac zodiac;

  const ZodiacCard({Key? key, required this.zodiac}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.deepPurple.withOpacity(0.3),
            Colors.indigo.withOpacity(0.3),
          ],
        ),
        border: Border.all(
          color: Colors.amber.withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.3),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              zodiac.symbol,
              style: const TextStyle(
                fontSize: 42,
                color: Colors.amber,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              zodiac.furigana,
              style: TextStyle(
                fontSize: 10,
                color: Colors.white.withOpacity(0.6),
                letterSpacing: 0.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              zodiac.japanName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 3),
            Text(
              zodiac.latinName,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withOpacity(0.7),
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.amber.withOpacity(0.5),
                ),
              ),
              child: Text(
                zodiac.dateRange,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.amber,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  DateTime? _selectedDate;
  Zodiac? _resultZodiac;

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Colors.amber,
              onPrimary: Colors.black,
              surface: Color(0xFF302B63),
              onSurface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _resultZodiac = ZodiacData.getZodiacByDate(
          picked.month,
          picked.day,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          const Icon(
            Icons.cake,
            size: 80,
            color: Colors.amber,
          ),
          const SizedBox(height: 20),
          const Text(
            '誕生日から星座を確認',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () => _selectDate(context),
            icon: const Icon(Icons.calendar_today),
            label: Text(
              _selectedDate == null
                  ? '誕生日を選択'
                  : '${_selectedDate!.year}年${_selectedDate!.month}月${_selectedDate!.day}日',
              style: const TextStyle(fontSize: 18),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          const SizedBox(height: 40),
          if (_resultZodiac != null) ...[
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.deepPurple.withOpacity(0.4),
                    Colors.indigo.withOpacity(0.4),
                  ],
                ),
                border: Border.all(
                  color: Colors.amber,
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'あなたの星座は',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _resultZodiac!.symbol,
                    style: const TextStyle(
                      fontSize: 72,
                      color: Colors.amber,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _resultZodiac!.furigana,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withOpacity(0.6),
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _resultZodiac!.japanName,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _resultZodiac!.latinName,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white.withOpacity(0.8),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.amber,
                      ),
                    ),
                    child: Text(
                      _resultZodiac!.dateRange,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) => const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.deepPurple.withOpacity(0.2),
              border: Border.all(
                color: Colors.deepPurple.withOpacity(0.5),
              ),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.info_outline,
                  color: Colors.amber,
                  size: 32,
                ),
                const SizedBox(height: 12),
                Text(
                  '12星座について',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '星座は誕生日の太陽の位置によって決まります。\n古代から占星術として親しまれてきました。',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}