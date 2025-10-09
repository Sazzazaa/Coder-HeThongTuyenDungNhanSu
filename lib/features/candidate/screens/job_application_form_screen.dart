import 'package:flutter/material.dart';
import 'package:itjobhub/core/constants/app_constants.dart';
import 'package:itjobhub/models/job_model.dart';

/// Job Application Form Screen
/// 
/// Allows candidates to submit a job application with cover letter and resume
class JobApplicationFormScreen extends StatefulWidget {
  final Job job;
  
  const JobApplicationFormScreen({
    super.key,
    required this.job,
  });

  @override
  State<JobApplicationFormScreen> createState() => _JobApplicationFormScreenState();
}

class _JobApplicationFormScreenState extends State<JobApplicationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _coverLetterController = TextEditingController();
  final _additionalInfoController = TextEditingController();
  
  String? _selectedResume;
  bool _isSubmitting = false;
  bool _agreeToTerms = false;
  
  // Mock resumes - in real app, would fetch from user's uploaded CVs
  final List<String> _availableResumes = [
    'Resume_2024.pdf',
    'CV_Software_Engineer.pdf',
    'John_Doe_Resume.pdf',
  ];

  @override
  void dispose() {
    _coverLetterController.dispose();
    _additionalInfoController.dispose();
    super.dispose();
  }

  Future<void> _submitApplication() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedResume == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a resume'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    if (!_agreeToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please agree to the terms and conditions'),
          backgroundColor: AppColors.warning,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    
    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      setState(() => _isSubmitting = false);
      
      // Show success dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          icon: const Icon(
            Icons.check_circle_outline,
            color: AppColors.success,
            size: 64,
          ),
          title: const Text('Application Submitted!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Your application for ${widget.job.title} at ${widget.job.companyName} has been submitted successfully.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.spacingL),
              Text(
                'You can track your application status in the Applications tab.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(true); // Return to job detail
              },
              child: const Text('View Applications'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                Navigator.of(context).pop(true); // Return to job detail
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Apply for Job'),
        actions: [
          if (_isSubmitting)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(AppSizes.paddingM),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.paddingL),
          children: [
            // Job Info Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.paddingL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(AppSizes.radiusM),
                          ),
                          child: const Icon(
                            Icons.business,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: AppSizes.spacingM),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.job.title,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                widget.job.companyName,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.spacingM),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Chip(
                          label: Text(widget.job.jobType.displayName),
                          avatar: const Icon(Icons.work_outline, size: 16),
                          labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                        Chip(
                          label: Text(widget.job.location),
                          avatar: const Icon(Icons.location_on_outlined, size: 16),
                          labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.spacingXL),

            // Resume Selection
            Text(
              'Resume *',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSizes.spacingM),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.divider),
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
              ),
              child: Column(
                children: [
                  ..._availableResumes.map((resume) {
                    final isSelected = _selectedResume == resume;
                    return RadioListTile<String>(
                      value: resume,
                      groupValue: _selectedResume,
                      onChanged: (value) {
                        setState(() => _selectedResume = value);
                      },
                      title: Text(resume),
                      subtitle: const Text('PDF • 245 KB'),
                      secondary: const Icon(Icons.description),
                      selected: isSelected,
                    );
                  }),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.upload_file, color: AppColors.primary),
                    title: const Text('Upload New Resume'),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Resume upload coming soon')),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.spacingXL),

            // Cover Letter
            Text(
              'Cover Letter *',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSizes.spacingM),
            TextFormField(
              controller: _coverLetterController,
              decoration: InputDecoration(
                hintText: 'Tell us why you\'re the perfect fit for this role...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusM),
                ),
                alignLabelWithHint: true,
                contentPadding: const EdgeInsets.all(AppSizes.paddingL),
                helperText: 'Min 100 characters',
              ),
              maxLines: 8,
              maxLength: 1000,
              textCapitalization: TextCapitalization.sentences,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Cover letter is required';
                }
                if (value.trim().length < 100) {
                  return 'Cover letter must be at least 100 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSizes.spacingXL),

            // Additional Information
            Text(
              'Additional Information (Optional)',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSizes.spacingM),
            TextFormField(
              controller: _additionalInfoController,
              decoration: InputDecoration(
                hintText: 'Portfolio links, references, availability, salary expectations, etc.',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusM),
                ),
                alignLabelWithHint: true,
                contentPadding: const EdgeInsets.all(AppSizes.paddingL),
              ),
              maxLines: 5,
              maxLength: 500,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: AppSizes.spacingXL),

            // Terms and Conditions
            CheckboxListTile(
              value: _agreeToTerms,
              onChanged: (value) {
                setState(() => _agreeToTerms = value ?? false);
              },
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: RichText(
                text: TextSpan(
                  style: theme.textTheme.bodyMedium,
                  children: [
                    const TextSpan(text: 'I agree to the '),
                    TextSpan(
                      text: 'Terms and Conditions',
                      style: const TextStyle(
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    const TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: const TextStyle(
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.spacingXL),

            // Submit Button
            SizedBox(
              height: AppSizes.buttonHeightL,
              child: FilledButton(
                onPressed: _isSubmitting ? null : _submitApplication,
                child: _isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Submit Application'),
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),

            // Cancel Button
            SizedBox(
              height: AppSizes.buttonHeightM,
              child: OutlinedButton(
                onPressed: _isSubmitting
                    ? null
                    : () => Navigator.of(context).pop(),
                child: const Text('Cancel'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
