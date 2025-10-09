import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../models/interview_model.dart';
import '../../../services/interview_service.dart';

class InterviewSchedulingScreen extends StatefulWidget {
  final String jobId;
  final String jobTitle;
  final String companyName;
  final String applicationId;
  final Interview? existingInterview; // For rescheduling

  const InterviewSchedulingScreen({
    super.key,
    required this.jobId,
    required this.jobTitle,
    required this.companyName,
    required this.applicationId,
    this.existingInterview,
  });

  @override
  State<InterviewSchedulingScreen> createState() =>
      _InterviewSchedulingScreenState();
}

class _InterviewSchedulingScreenState extends State<InterviewSchedulingScreen> {
  final InterviewService _interviewService = InterviewService();
  DateTime _selectedDate = DateTime.now();
  String? _selectedTimeSlot;
  InterviewType _selectedType = InterviewType.video;
  bool _isLoading = false;

  // Mock available time slots - in real app, fetch from backend
  // Generate slots for current month and next month
  Map<String, List<String>> get _availableSlots {
    final now = DateTime.now();
    final slots = <String, List<String>>{};
    
    // Add slots for next 30 days (excluding weekends for realism)
    for (int i = 1; i <= 30; i++) {
      final date = now.add(Duration(days: i));
      // Skip weekends (Saturday = 6, Sunday = 7)
      if (date.weekday != DateTime.saturday && date.weekday != DateTime.sunday) {
        final dateKey = DateFormat('yyyy-MM-dd').format(date);
        // Vary the available slots for different days
        if (i % 3 == 0) {
          slots[dateKey] = ['09:00 AM', '10:00 AM', '11:00 AM', '02:00 PM', '03:00 PM', '04:00 PM'];
        } else if (i % 2 == 0) {
          slots[dateKey] = ['09:00 AM', '11:00 AM', '02:00 PM', '04:00 PM'];
        } else {
          slots[dateKey] = ['10:00 AM', '11:00 AM', '01:00 PM', '03:00 PM'];
        }
      }
    }
    
    return slots;
  }

  bool get _isRescheduling => widget.existingInterview != null;

