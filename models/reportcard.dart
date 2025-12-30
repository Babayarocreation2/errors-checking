class ReportCard {
  int id;
  int student_id;
  String term;
  int year;
  String? remarks;

  ReportCard({
    required this.id,
    required this.student_id,
    required this.term,
    required this.year,
    this.remarks,
  });

  factory ReportCard.fromJson(Map<String, dynamic> json) {
    return ReportCard(
      id: json['id'] ?? 0,
      student_id: json['student_id'] ?? 0,
      term: json['term'] ?? '',
      year: json['year'] ?? 0,
      remarks: json['remarks'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'student_id': student_id,
      'term': term,
      'year': year,
      'remarks': remarks,
    };
  }

  @override
  String toString() {
    return 'ReportCard(id: ${id}, student_id: ${student_id}, term: ${term}, year: ${year}, remarks: ${remarks})';
  }
