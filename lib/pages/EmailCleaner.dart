import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EmailCleanerPage extends StatelessWidget {
  const EmailCleanerPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back Arrow
              IconButton(
                icon: Icon(Icons.arrow_back_ios, size: screenWidth * 0.06),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: screenHeight * 0.01),

              // Title
              Text(
                'Email Cleaner',
                style: GoogleFonts.inter(
                  fontSize: screenWidth * 0.06,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: screenHeight * 0.025),

              // Illustration
              Center(
                child: Image.asset(
                  'assets/images/email_cleaner.png',
                  height: screenHeight * 0.25,
                ),
              ),
              SizedBox(height: screenHeight * 0.04),

              // Description
              Text(
                'Lorem ipsum is a dummy or placeholder text commonly used in graphic design, publishing, testing, and web development.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: screenWidth * 0.035,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: screenHeight * 0.01),

              // Privacy Policy Link
              Center(
                child: TextButton(
                  onPressed: () {
                    // Open Privacy Policy
                  },
                  child: Text(
                    'Privacy Policies',
                    style: GoogleFonts.inter(
                      color: const Color(0xFF4F83E9),
                      fontWeight: FontWeight.w500,
                      fontSize: screenWidth * 0.035,
                    ),
                  ),
                ),
              ),
              const Spacer(),

              // Google Sign-in Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F83E9),
                    padding: EdgeInsets.symmetric(vertical: screenHeight * 0.018),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: Image.asset(
                    'assets/images/google_logo.png',
                    height: screenHeight * 0.045,
                  ),
                  label: Text(
                    'Sign in with Google',
                    style: GoogleFonts.inter(
                      fontSize: screenWidth * 0.06,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () {
                    // Handle Google Sign-In
                  },
                ),
              ),
              SizedBox(height: screenHeight * 0.025),
            ],
          ),
        ),
      ),
    );
  }
}