  List<String> get _currentDaySlots {
    final dateKey = DateFormat('yyyy-MM-dd').format(_selectedDate);
    return _availableSlots[dateKey] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isRescheduling ? 'Reschedule Interview' : 'Schedule Interview'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Job Info Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.jobTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.companyName,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  if (_isRescheduling) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.orange.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 16,
                            color: Colors.orange.shade700,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
              'Current: ${DateFormat('MMM dd, yyyy - hh:mm a').format(widget.existingInterview!.scheduledAt)}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.orange.shade900,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Interview Type Selection
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Interview Type',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: InterviewType.values.map((type) {
                      final isSelected = _selectedType == type;
                      return ChoiceChip(
                        label: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _getInterviewTypeIcon(type),
                              size: 16,
                              color: isSelected ? Colors.white : _getInterviewTypeColor(type),
                            ),
                            const SizedBox(width: 4),
                            Text(_getInterviewTypeLabel(type)),
                          ],
                        ),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() => _selectedType = type);
                          }
                        },
                        selectedColor: _getInterviewTypeColor(type),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const Divider(),

            // Calendar
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Date',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildCalendarView(),
                ],
              ),
            ),

            const Divider(),

            // Time Slots
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Available Time Slots',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        DateFormat('MMM dd, yyyy').format(_selectedDate),
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildTimeSlots(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: _selectedTimeSlot == null || _isLoading
                ? null
                : _confirmScheduling,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.grey.shade300,
            ),
            child: _isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(
                    _isRescheduling ? 'Confirm Reschedule' : 'Confirm Schedule',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarView() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Month Header
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () {
                    setState(() {
                      _selectedDate = DateTime(
                        _selectedDate.year,
                        _selectedDate.month - 1,
                        1,
                      );
                    });
                  },
                ),
                Text(
                  DateFormat('MMMM yyyy').format(_selectedDate),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {
                    setState(() {
                      _selectedDate = DateTime(
                        _selectedDate.year,
                        _selectedDate.month + 1,
                        1,
                      );
                    });
                  },
                ),
              ],
            ),
          ),
          // Days Grid
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                // Weekday headers
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                      .map((day) => SizedBox(
                            width: 40,
                            child: Center(
                              child: Text(
                                day,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 8),
                // Calendar days
                ..._buildCalendarDays(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCalendarDays() {
    final firstDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
    final lastDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month + 1, 0);
    final firstWeekday = firstDayOfMonth.weekday % 7; // Convert to 0-6 (Sun-Sat)

    List<Widget> rows = [];
    List<Widget> dayWidgets = [];

    // Add empty cells for days before the first day of the month
    for (int i = 0; i < firstWeekday; i++) {
      dayWidgets.add(const SizedBox(width: 40, height: 40));
    }

    // Add day cells
    for (int day = 1; day <= lastDayOfMonth.day; day++) {
      final date = DateTime(_selectedDate.year, _selectedDate.month, day);
      final dateKey = DateFormat('yyyy-MM-dd').format(date);
      final hasSlots = _availableSlots.containsKey(dateKey);
      final isSelected = _selectedDate.day == day &&
          _selectedDate.month == date.month &&
          _selectedDate.year == date.year;
      final isPast = date.isBefore(DateTime.now().subtract(const Duration(days: 1)));

      dayWidgets.add(
        GestureDetector(
          onTap: isPast || !hasSlots
              ? null
              : () {
                  setState(() {
                    _selectedDate = date;
                    _selectedTimeSlot = null; // Reset time slot selection
                  });
                },
          child: Container(
            width: 40,
            height: 40,
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isSelected
                  ? Theme.of(context).colorScheme.primary
                  : hasSlots && !isPast
                      ? Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3)
                      : null,
              borderRadius: BorderRadius.circular(8),
              border: hasSlots && !isPast && !isSelected
                  ? Border.all(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                    )
                  : null,
            ),
            child: Center(
              child: Text(
                '$day',
                style: TextStyle(
                  fontSize: 14,
                  color: isSelected
                      ? Colors.white
                      : isPast || !hasSlots
                          ? Colors.grey.shade400
                          : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        ),
      );

      // Start new row after Saturday
      if ((firstWeekday + day) % 7 == 0) {
        rows.add(Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [...dayWidgets],
        ));
        dayWidgets = [];
      }
    }

    // Add the last row if it has any days
    if (dayWidgets.isNotEmpty) {
      rows.add(Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [...dayWidgets],
      ));
    }

    return rows;
  }

  Widget _buildTimeSlots() {
    if (_currentDaySlots.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Icon(
                Icons.event_busy,
                size: 48,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 12),
              Text(
                'No available slots for this date',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _currentDaySlots.map((slot) {
        final isSelected = _selectedTimeSlot == slot;
        return ChoiceChip(
          label: Text(slot),
          selected: isSelected,
          onSelected: (selected) {
            setState(() {
              _selectedTimeSlot = selected ? slot : null;
            });
          },
          selectedColor: Theme.of(context).colorScheme.primary,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        );
      }).toList(),
    );
  }

  Future<void> _confirmScheduling() async {
    if (_selectedTimeSlot == null) return;

    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_isRescheduling ? 'Confirm Reschedule' : 'Confirm Schedule'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _isRescheduling
                  ? 'Are you sure you want to reschedule this interview?'
                  : 'Are you sure you want to schedule this interview?',
            ),
            const SizedBox(height: 16),
            _buildConfirmationDetail('Job', widget.jobTitle),
            _buildConfirmationDetail('Company', widget.companyName),
            _buildConfirmationDetail(
              'Type',
              _getInterviewTypeLabel(_selectedType),
            ),
            _buildConfirmationDetail(
              'Date',
              DateFormat('MMM dd, yyyy').format(_selectedDate),
            ),
            _buildConfirmationDetail('Time', _selectedTimeSlot!),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isLoading = true);

    try {
      // Parse the selected time
      final timeParts = _selectedTimeSlot!.split(' ');
      final timeComponents = timeParts[0].split(':');
      int hour = int.parse(timeComponents[0]);
      final minute = int.parse(timeComponents[1]);
      final isPM = timeParts[1] == 'PM';

      if (isPM && hour != 12) hour += 12;
      if (!isPM && hour == 12) hour = 0;

      final scheduledDateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        hour,
        minute,
      );

      if (_isRescheduling) {
        // Update existing interview
        final updatedInterview = widget.existingInterview!.copyWith(
          scheduledAt: scheduledDateTime,
          type: _selectedType,
          status: InterviewStatus.rescheduled,
        );
        _interviewService.updateInterview(updatedInterview);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Interview rescheduled successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        // Create new interview
        final interview = Interview(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          jobId: widget.jobId,
          jobTitle: widget.jobTitle,
          companyName: widget.companyName,
          companyLogo: '💼',
          type: _selectedType,
          status: InterviewStatus.scheduled,
          scheduledAt: scheduledDateTime,
          durationMinutes: 60,
          meetingLink: _selectedType == InterviewType.video
              ? 'https://meet.example.com/interview-${DateTime.now().millisecondsSinceEpoch}'
              : null,
          location: _selectedType == InterviewType.onsite
              ? '${widget.companyName} Office'
              : null,
          phoneNumber: _selectedType == InterviewType.phone
              ? '+1-555-0123'
              : null,
          interviewerName: 'Hiring Manager',
          interviewerEmail: 'hr@${widget.companyName.toLowerCase().replaceAll(' ', '')}.com',
          notes: 'Please be prepared to discuss your experience and technical skills.',
        );

        _interviewService.addInterview(interview);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Interview scheduled successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }

      setState(() => _isLoading = false);

      // Navigate back
      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to schedule interview: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Widget _buildConfirmationDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  Color _getInterviewTypeColor(InterviewType type) {
    switch (type) {
      case InterviewType.phone:
        return Colors.blue;
      case InterviewType.video:
        return Colors.purple;
      case InterviewType.onsite:
        return Colors.green;
    }
  }

  IconData _getInterviewTypeIcon(InterviewType type) {
    switch (type) {
      case InterviewType.phone:
        return Icons.phone;
      case InterviewType.video:
        return Icons.videocam;
      case InterviewType.onsite:
        return Icons.location_on;
    }
  }

  String _getInterviewTypeLabel(InterviewType type) {
    switch (type) {
      case InterviewType.phone:
        return 'Phone';
      case InterviewType.video:
        return 'Video';
      case InterviewType.onsite:
        return 'On-site';
    }
  }
}
