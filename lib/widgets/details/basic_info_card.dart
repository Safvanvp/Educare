import 'package:flutter/material.dart';

class BasicInformationWidget extends StatelessWidget {
  final String? schoolType;
  final String? grade;
  final String? language;
  final String? sports;
  final bool? hasAC;
  final bool? hasTransport;
  final bool? transportAvailable;
  final String? maxStudents;
  final String? affiliation;
  final bool? smartClassAvailable;
  final String? ageRange;
  final String? establishedYear;
  final bool? hasIndoorFacilities;
  final String? studentTeacherRatio;
  final bool? hasOutdoorFacilities;

  const BasicInformationWidget({
    Key? key,
    this.schoolType,
    this.grade,
    this.language,
    this.sports,
    this.hasAC,
    this.hasTransport,
    this.transportAvailable,
    this.maxStudents,
    this.affiliation,
    this.smartClassAvailable,
    this.ageRange,
    this.establishedYear,
    this.hasIndoorFacilities,
    this.studentTeacherRatio,
    this.hasOutdoorFacilities,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Basic Information',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 20),
          Container(
            padding: EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              childAspectRatio: 2.2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _buildInfoCard(
                  icon: Icons.home_work_outlined,
                  title: 'Type of',
                  value: schoolType ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.school_outlined,
                  title: 'Grade',
                  value: grade ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.language_outlined,
                  title: 'Language',
                  value: language ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.sports_soccer_outlined,
                  title: 'Sports',
                  value: sports ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.ac_unit_outlined,
                  title: 'AC',
                  value:
                      hasAC == null ? 'Not specified' : (hasAC! ? 'Yes' : 'No'),
                ),
                _buildInfoCard(
                  icon: Icons.directions_bus_outlined,
                  title: 'Transport',
                  value: hasTransport == null
                      ? 'Not specified'
                      : (hasTransport! ? 'Yes' : 'No'),
                ),
                _buildInfoCard(
                  icon: Icons.bus_alert_outlined,
                  title: 'Transport',
                  value: transportAvailable == null
                      ? 'Not specified'
                      : (transportAvailable! ? 'Available' : 'Not Available'),
                ),
                _buildInfoCard(
                  icon: Icons.groups_outlined,
                  title: 'Maximum',
                  value: maxStudents ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.account_balance_outlined,
                  title: 'Affiliation',
                  value: affiliation ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.computer_outlined,
                  title: 'Smart Class',
                  value: smartClassAvailable == null
                      ? 'Not specified'
                      : (smartClassAvailable! ? 'Available' : 'Not Available'),
                ),
                _buildInfoCard(
                  icon: Icons.child_care_outlined,
                  title: 'Age Range',
                  value: ageRange ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.calendar_today_outlined,
                  title: 'Established',
                  value: establishedYear ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.sports_basketball_outlined,
                  title: 'Indoor',
                  value: hasIndoorFacilities == null
                      ? 'Not specified'
                      : (hasIndoorFacilities! ? 'Yes' : 'No'),
                ),
                _buildInfoCard(
                  icon: Icons.person_outline,
                  title: 'Student Ratio',
                  value: studentTeacherRatio ?? 'Not specified',
                ),
                _buildInfoCard(
                  icon: Icons.nature_outlined,
                  title: 'Outdoor',
                  value: hasOutdoorFacilities == null
                      ? 'Not specified'
                      : (hasOutdoorFacilities! ? 'Yes' : 'No'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Color(0xFFFFF8E1), // Light cream/beige background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.orange.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: Colors.black87,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          Padding(
            padding: EdgeInsets.only(left: 28),
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.orange.shade700,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
