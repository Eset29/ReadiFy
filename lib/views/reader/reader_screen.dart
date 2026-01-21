import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../services/reading_progress_service.dart';
import '../../widgets/reading_settings.dart';

class ReaderScreen extends StatefulWidget {
  final Book book;
  final ReadingProgressService progressService;

  const ReaderScreen({
    required this.book,
    required this.progressService,
    Key? key,
  }) : super(key: key);

  @override
  _ReaderScreenState createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  double _fontSize = 16;
  bool _isDarkMode = false;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final lastPage = await widget.progressService.getLastPage(
      1,
      widget.book.id,
    ); // Kullanıcı ID'si geçici
    setState(() {
      _currentPage = lastPage ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.book.title),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                builder:
                    (context) => ReadingSettings(
                      fontSize: _fontSize,
                      isDarkMode: _isDarkMode,
                      onFontSizeChanged: (value) {
                        setState(() {
                          _fontSize = value;
                        });
                      },
                      onDarkModeChanged: (value) {
                        setState(() {
                          _isDarkMode = value;
                        });
                      },
                    ),
              );
            },
          ),
        ],
      ),
      body: Container(
        color: _isDarkMode ? Colors.grey[900] : Colors.white,
        child: Center(
          child: Text(
            'Sayfa $_currentPage',
            style: TextStyle(
              fontSize: _fontSize,
              color: _isDarkMode ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _currentPage++;
          });
          widget.progressService.saveProgress(1, widget.book.id, _currentPage);
        },
        child: Icon(Icons.arrow_forward),
      ),
    );
  }
}
