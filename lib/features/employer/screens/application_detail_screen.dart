import 'package:flutter/material.dart';
import 'package:itjobhub/core/constants/app_constants.dart';
import 'package:itjobhub/models/job_application_model.dart';
import 'package:itjobhub/features/candidate/screens/interview_scheduling_screen.dart';
import 'package:itjobhub/services/interview_service.dart';
import 'package:itjobhub/models/interview_model.dart';
import 'package:itjobhub/services/message_service.dart';
import 'package:itjobhub/features/shared/screens/chat_screen.dart';
import 'package:itjobhub/features/employer/screens/write_candidate_review_screen.dart';

class ApplicationDetailScreen extends StatefulWidget {
  final JobApplication application;

  const ApplicationDetailScreen({
    super.key,
    required this.application,
  });

  @override
  State<ApplicationDetailScreen> createState() => _ApplicationDetailScreenState();
}

class _ApplicationDetailScreenState extends State<ApplicationDetailScreen> {
  final InterviewService _interviewService = InterviewService();
  final MessageService _messageService = MessageService();
  List<Interview>? _scheduledInterviews;

  @override
  void initState() {
    super.initState();
    _loadInterviews();
  }

  void _loadInterviews() {
    // Get interviews for this application
    final allInterviews = _interviewService.getAllInterviews();
    setState(() {
      _scheduledInterviews = allInterviews
          .where((i) => i.jobId == widget.application.job.id)
          .toList();
    });
  }

  Future<void> _scheduleInterview() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => InterviewSchedulingScreen(
          jobId: widget.application.job.id,
          jobTitle: widget.application.job.title,
          companyName: widget.application.job.companyName,
          applicationId: widget.application.id,
        ),
      ),
    );

    if (result == true && mounted) {
      _loadInterviews();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Interview scheduled successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  Future<void> _sendMessage() async {
    try {
      // Get or create conversation with the candidate
      final conversation = await _messageService.getOrCreateConversation(
        participantId: widget.application.candidate.id,
        participantName: widget.application.candidate.name,
        participantRole: 'candidate',
        jobId: widget.application.job.id,
        jobTitle: widget.application.job.title,
      );

      if (mounted) {
        // Navigate to chat screen
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatScreen(conversation: conversation),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to open chat: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Application Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Candidate info
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primary,
                    child: Text(
                      widget.application.candidate.initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.application.candidate.name,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.application.candidate.currentPosition ?? 'Candidate',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // Contact info
            Text(
              'Contact Information',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _InfoRow(Icons.email, widget.application.candidate.email),
                    const Divider(),
                    _InfoRow(Icons.phone, widget.application.candidate.phone),
                    const Divider(),
                    _InfoRow(Icons.location_on, widget.application.candidate.location),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Scheduled Interviews Section
            if (_scheduledInterviews != null && _scheduledInterviews!.isNotEmpty) ...[
              Text(
                'Scheduled Interviews',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ..._scheduledInterviews!.map((interview) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                    child: Icon(
                      interview.type == InterviewType.video
                          ? Icons.videocam
                          : interview.type == InterviewType.phone
                              ? Icons.phone
                              : Icons.location_on,
                      color: AppColors.primary,
                    ),
                  ),
                  title: Text(
                    interview.type.displayName,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${interview.formattedDate} at ${interview.formattedTime}',
                  ),
                  trailing: Chip(
                    label: Text(
                      interview.status.displayName,
                      style: const TextStyle(fontSize: 11),
                    ),
                    backgroundColor: interview.status == InterviewStatus.scheduled
                        ? Colors.blue.shade50
                        : Colors.grey.shade200,
                  ),
                ),
              )),
              const SizedBox(height: 16),
            ],
            
            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.message),
                    label: const Text('Send Message'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _scheduleInterview,
                    icon: const Icon(Icons.calendar_today),
                    label: const Text('Schedule Interview'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Write Review Button (only if interview was completed)
            if (_scheduledInterviews != null && _scheduledInterviews!.any((i) => i.status == InterviewStatus.completed)) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WriteCandidateReviewScreen(
                          candidateId: widget.application.candidate.id,
                          candidateName: widget.application.candidate.name,
                          jobTitle: widget.application.job.title,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.rate_review),
                  label: const Text('Write Review for Candidate'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            
            // Actions
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context, ApplicationStatus.rejected);
                    },
                    icon: const Icon(Icons.close),
                    label: const Text('Reject'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context, ApplicationStatus.approved);
                    },
                    icon: const Icon(Icons.check),
                    label: const Text('Approve'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoRow(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 12),
        Expanded(child: Text(text)),
      ],
    );
  }
}
