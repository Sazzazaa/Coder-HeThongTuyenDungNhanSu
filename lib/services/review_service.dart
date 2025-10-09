import 'package:itjobhub/models/review_model.dart';

/// Review Service
/// 
/// Singleton service to manage company and candidate reviews
class ReviewService {
  static final ReviewService _instance = ReviewService._internal();
  factory ReviewService() => _instance;
  ReviewService._internal();

  // Storage
  final List<CompanyReview> _companyReviews = [];
  final List<CandidateReview> _candidateReviews = [];
  
  bool _isInitialized = false;

  /// Initialize with mock data
  void initialize() {
    if (_isInitialized) return;
    _loadMockData();
    _isInitialized = true;
  }

  void _loadMockData() {
    // Mock Company Reviews
    _companyReviews.addAll([
      CompanyReview(
        id: 'cr_1',
        companyId: 'comp_1',
        companyName: 'TechCorp Solutions',
        reviewerId: 'user_1',
        reviewerName: 'John Doe',
        isAnonymous: false,
        isCurrentEmployee: true,
        overallRating: 4.5,
        cultureRating: 5.0,
        compensationRating: 4.0,
        workLifeBalanceRating: 4.5,
        managementRating: 4.5,
        title: 'Great place to work!',
        reviewText: 'I\'ve been working here for 2 years and it\'s been an amazing experience. The company culture is fantastic, management is supportive, and there are plenty of opportunities for growth.',
        pros: 'Great work-life balance, supportive team, modern tech stack, good benefits',
        cons: 'Can be slow to adopt new technologies sometimes',
        adviceToManagement: 'Keep up the good work! Maybe consider more remote work options.',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        helpfulCount: 12,
        helpfulUserIds: [],
      ),
      CompanyReview(
        id: 'cr_2',
        companyId: 'comp_1',
        companyName: 'TechCorp Solutions',
        reviewerId: 'user_2',
        reviewerName: 'Anonymous User',
        isAnonymous: true,
        isCurrentEmployee: false,
        overallRating: 3.5,
        cultureRating: 4.0,
        compensationRating: 3.0,
        workLifeBalanceRating: 3.5,
        managementRating: 3.5,
        title: 'Good company, but room for improvement',
        reviewText: 'Overall it\'s a decent place to work. The people are nice and the projects are interesting. However, compensation could be better and work-life balance depends heavily on your team.',
        pros: 'Interesting projects, nice colleagues, good learning opportunities',
        cons: 'Below market salaries, inconsistent work-life balance across teams',
        adviceToManagement: 'Consider adjusting salaries to market rates',
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        helpfulCount: 8,
        helpfulUserIds: [],
      ),
      CompanyReview(
        id: 'cr_3',
        companyId: 'comp_1',
        companyName: 'TechCorp Solutions',
        reviewerId: 'user_3',
        reviewerName: 'Sarah Johnson',
        isAnonymous: false,
        isCurrentEmployee: true,
        overallRating: 5.0,
        cultureRating: 5.0,
        compensationRating: 5.0,
        workLifeBalanceRating: 5.0,
        managementRating: 5.0,
        title: 'Best employer I\'ve ever had!',
        reviewText: 'Absolutely love working here! The company truly cares about its employees, offers competitive compensation, and the work-life balance is perfect. Management is transparent and supportive.',
        pros: 'Everything! Great culture, excellent benefits, caring management, cutting-edge projects',
        cons: 'None that I can think of',
        adviceToManagement: 'You\'re doing everything right!',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
        helpfulCount: 20,
        helpfulUserIds: [],
      ),
      CompanyReview(
        id: 'cr_4',
        companyId: 'comp_1',
        companyName: 'TechCorp Solutions',
        reviewerId: 'user_4',
        reviewerName: 'Anonymous User',
        isAnonymous: true,
        isCurrentEmployee: false,
        overallRating: 2.5,
        cultureRating: 3.0,
        compensationRating: 2.0,
        workLifeBalanceRating: 2.0,
        managementRating: 3.0,
        title: 'Not recommended',
        reviewText: 'Unfortunately, my experience was not great. Lots of overtime, below market pay, and unclear career progression paths.',
        pros: 'Good colleagues in my team',
        cons: 'Long hours, low pay, unclear career path, lack of transparency',
        adviceToManagement: 'Listen to employee feedback and make real changes',
        createdAt: DateTime.now().subtract(const Duration(days: 60)),
        helpfulCount: 15,
        helpfulUserIds: [],
      ),
    ]);

    // Mock Candidate Reviews
    _candidateReviews.addAll([
      CandidateReview(
        id: 'candr_1',
        candidateId: 'candidate_1',
        candidateName: 'Alex Thompson',
        employerId: 'employer_1',
        employerName: 'Tech Recruiter',
        companyName: 'InnovateLabs',
        jobTitle: 'Senior Flutter Developer',
        overallRating: 4.5,
        skillsRating: 5.0,
        communicationRating: 4.5,
        professionalismRating: 4.5,
        punctualityRating: 4.0,
        reviewText: 'Alex was an excellent candidate! Very skilled in Flutter and demonstrated strong problem-solving abilities during the technical interview. Communication was clear and professional throughout the process.',
        wouldWorkAgain: true,
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
      ),
      CandidateReview(
        id: 'candr_2',
        candidateId: 'candidate_1',
        candidateName: 'Alex Thompson',
        employerId: 'employer_2',
        employerName: 'HR Manager',
        companyName: 'StartupX',
        jobTitle: 'Mobile App Developer',
        overallRating: 4.0,
        skillsRating: 4.5,
        communicationRating: 4.0,
        professionalismRating: 4.0,
        punctualityRating: 3.5,
        reviewText: 'Good candidate with solid technical skills. Was a bit late to one of the interviews but otherwise professional. Would consider working with again.',
        wouldWorkAgain: true,
        createdAt: DateTime.now().subtract(const Duration(days: 45)),
      ),
    ]);
  }

