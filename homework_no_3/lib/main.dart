import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const GradeCalculatorApp());
}

class GradeCalculatorApp extends StatelessWidget {
  const GradeCalculatorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grade Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const GradeCalculatorScreen(),
    );
  }
}

class GradeCalculatorScreen extends StatefulWidget {
  const GradeCalculatorScreen({Key? key}) : super(key: key);

  @override
  State<GradeCalculatorScreen> createState() => _GradeCalculatorScreenState();
}

class _GradeCalculatorScreenState extends State<GradeCalculatorScreen> {
  final TextEditingController _participationController = TextEditingController(text: '100');
  final TextEditingController _presentationController = TextEditingController(text: '100');
  final TextEditingController _midterm1Controller = TextEditingController(text: '100');
  final TextEditingController _midterm2Controller = TextEditingController(text: '100');
  final TextEditingController _finalProjectController = TextEditingController(text: '100');

  List<TextEditingController> _homeworkControllers = [];
  double? _finalGrade;

  void _addHomework() {
    if (_homeworkControllers.length < 4) {
      setState(() {
        _homeworkControllers.add(TextEditingController(text: '100'));
      });
    }
  }

  void _removeHomework(int index) {
    setState(() {
      _homeworkControllers[index].dispose();
      _homeworkControllers.removeAt(index);
      // Recalculate if we had a final grade displayed
      if (_finalGrade != null) {
        _calculateGrade();
      }
    });
  }

  void _resetHomework() {
    setState(() {
      for (var controller in _homeworkControllers) {
        controller.dispose();
      }
      _homeworkControllers.clear();
      // Recalculate if we had a final grade displayed
      if (_finalGrade != null) {
        _calculateGrade();
      }
    });
  }

  double _parseGrade(String text) {
    if (text.isEmpty) return 0;
    final value = double.tryParse(text);
    if (value == null || value < 0 || value > 100) {
      return 0;
    }
    return value;
  }

  void _calculateGrade() {
    try {
      final participation = _parseGrade(_participationController.text);
      final presentation = _parseGrade(_presentationController.text);
      final midterm1 = _parseGrade(_midterm1Controller.text);
      final midterm2 = _parseGrade(_midterm2Controller.text);
      final finalProject = _parseGrade(_finalProjectController.text);

      double homeworkAverage = 0;
      if (_homeworkControllers.isNotEmpty) {
        final homeworkSum = _homeworkControllers.fold<double>(
          0,
              (sum, controller) => sum + _parseGrade(controller.text),
        );
        homeworkAverage = homeworkSum / _homeworkControllers.length;
      }

      final grade = (participation * 0.10) +
          (homeworkAverage * 0.20) +
          (presentation * 0.10) +
          (midterm1 * 0.10) +
          (midterm2 * 0.20) +
          (finalProject * 0.30);

      setState(() {
        _finalGrade = grade;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error calculating grade: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _participationController.dispose();
    _presentationController.dispose();
    _midterm1Controller.dispose();
    _midterm2Controller.dispose();
    _finalProjectController.dispose();
    for (var controller in _homeworkControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildGradeCard(
                      'Participation & Attendance',
                      '10%',
                      _participationController,
                      CupertinoIcons.person_crop_circle_badge_checkmark,
                      Colors.red.shade800,
                    ),
                    const SizedBox(height: 16),
                    _buildHomeworkSection(),
                    const SizedBox(height: 16),
                    _buildGradeCard(
                      'Group Presentation',
                      '10%',
                      _presentationController,
                      CupertinoIcons.person_3_fill,
                      Colors.amber.shade400,
                    ),
                    const SizedBox(height: 16),
                    _buildGradeCard(
                      'Midterm Exam 1',
                      '10%',
                      _midterm1Controller,
                      CupertinoIcons.doc_text_fill,
                      Colors.blueGrey.shade800,
                    ),
                    const SizedBox(height: 16),
                    _buildGradeCard(
                      'Midterm Exam 2',
                      '20%',
                      _midterm2Controller,
                      CupertinoIcons.doc_text_fill,
                      Colors.blueGrey.shade500,
                    ),
                    const SizedBox(height: 16),
                    _buildGradeCard(
                      'Final Project',
                      '30%',
                      _finalProjectController,
                      CupertinoIcons.star_fill,
                      Colors.lime,
                    ),
                    const SizedBox(height: 32),
                    _buildCalculateButton(),
                    if (_finalGrade != null) ...[
                      const SizedBox(height: 24),
                      _buildResultCard(),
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

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Grade Calculator',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Calculate your final course grade',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black26.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGradeCard(
      String title,
      String weight,
      TextEditingController controller,
      IconData icon,
      Color color,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1D1D1F),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Weight: $weight',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 80,
              child: TextField(
                controller: controller,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                textAlign: TextAlign.center,
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                ],
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: color, width: 2),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeworkSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(CupertinoIcons.doc_on_clipboard_fill, color: Colors.indigo, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Homework Assignments',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1D1D1F),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Weight: 20% • ${_homeworkControllers.length}/4 added',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (_homeworkControllers.isNotEmpty) ...[
              const SizedBox(height: 16),
              ...List.generate(_homeworkControllers.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.indigo.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.indigo,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _homeworkControllers[index],
                          keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          textAlign: TextAlign.center,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                          ],
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.grey[300]!),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(color: Colors.indigo, width: 2),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: () => _removeHomework(index),
                        icon: const Icon(CupertinoIcons.minus_circle, color: Colors.red),
                        tooltip: 'Remove',
                      ),
                    ],
                  ),
                );
              }),
            ],
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _homeworkControllers.length < 4 ? _addHomework : null,
                    icon: const Icon(CupertinoIcons.add),
                    label: Text(_homeworkControllers.isEmpty
                        ? 'Add Homework'
                        : 'Add Another (${4 - _homeworkControllers.length} left)'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(
                        color: _homeworkControllers.length < 4
                            ? Colors.indigo
                            : Colors.grey[300]!,
                      ),
                      foregroundColor: Colors.indigo,
                    ),
                  ),
                ),
                if (_homeworkControllers.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  OutlinedButton.icon(
                    onPressed: _resetHomework,
                    icon: const Icon(CupertinoIcons.refresh),
                    label: const Text('Reset'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: BorderSide(color: Colors.grey[300]!),
                      foregroundColor: Colors.grey[700],
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalculateButton() {
    return ElevatedButton(
      onPressed: _calculateGrade,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 2,
      ),
      child: const Text(
        'CALCULATE',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    final grade = _finalGrade!;
    String letterGrade;
    MaterialColor gradeColor;

    if (grade >= 90) {
      letterGrade = 'A';
      gradeColor = Colors.green;
    } else if (grade >= 80) {
      letterGrade = 'B';
      gradeColor = Colors.lightGreen;
    } else if (grade >= 70) {
      letterGrade = 'C';
      gradeColor = Colors.orange;
    } else if (grade >= 60) {
      letterGrade = 'D';
      gradeColor = Colors.deepOrange;
    } else {
      letterGrade = 'F';
      gradeColor = Colors.red;
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [gradeColor[400]!, gradeColor[600]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: gradeColor.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Text(
            'Final Grade',
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            grade.toStringAsFixed(2),
            style: const TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Grade: $letterGrade',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}