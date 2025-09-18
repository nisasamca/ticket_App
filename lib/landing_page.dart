import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(height:270,
                        width: 270,
                        decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('images/landingpage.png'),
                          ),
                        ),
                      ),
              SizedBox(height: 50),
              Container( height:270,
                        width: 270,
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(40),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "Ticketing App",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(height: 35),
                            Text(
                              "Membantu anda untuk managemen pembelian Tiket agar lebih efisien",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                color: Colors.grey[600],
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 40),
                            // Container(
                            //   height: 50,
                            //   width: double.infinity,
                            //   decoration: BoxDecoration(
                            //     color: Colors.blue,
                            //     borderRadius: BorderRadius.circular(30),
                            //   ),
                            //   child: Center(
                            //     child: Text(
                            //       "Get Started",
                            //       style: TextStyle(
                            //         color: Colors.white,
                            //         fontSize: 20,
                            //         fontWeight: FontWeight.w500,
                            //       ),
                            //     ),
                            //   ),
                            // )
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/dashboard');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),  
                                )
                                ),
                              child: Center(
                                child: Text(
                                "Get Started",
                                style: GoogleFonts.poppins( 
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                                )
                              ),
                            ),
                          ],
                        )
                        )
            ],
          ),
        ),
      )
      
      );
  }
}