  // ============ COMPANY REVIEWS ============

  /// Get all company reviews
  List<CompanyReview> getAllCompanyReviews() => List.unmodifiable(_companyReviews);

  /// Get reviews for specific company
  List<CompanyReview> getCompanyReviews(String companyId) {
    return _companyReviews.where((r) => r.companyId == companyId).toList();
  }

  /// Get company review statistics
  ReviewStatistics getCompanyReviewStatistics(String companyId) {
    final reviews = getCompanyReviews(companyId);
    
    if (reviews.isEmpty) {
      return ReviewStatistics(
        averageRating: 0,
        totalReviews: 0,
        ratingDistribution: {1: 0, 2: 0, 3: 0, 4: 0, 5: 0},
        recommendPercentage: 0,
      );
    }

    // Calculate average rating
    final avgRating = reviews.fold<double>(
          0, (sum, r) => sum + r.overallRating) / reviews.length;

    // Calculate rating distribution
    final distribution = <int, int>{1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    for (final review in reviews) {
      final starRating = review.overallRating.round();
      distribution[starRating] = (distribution[starRating] ?? 0) + 1;
    }

    // Calculate recommend percentage (4+ stars)
    final recommendCount = reviews.where((r) => r.overallRating >= 4.0).length;
    final recommendPercentage = ((recommendCount / reviews.length) * 100).round();

    return ReviewStatistics(
      averageRating: avgRating,
      totalReviews: reviews.length,
      ratingDistribution: distribution,
      recommendPercentage: recommendPercentage,
    );
  }

  /// Sort company reviews
  List<CompanyReview> sortCompanyReviews(
    List<CompanyReview> reviews,
    ReviewSortOption sortOption,
  ) {
    final sorted = List<CompanyReview>.from(reviews);
    
    switch (sortOption) {
      case ReviewSortOption.mostRecent:
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case ReviewSortOption.highestRated:
        sorted.sort((a, b) => b.overallRating.compareTo(a.overallRating));
        break;
      case ReviewSortOption.lowestRated:
        sorted.sort((a, b) => a.overallRating.compareTo(b.overallRating));
        break;
      case ReviewSortOption.mostHelpful:
        sorted.sort((a, b) => b.helpfulCount.compareTo(a.helpfulCount));
        break;
    }
    
    return sorted;
  }

  /// Filter company reviews by rating
  List<CompanyReview> filterCompanyReviewsByRating(
    List<CompanyReview> reviews,
    int? minStars,
  ) {
    if (minStars == null) return reviews;
    return reviews.where((r) => r.overallRating >= minStars).toList();
  }

  /// Add company review
  Future<void> addCompanyReview(CompanyReview review) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate API call
    _companyReviews.add(review);
  }

