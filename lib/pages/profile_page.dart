import 'package:flutter/material.dart';
import '../widgets/top_header.dart';


class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const TopHeader(),
            _buildTitle(),
            _buildAvatar(),
            const SizedBox(height: 20),
            _buildInfoCard("Name", "Sifaul Islam"),
            _buildInfoCard("Student ID", "2211239"),
            _buildInfoCard("Email", "221239@iub.edu.bd"),
            _buildBioCard(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

Widget _buildTitle() {
  return const Padding(
    padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
    child: Text(
      "User Profile",
      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    ),
  );
}

Widget _buildAvatar() {
  return Container(
    width: 90,
    height: 90,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: const Color.fromARGB(255, 185, 215, 240), width:3),
    ),
    child: ClipOval(
      child: Image.asset(
        'assets/images/dp.jpg',
        width: 90,
        height: 90,
        fit: BoxFit.cover,
      ),
    ),
  );
}

Widget _buildInfoCard(String label, String value) {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 8,
          spreadRadius: 1,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    ),
  );
}

Widget _buildBioCard() {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.all(16),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
       boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 8,
          spreadRadius: 1,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Bio / Story", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        SizedBox(height: 8),
        Text(
          "I’m a Computer Science and Engineering student with a passion for technology, design, and creative problem-solving. I enjoy working on web development, software projects, graphic design, video editing, and motion graphics. I’m currently focused on improving my development skills, building practical projects, and exploring how technology can be used to solve real-world problems.",
          
          style: TextStyle(fontStyle: FontStyle.italic, color: Colors.black87, height: 1.4),
        ),
      ],
    ),
  );
}
