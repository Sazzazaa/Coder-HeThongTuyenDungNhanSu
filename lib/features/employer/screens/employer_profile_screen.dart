import 'package:flutter/material.dart';
import 'package:itjobhub/core/constants/app_constants.dart';
import 'package:itjobhub/features/shared/screens/settings_screen.dart';

class EmployerProfileScreen extends StatelessWidget {
  const EmployerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Company Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        children: [
          Center(
            child: Stack(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight.withAlpha((255 * 0.1).toInt()),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.business, size: 50, color: AppColors.primary),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.edit, size: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.spacingL),
          
          Text('Tech Solutions Inc', style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
          const SizedBox(height: AppSizes.spacingS),
          const Text('San Francisco, CA', style: TextStyle(color: AppColors.textSecondary), textAlign: TextAlign.center),
          const SizedBox(height: AppSizes.spacingXL),
          
          _ProfileSection(
            title: 'Company Information',
            items: [
              _ProfileItem(icon: Icons.business, label: 'Industry', value: 'Information Technology'),
              _ProfileItem(icon: Icons.people, label: 'Company Size', value: '50-200 employees'),
              _ProfileItem(icon: Icons.language, label: 'Website', value: 'techsolutions.com'),
              _ProfileItem(icon: Icons.email, label: 'Email', value: 'hr@techsolutions.com'),
            ],
          ),
          const SizedBox(height: AppSizes.spacingL),
          
          _ProfileSection(
            title: 'About Company',
            items: [
              const Padding(
                padding: EdgeInsets.all(AppSizes.paddingM),
                child: Text(
                  'We are a leading technology company focused on delivering innovative solutions to our clients worldwide. Join our team and work on cutting-edge projects.',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.spacingL),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EditCompanyProfileScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.edit),
              label: const Text('Edit Company Profile'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileSection extends StatelessWidget {
  final String title;
  final List<Widget> items;

  const _ProfileSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        const SizedBox(height: AppSizes.spacingM),
        Card(
          child: Column(children: items),
        ),
      ],
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileItem({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(label, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      subtitle: Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
    );
  }
}

// Edit Company Profile Screen
class EditCompanyProfileScreen extends StatelessWidget {
  const EditCompanyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Company Profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo upload section
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withAlpha((255 * 0.1).toInt()),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.business, size: 60, color: AppColors.primary),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.camera_alt, size: 20, color: Colors.white),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Logo upload coming soon')),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.spacingXL),

            // Company Name
            TextFormField(
              initialValue: 'Tech Solutions Inc',
              decoration: const InputDecoration(
                labelText: 'Company Name',
                prefixIcon: Icon(Icons.business),
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),

            // Industry
            TextFormField(
              initialValue: 'Information Technology',
              decoration: const InputDecoration(
                labelText: 'Industry',
                prefixIcon: Icon(Icons.category),
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),

            // Company Size
            DropdownButtonFormField<String>(
              initialValue: '50-200',
              decoration: const InputDecoration(
                labelText: 'Company Size',
                prefixIcon: Icon(Icons.people),
              ),
              items: const [
                DropdownMenuItem(value: '1-10', child: Text('1-10 employees')),
                DropdownMenuItem(value: '11-50', child: Text('11-50 employees')),
                DropdownMenuItem(value: '50-200', child: Text('50-200 employees')),
                DropdownMenuItem(value: '200-500', child: Text('200-500 employees')),
                DropdownMenuItem(value: '500+', child: Text('500+ employees')),
              ],
              onChanged: (value) {},
            ),
            const SizedBox(height: AppSizes.spacingL),

            // Location
            TextFormField(
              initialValue: 'San Francisco, CA',
              decoration: const InputDecoration(
                labelText: 'Location',
                prefixIcon: Icon(Icons.location_on),
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),

            // Website
            TextFormField(
              initialValue: 'techsolutions.com',
              decoration: const InputDecoration(
                labelText: 'Website',
                prefixIcon: Icon(Icons.language),
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),

            // Email
            TextFormField(
              initialValue: 'hr@techsolutions.com',
              decoration: const InputDecoration(
                labelText: 'Contact Email',
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),

            // Phone
            TextFormField(
              initialValue: '+1 (555) 123-4567',
              decoration: const InputDecoration(
                labelText: 'Contact Phone',
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),

            // About Company
            TextFormField(
              initialValue: 'We are a leading technology company focused on delivering innovative solutions to our clients worldwide. Join our team and work on cutting-edge projects.',
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'About Company',
                prefixIcon: Icon(Icons.info_outline),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: AppSizes.spacingXL),

            // Save button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Company profile updated successfully')),
                  );
                },
                child: const Text('Save Changes'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