  /// Mark review as helpful
  Future<void> markReviewHelpful(String reviewId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final index = _companyReviews.indexWhere((r) => r.id == reviewId);
    if (index != -1) {
      final review = _companyReviews[index];
      if (!review.isHelpfulBy(userId)) {
        final updatedHelpfulIds = List<String>.from(review.helpfulUserIds)..add(userId);
        _companyReviews[index] = review.copyWith(
          helpfulCount: review.helpfulCount + 1,
          helpfulUserIds: updatedHelpfulIds,
        );
      }
    }
  }

  /// Remove helpful mark
  Future<void> unmarkReviewHelpful(String reviewId, String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final index = _companyReviews.indexWhere((r) => r.id == reviewId);
    if (index != -1) {
      final review = _companyReviews[index];
      if (review.isHelpfulBy(userId)) {
        final updatedHelpfulIds = List<String>.from(review.helpfulUserIds)..remove(userId);
        _companyReviews[index] = review.copyWith(
          helpfulCount: review.helpfulCount - 1,
          helpfulUserIds: updatedHelpfulIds,
        );
      }
    }
  }

  // ============ CANDIDATE REVIEWS ============

  /// Get all candidate reviews
  List<CandidateReview> getAllCandidateReviews() => List.unmodifiable(_candidateReviews);

  /// Get reviews for specific candidate
  List<CandidateReview> getCandidateReviews(String candidateId) {
    return _candidateReviews.where((r) => r.candidateId == candidateId).toList();
  }

  /// Get candidate review statistics
  ReviewStatistics getCandidateReviewStatistics(String candidateId) {
    final reviews = getCandidateReviews(candidateId);
    
    if (reviews.isEmpty) {
      return ReviewStatistics(
        averageRating: 0,
        totalReviews: 0,
        ratingDistribution: {1: 0, 2: 0, 3: 0, 4: 0, 5: 0},
        recommendPercentage: 0,
      );
    }

    // Calculate average rating
    final avgRating = reviews.fold<double>(
          0, (sum, r) => sum + r.overallRating) / reviews.length;

    // Calculate rating distribution
    final distribution = <int, int>{1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    for (final review in reviews) {
      final starRating = review.overallRating.round();
      distribution[starRating] = (distribution[starRating] ?? 0) + 1;
    }

    // Calculate recommend percentage (would work again)
    final recommendCount = reviews.where((r) => r.wouldWorkAgain).length;
    final recommendPercentage = reviews.isEmpty 
        ? 0 
        : ((recommendCount / reviews.length) * 100).round();

    return ReviewStatistics(
      averageRating: avgRating,
      totalReviews: reviews.length,
      ratingDistribution: distribution,
      recommendPercentage: recommendPercentage,
    );
  }

  /// Add candidate review
  Future<void> addCandidateReview(CandidateReview review) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate API call
    _candidateReviews.add(review);
  }

  /// Check if user has reviewed a company
  bool hasReviewedCompany(String userId, String companyId) {
    return _companyReviews.any(
      (r) => r.reviewerId == userId && r.companyId == companyId,
    );
  }

  /// Check if employer has reviewed a candidate
  bool hasReviewedCandidate(String employerId, String candidateId) {
    return _candidateReviews.any(
      (r) => r.employerId == employerId && r.candidateId == candidateId,
    );
  }
}
