// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';
// import 'package:medical_delivery_app/view/auth/splash_screen.dart';
// import 'package:medical_delivery_app/view/home/history_screen.dart';
// import 'package:medical_delivery_app/view/profile/profile_detail_screen.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});



//     Future<void> _logout(BuildContext context) async {
//     final result = await SharedPreferenceService.clearAllData();
//     if (result) {

//        ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           backgroundColor: Colors.red,
//           content: Text("Logout Successfully")),
//       );
//       // Navigate to login screen and clear navigation stack
//       Navigator.pushAndRemoveUntil(
//         context,
//         MaterialPageRoute(builder: (context) => const SplashScreen()), 
//         (route) => false,
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Logout failed, try again.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text(
//           'Profile',
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 18,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         leading: const Icon(
//           Icons.person_outline,
//           color: Colors.black,
//           size: 24,
//         ),
//       ),
//       body: Column(
//         children: [
//           // Profile Header Section
//           Container(
//             padding: const EdgeInsets.all(20),
//             child: Row(
//               children: [
//                 // Profile Image
//                 Container(
//                   width: 60,
//                   height: 60,
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color: Colors.grey[300],
//                     image: const DecorationImage(
//                       image: AssetImage('assets/profileimage.png'), 
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 15),
//                 Expanded(
//                   child: Row(
//                     children: [
//                       const Text(
//                         'K. Narasimha varma',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black,
//                         ),
//                       ),
//                       const SizedBox(width: 8),
//                       // Icon(
//                       //   Icons.edit,
//                       //   size: 16,
//                       //   color: Colors.grey[600],
//                       // ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           Divider(),
          
//           const SizedBox(height: 10),
          
//           // Menu Items
//           _buildMenuItem(
//             icon: Icons.person,
//             iconColor: Colors.blue,
//             title: 'Profile',
//             onTap: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context)=>ProfileDetailScreen()));
//             },
//           ),
          
//           _buildMenuItem(
//             icon: Icons.history,
//             iconColor: Colors.black,
//             title: 'Orders History',
//             onTap: () {
//               Navigator.push(context, MaterialPageRoute(builder: (context)=>HistoryScreen()));
//             },
//           ),
          
//           // Support & Settings Header
//           Padding(
//             padding: const EdgeInsets.only(left: 20, top: 20, bottom: 10),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Support & Settings',
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey[600],
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ),
          
//           _buildMenuItem(
//             icon: Icons.privacy_tip_outlined,
//             iconColor: Colors.orange,
//             title: 'Privacy Policy',
//             onTap: () {},
//           ),
          
//           _buildMenuItem(
//             icon: Icons.info_outline,
//             iconColor: Colors.cyan,
//             title: 'About Us',
//             onTap: () {},
//           ),
          
//           _buildMenuItem(
//             icon: Icons.help_outline,
//             iconColor: Colors.blue,
//             title: 'Help',
//             onTap: () {},
//           ),
          
//           _buildMenuItem(
//             icon: Icons.logout,
//             iconColor: Colors.purple,
//             title: 'Logout',
//             onTap: ()=>_logout(context),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMenuItem({
//     required IconData icon,
//     required Color iconColor,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8),
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
//           decoration: BoxDecoration(
//             border: Border(
//               bottom: BorderSide(
//                 color: Colors.grey[200]!,
//                 width: 0.5,
//               ),
//             ),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 32,
//                 height: 32,
//                 decoration: BoxDecoration(
//                   color: iconColor.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Icon(
//                   icon,
//                   color: iconColor,
//                   size: 18,
//                 ),
//               ),
//               const SizedBox(width: 15),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               ),
//               Icon(
//                 Icons.chevron_right,
//                 color: const Color.fromARGB(255, 0, 0, 0),
//                 size: 25,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }















// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/utils/helper_function.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/providers/profile_provider.dart';
// import 'package:medical_delivery_app/view/auth/splash_screen.dart';
// import 'package:medical_delivery_app/view/home/history_screen.dart';
// import 'package:medical_delivery_app/view/profile/profile_detail_screen.dart';

// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   @override
//   void initState() {
//     super.initState();
//     // Initialize profile data when screen loads
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<ProfileProvider>().initializeProfile();
//     });
//   }

//   Future<void> _logout(BuildContext context) async {
//     // Show confirmation dialog
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Confirm Logout'),
//         content: const Text('Are you sure you want to logout?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context, false),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context, true),
//             style: TextButton.styleFrom(foregroundColor: Colors.red),
//             child: const Text('Logout'),
//           ),
//         ],
//       ),
//     );

