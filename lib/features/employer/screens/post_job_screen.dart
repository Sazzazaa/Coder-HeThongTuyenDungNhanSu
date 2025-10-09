import 'package:flutter/material.dart';
import 'package:itjobhub/core/constants/app_constants.dart';
import 'package:itjobhub/models/job_model.dart';

class PostJobScreen extends StatefulWidget {
  const PostJobScreen({super.key});

  @override
  State<PostJobScreen> createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _requirementsController = TextEditingController();
  final _locationController = TextEditingController();
  final _minSalaryController = TextEditingController();
  final _maxSalaryController = TextEditingController();
  
  JobType _selectedJobType = JobType.remote;
  ExperienceLevel _selectedLevel = ExperienceLevel.mid;
  List<String> _selectedTechStack = [];
  bool _isPosting = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _requirementsController.dispose();
    _locationController.dispose();
    _minSalaryController.dispose();
    _maxSalaryController.dispose();
    super.dispose();
  }

  Future<void> _postJob() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isPosting = true);
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Job posted successfully!'), backgroundColor: AppColors.success),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post a Job'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSizes.paddingL),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Job Title *',
                hintText: 'e.g. Senior Flutter Developer',
              ),
              validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: AppSizes.spacingM),
            
            DropdownButtonFormField<JobType>(
              value: _selectedJobType,
              decoration: const InputDecoration(labelText: 'Job Type *'),
              items: JobType.values.map((type) {
                return DropdownMenuItem(value: type, child: Text(type.displayName));
              }).toList(),
              onChanged: (v) => setState(() => _selectedJobType = v!),
            ),
            const SizedBox(height: AppSizes.spacingM),
            
            DropdownButtonFormField<ExperienceLevel>(
              value: _selectedLevel,
              decoration: const InputDecoration(labelText: 'Experience Level *'),
              items: ExperienceLevel.values.map((level) {
                return DropdownMenuItem(value: level, child: Text(level.displayName));
              }).toList(),
              onChanged: (v) => setState(() => _selectedLevel = v!),
            ),
            const SizedBox(height: AppSizes.spacingM),
            
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Location *',
                hintText: 'e.g. San Francisco, CA or Remote',
              ),
              validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: AppSizes.spacingM),
            
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _minSalaryController,
                    decoration: const InputDecoration(labelText: 'Min Salary (K)', prefixText: '\$'),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: AppSizes.spacingM),
                Expanded(
                  child: TextFormField(
                    controller: _maxSalaryController,
                    decoration: const InputDecoration(labelText: 'Max Salary (K)', prefixText: '\$'),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.spacingM),
            
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Job Description *'),
              maxLines: 5,
              validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: AppSizes.spacingM),
            
            TextFormField(
              controller: _requirementsController,
              decoration: const InputDecoration(labelText: 'Requirements *'),
              maxLines: 5,
              validator: (v) => v?.isEmpty ?? true ? 'Required' : null,
            ),
            const SizedBox(height: AppSizes.spacingXL),
            
            ElevatedButton(
              onPressed: _isPosting ? null : _postJob,
              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 56)),
              child: _isPosting
                  ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                  : const Text('Post Job', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
