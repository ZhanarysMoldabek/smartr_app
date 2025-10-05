import 'package:flutter/material.dart';

class JobListingsPage extends StatelessWidget {
  const JobListingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Archive',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // DESIGNER Section
            _buildCategoryHeader('DESIGNER'),
            const SizedBox(height: 16),
            _buildJobCard(
              title: 'Junior UX Designer',
              company: 'Canva',
              location: 'Pzystock',
              salary: '\$40-60k/yearly',
            ),
            const SizedBox(height: 12),
            _buildJobCard(
              title: 'Junior Product Designer',
              company: 'Canva',
              location: 'Pzystock',
              salary: '\$40-60k/yearly',
            ),
            const SizedBox(height: 12),
            _buildJobCard(
              title: 'Middle motion Designer',
              company: 'Canva',
              location: 'Pzystock',
              salary: '\$40-60k/yearly',
            ),

            const SizedBox(height: 32),

            // ANDROID Section
            _buildCategoryHeader('ANDROID'),
            const SizedBox(height: 16),
            _buildJobCard(
              title: 'Junior Android developer',
              company: 'Kotlin, Java',
              location: 'Pzystock',
              salary: '\$40-60k/yearly',
            ),
            const SizedBox(height: 12),
            _buildJobCard(
              title: 'Middle Android developer',
              company: 'Kotlin, Java',
              location: 'Pzystock',
              salary: '\$40-60k/yearly',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildJobCard({
    required String title,
    required String company,
    required String location,
    required String salary,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Job Title
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),

          // Company and Location
          Row(
            children: [
              _buildInfoChip(company, Icons.business),
              const SizedBox(width: 8),
              _buildInfoChip(location, Icons.location_on),
            ],
          ),
          const SizedBox(height: 12),

          // Salary
          Row(
            children: [
              Icon(Icons.attach_money, size: 16, color: Colors.green[700]),
              const SizedBox(width: 4),
              Text(
                salary,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.green[700],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(fontSize: 12, color: Colors.grey[700])),
        ],
      ),
    );
  }
}