//     if (confirmed == true) {
//       final result = await SharedPreferenceService.clearAllData();
//       if (result) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               backgroundColor: Colors.green,
//               content: Text("Logout Successfully"),
//             ),
//           );
//           // Navigate to splash screen and clear navigation stack
//           Navigator.pushAndRemoveUntil(
//             context,
//             MaterialPageRoute(builder: (context) => const SplashScreen()),
//             (route) => false,
//           );
//         }
//       } else {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               backgroundColor: Colors.red,
//               content: Text("Logout failed, try again."),
//             ),
//           );
//         }
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: const Text(
//           'Profile',
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 18,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         leading: const Icon(
//           Icons.person_outline,
//           color: Colors.black,
//           size: 24,
//         ),
//       ),
//       body: Column(
//         children: [
//           // Profile Header Section
//           Consumer<ProfileProvider>(
//             builder: (context, profileProvider, child) {
//               return Container(
//                 padding: const EdgeInsets.all(20),
//                 child: Row(
//                   children: [
//                     // Profile Image
//                     Stack(
//                       children: [
//                         Container(
//                           width: 60,
//                           height: 60,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: Colors.grey[300],
//                             image: DecorationImage(
//                               image: _getProfileImage(profileProvider),
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                         // Loading indicator overlay
//                         if (profileProvider.isLoading)
//                           Container(
//                             width: 60,
//                             height: 60,
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               color: Colors.black.withOpacity(0.3),
//                             ),
//                             child: const Center(
//                               child: SizedBox(
//                                 width: 20,
//                                 height: 20,
//                                 child: CircularProgressIndicator(
//                                   color: Colors.white,
//                                   strokeWidth: 2,
//                                 ),
//                               ),
//                             ),
//                           ),
//                       ],
//                     ),
//                     const SizedBox(width: 15),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             profileProvider.rider?.name ?? 'Loading...',
//                             style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.black,
//                             ),
//                           ),
//                           if (profileProvider.rider?.email != null &&
//                               profileProvider.rider!.email.isNotEmpty)
//                             Text(
//                               profileProvider.rider!.email,
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: Colors.grey[600],
//                               ),
//                             ),
//                           // Show error if any
//                           if (profileProvider.error != null)
//                             GestureDetector(
//                               onTap: () {
//                                 profileProvider.clearError();
//                                 profileProvider.initializeProfile();
//                               },
//                               // child: Text(
//                               //   'Tap to retry',
//                               //   style: TextStyle(
//                               //     fontSize: 12,
//                               //     color: Colors.red[600],
//                               //     decoration: TextDecoration.underline,
//                               //   ),
//                               // ),
//                             ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),

//           const Divider(),
//           const SizedBox(height: 10),

//           // Menu Items
//           _buildMenuItem(
//             icon: Icons.person,
//             iconColor: Colors.blue,
//             title: 'Profile',
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const ProfileDetailScreen(),
//                 ),
//               );
//             },
//           ),

//           _buildMenuItem(
//             icon: Icons.history,
//             iconColor: Colors.black,
//             title: 'Orders History',
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const HistoryScreen(),
//                 ),
//               );
//             },
//           ),

//           // Support & Settings Header
//           Padding(
//             padding: const EdgeInsets.only(left: 20, top: 20, bottom: 10),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Support & Settings',
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: Colors.grey[600],
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ),

//           _buildMenuItem(
//             icon: Icons.privacy_tip_outlined,
//             iconColor: Colors.orange,
//             title: 'Privacy Policy',
//             onTap: () {},
//           ),

//           _buildMenuItem(
//             icon: Icons.info_outline,
//             iconColor: Colors.cyan,
//             title: 'About Us',
//             onTap: () {},
//           ),

//           _buildMenuItem(
//             icon: Icons.help_outline,
//             iconColor: Colors.blue,
//             title: 'Help',
//             onTap: () {},
//           ),

//           _buildMenuItem(
//             icon: Icons.logout,
//             iconColor: Colors.purple,
//             title: 'Logout',
//             onTap: () => _logout(context),
//           ),
//         ],
//       ),
//     );
//   }

//   // Get profile image based on current state
//   ImageProvider _getProfileImage(ProfileProvider profileProvider) {
//     if (profileProvider.rider?.profileImage != null &&
//         profileProvider.rider!.profileImage.isNotEmpty) {
//       return NetworkImage(profileProvider.rider!.profileImage);
//     } else {
//       // Fallback to asset image or default avatar
//       return const AssetImage('assets/profileimage.png');
//       // Alternatively, you can use a default network image:
//       // return const NetworkImage("https://i.pravatar.cc/300");
//     }
//   }

//   Widget _buildMenuItem({
//     required IconData icon,
//     required Color iconColor,
//     required String title,
//     required VoidCallback onTap,
//   }) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8),
//         child: Container(
//           padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
//           decoration: BoxDecoration(
//             border: Border(
//               bottom: BorderSide(
//                 color: Colors.grey[200]!,
//                 width: 0.5,
//               ),
//             ),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 32,
//                 height: 32,
//                 decoration: BoxDecoration(
//                   color: iconColor.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Icon(
//                   icon,
//                   color: iconColor,
//                   size: 18,
//                 ),
//               ),
//               const SizedBox(width: 15),
//               Expanded(
//                 child: Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               ),
//               const Icon(
//                 Icons.chevron_right,
//                 color: Color.fromARGB(255, 0, 0, 0),
//                 size: 25,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }










import 'package:flutter/material.dart';
import 'package:medical_delivery_app/utils/helper_function.dart';
import 'package:medical_delivery_app/view/documents/document_screen.dart';
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/providers/profile_provider.dart';
import 'package:medical_delivery_app/view/auth/splash_screen.dart';
import 'package:medical_delivery_app/view/home/history_screen.dart';
import 'package:medical_delivery_app/view/profile/profile_detail_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize profile data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileProvider>().initializeProfile();
    });
  }

  Future<void> _logout(BuildContext context) async {
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      try {
        final result = await SharedPreferenceService.clearAllData();
        if (result) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.green,
                content: Text("Logout Successfully"),
              ),
            );
            
            // Add a small delay before navigation to ensure snackbar is shown
            await Future.delayed(const Duration(milliseconds: 500));
            
            if (mounted) {
              // Navigate to splash screen and clear navigation stack
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const SplashScreen(),
                  // settings: const RouteSettings(name: '/splash'),
                ),
                (route) => false,
              );
            }
          }
        } else {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Colors.red,
                content: Text("Logout failed, try again."),
              ),
            );
          }
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Colors.red,
              content: Text("An error occurred during logout."),
            ),
          );
        }
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        leading: const Icon(
          Icons.person_outline,
          color: Colors.black,
          size: 24,
        ),
      ),
      // FIX: Wrap the body in SingleChildScrollView to handle overflow and infinite height
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header Section
            Consumer<ProfileProvider>(
              builder: (context, profileProvider, child) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      // Profile Image
                      Stack(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey[300],
                              image: DecorationImage(
                                image: _getProfileImage(profileProvider),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          // Loading indicator overlay
                          if (profileProvider.isLoading)
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black.withOpacity(0.3),
                              ),
                              child: const Center(
                                child: SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profileProvider.rider?.name ?? 'Loading...',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                            if (profileProvider.rider?.email != null &&
                                profileProvider.rider!.email.isNotEmpty)
                              Text(
                                profileProvider.rider!.email,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                              ),
                            // Show error if any
                            if (profileProvider.error != null)
                              GestureDetector(
                                onTap: () {
                                  profileProvider.clearError();
                                  profileProvider.initializeProfile();
                                },
                                // child: Text(
                                //   'Tap to retry',
                                //   style: TextStyle(
                                //     fontSize: 12,
                                //     color: Colors.red[600],
                                //     decoration: TextDecoration.underline,
                                //   ),
                                // ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const Divider(),
            const SizedBox(height: 10),

            // Menu Items
            _buildMenuItem(
              icon: Icons.person,
              iconColor: Colors.blue,
              title: 'Profile',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfileDetailScreen(),
                  ),
                );
              },
            ),

            _buildMenuItem(
              icon: Icons.history,
              iconColor: Colors.black,
              title: 'Orders History',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HistoryScreen(),
                  ),
                );
              },
            ),

            // Support & Settings Header
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 20, bottom: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Support & Settings',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            _buildMenuItem(
              icon: Icons.privacy_tip_outlined,
              iconColor: Colors.orange,
              title: 'Privacy Policy',
              onTap: () {},
            ),

            _buildMenuItem(
              icon: Icons.info_outline,
              iconColor: Colors.cyan,
              title: 'About Us',
              onTap: () {},
            ),

            _buildMenuItem(
              icon: Icons.help_outline,
              iconColor: Colors.blue,
              title: 'Help',
              onTap: () {},
            ),

               _buildMenuItem(
              icon: Icons.article,
              iconColor: Colors.blue,
              title: 'Documents',
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=>DocumentScreen()));
              },
            ),

            _buildMenuItem(
              icon: Icons.logout,
              iconColor: Colors.purple,
              title: 'Logout',
              onTap: () => _logout(context),
            ),

            // Add some bottom padding for better scrolling experience
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Get profile image based on current state
  ImageProvider _getProfileImage(ProfileProvider profileProvider) {
    if (profileProvider.rider?.profileImage != null &&
        profileProvider.rider!.profileImage.isNotEmpty) {
      return NetworkImage(profileProvider.rider!.profileImage);
    } else {
      // Fallback to asset image or default avatar
      return const AssetImage('assets/profileimage.png');
      // Alternatively, you can use a default network image:
      // return const NetworkImage("https://i.pravatar.cc/300");
    }
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 0),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: Colors.grey[200]!,
                width: 0.5,
              ),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 18,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: Color.fromARGB(255, 0, 0, 0),
                size: 25,
              ),
            ],
          ),
        ),
      ),
    );
  }
}