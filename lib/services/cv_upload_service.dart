import 'dart:io';
import 'package:file_picker/file_picker.dart';
import '../models/portfolio_link_model.dart';

/// CV Upload Service
/// 
/// Handles CV file upload and parsing integration
class CVUploadService {
  /// Pick a CV file (PDF, DOC, DOCX)
  Future<File?> pickCVFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx'],
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        return File(result.files.single.path!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to pick file: $e');
    }
  }

  /// Upload CV file to server
  /// Returns: Upload progress stream
  Stream<double> uploadCV(File file) async* {
    try {
      // TODO: Replace with actual API call
      // Simulating upload progress
      for (int i = 0; i <= 100; i += 10) {
        await Future.delayed(const Duration(milliseconds: 200));
        yield i / 100.0;
      }
    } catch (e) {
      throw Exception('Failed to upload CV: $e');
    }
  }

  /// Get CV parsing status
  Future<CVParseStatus> getCVParseStatus(String cvId) async {
    try {
      // TODO: Replace with actual API call
      // Simulating API call
      await Future.delayed(const Duration(seconds: 1));
      return CVParseStatus.complete;
    } catch (e) {
      throw Exception('Failed to get parse status: $e');
    }
  }

  /// Get parsed CV data
  Future<Map<String, dynamic>> getParsedCVData(String cvId) async {
    try {
      // TODO: Replace with actual API call
      // Mock parsed data from LLM
      await Future.delayed(const Duration(seconds: 1));
      
      return {
        'skills': ['Flutter', 'Dart', 'Firebase', 'REST API', 'Git', 'AWS'],
        'experiences': [
          {
            'jobTitle': 'Senior Flutter Developer',
            'company': 'Tech Company Inc.',
            'startDate': '2022-01-01',
            'endDate': null,
            'isCurrentlyWorking': true,
            'description': 'Leading mobile app development team',
            'skills': ['Flutter', 'Dart', 'Firebase'],
          },
        ],
        'educations': [
          {
            'degree': 'Bachelor of Computer Science',
            'major': 'Computer Science',
            'institution': 'University of Technology',
            'startYear': 2016,
            'endYear': 2020,
          },
        ],
        'languages': ['English', 'Vietnamese'],
        'certifications': ['AWS Certified Developer'],
      };
    } catch (e) {
      throw Exception('Failed to get parsed data: $e');
    }
  }

  /// Delete CV from server
  Future<void> deleteCV(String cvId) async {
    try {
      // TODO: Replace with actual API call
      await Future.delayed(const Duration(milliseconds: 500));
    } catch (e) {
      throw Exception('Failed to delete CV: $e');
    }
  }

  /// Download CV file
  Future<File> downloadCV(String cvUrl) async {
    try {
      // TODO: Replace with actual implementation
      throw UnimplementedError('Download CV not implemented yet');
    } catch (e) {
      throw Exception('Failed to download CV: $e');
    }
  }

  /// Validate file size (max 5MB as per requirements)
  bool validateFileSize(File file) {
    const maxSize = 5 * 1024 * 1024; // 5MB
    return file.lengthSync() <= maxSize;
  }

  /// Get file size in human-readable format
  String getFileSizeString(File file) {
    final bytes = file.lengthSync();
    if (bytes < 1024) {
      return '$bytes B';
    } else if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(2)} KB';
    } else {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(2)} MB';
    }
  }
}
