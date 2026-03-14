double _calculateAverage(List<double> grades) {
  if (grades.isEmpty) return 0;
  final sum = grades.fold<double>(0, (a, g) => a + g);
  return sum / grades.length;
}

double _calculateGPA(double score) {
  if (score > 100 || score < 0) return 0;
  if (score >= 90) return 4.0;
  if (score >= 60) return 2.0 + (score - 60) / 15;
  return (score / 60) * 2.0;
}

String _getLetterGrade(double score) {
  if (score >= 90) return 'A';
  if (score >= 80) return 'B';
  if (score >= 70) return 'C';
  if (score >= 60) return 'D';
  return 'F';
}

bool _isPassingGrade(double score) => score >= 60;

double calculateAverage(List<double> grades) => _calculateAverage(grades);
double calculateGPA(double score) => _calculateGPA(score);
String getLetterGrade(double score) => _getLetterGrade(score);
bool isPassingGrade(double score) => _isPassingGrade(score);

class GradeCalculator {
  const GradeCalculator();

  double calculateAverage(List<double> grades) => _calculateAverage(grades);

  double calculateGPA(List<double> grades) {
    if (grades.isEmpty) return 0;
    return _calculateGPA(_calculateAverage(grades));
  }

  String getLetterGrade(double score) => _getLetterGrade(score);

  bool isPassingGrade(double score) => _isPassingGrade(score);

  double gpaFromScore(double score) => _calculateGPA(score);
}
