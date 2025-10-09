import 'package:equatable/equatable.dart';
import 'package:itjobhub/core/constants/app_constants.dart';
import 'package:itjobhub/models/job_model.dart';

class Application extends Equatable {
  final String id;
  final Job job;
  final ApplicationStatus status;
  final DateTime appliedDate;
  final DateTime? lastUpdateDate;
  final String? notes;

  const Application({
    required this.id,
    required this.job,
    required this.status,
    required this.appliedDate,
    this.lastUpdateDate,
    this.notes,
  });

  String get statusText => status.displayName;
  
  String get appliedTimeAgo {
    final difference = DateTime.now().difference(appliedDate);
    if (difference.inDays > 30) {
      return 'Applied ${(difference.inDays / 30).floor()} months ago';
    } else if (difference.inDays > 0) {
      return 'Applied ${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return 'Applied ${difference.inHours} hours ago';
    } else {
      return 'Applied today';
    }
  }

  String get lastUpdateText {
    if (lastUpdateDate == null) return '';
    final difference = DateTime.now().difference(lastUpdateDate!);
    if (difference.inDays > 30) {
      return 'Updated ${(difference.inDays / 30).floor()} months ago';
    } else if (difference.inDays > 0) {
      return 'Updated ${difference.inDays} days ago';
    } else if (difference.inHours > 0) {
      return 'Updated ${difference.inHours} hours ago';
    } else {
      return 'Updated recently';
    }
  }

  Application copyWith({
    String? id,
    Job? job,
    ApplicationStatus? status,
    DateTime? appliedDate,
    DateTime? lastUpdateDate,
    String? notes,
  }) {
    return Application(
      id: id ?? this.id,
      job: job ?? this.job,
      status: status ?? this.status,
      appliedDate: appliedDate ?? this.appliedDate,
      lastUpdateDate: lastUpdateDate ?? this.lastUpdateDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => [
        id,
        job,
        status,
        appliedDate,
        lastUpdateDate,
        notes,
      ];

  // Mock data for testing
  static List<Application> getMockApplications() {
    final jobs = Job.getMockJobs();
    return [
      Application(
        id: '1',
        job: jobs[0],
        status: ApplicationStatus.pending,
        appliedDate: DateTime.now().subtract(const Duration(days: 2)),
        lastUpdateDate: DateTime.now().subtract(const Duration(hours: 12)),
      ),
      Application(
        id: '2',
        job: jobs[1],
        status: ApplicationStatus.approved,
        appliedDate: DateTime.now().subtract(const Duration(days: 5)),
        lastUpdateDate: DateTime.now().subtract(const Duration(days: 1)),
        notes: 'Congratulations! We would like to schedule an interview with you.',
      ),
      Application(
        id: '3',
        job: jobs[3],
        status: ApplicationStatus.rejected,
        appliedDate: DateTime.now().subtract(const Duration(days: 7)),
        lastUpdateDate: DateTime.now().subtract(const Duration(days: 2)),
        notes: 'Thank you for your application. Unfortunately, we have decided to move forward with other candidates.',
      ),
      Application(
        id: '4',
        job: jobs[4],
        status: ApplicationStatus.pending,
        appliedDate: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }
}
