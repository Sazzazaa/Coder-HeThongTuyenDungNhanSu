import 'package:itjobhub/models/job_model.dart';

/// Simple singleton service to manage job state across the app
/// In production, this would be replaced with proper state management (Riverpod/Bloc)
class JobService {
  static final JobService _instance = JobService._internal();
  factory JobService() => _instance;
  JobService._internal();

  // Store all jobs
  List<Job> _allJobs = [];
  
  // Listeners for bookmark changes
  final List<Function()> _bookmarkListeners = [];

  /// Initialize jobs (call once when app starts or when loading jobs)
  void initializeJobs(List<Job> jobs) {
    _allJobs = jobs;
  }

  /// Get all jobs
  List<Job> getAllJobs() {
    if (_allJobs.isEmpty) {
      _allJobs = Job.getMockJobs();
    }
    return List.from(_allJobs);
  }

  /// Get saved/bookmarked jobs
  List<Job> getSavedJobs() {
    return _allJobs.where((job) => job.isBookmarked).toList();
  }

  /// Toggle bookmark for a job
  void toggleBookmark(String jobId) {
    final index = _allJobs.indexWhere((job) => job.id == jobId);
    if (index != -1) {
      _allJobs[index] = _allJobs[index].copyWith(
        isBookmarked: !_allJobs[index].isBookmarked,
      );
      _notifyListeners();
    }
  }

  /// Add a bookmark listener
  void addBookmarkListener(Function() listener) {
    _bookmarkListeners.add(listener);
  }

  /// Remove a bookmark listener
  void removeBookmarkListener(Function() listener) {
    _bookmarkListeners.remove(listener);
  }

  /// Notify all listeners
  void _notifyListeners() {
    for (var listener in _bookmarkListeners) {
      listener();
    }
  }

  /// Clear all bookmarks
  void clearAllBookmarks() {
    for (int i = 0; i < _allJobs.length; i++) {
      if (_allJobs[i].isBookmarked) {
        _allJobs[i] = _allJobs[i].copyWith(isBookmarked: false);
      }
    }
    _notifyListeners();
  }

  /// Get a single job by ID
  Job? getJobById(String jobId) {
    try {
      return _allJobs.firstWhere((job) => job.id == jobId);
    } catch (e) {
      return null;
    }
  }
}
