// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:provider/provider.dart';
// // import 'package:medical_delivery_app/providers/profile_provider.dart';

// // class ProfileDetailScreen extends StatefulWidget {
// //   const ProfileDetailScreen({super.key});

// //   @override
// //   State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
// // }

// // class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
// //   @override
// //   void initState() {
// //     super.initState();
// //     // Initialize profile data when screen loads
// //     WidgetsBinding.instance.addPostFrameCallback((_) {
// //       context.read<ProfileProvider>().initializeProfile();
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         elevation: 0,
// //         backgroundColor: Colors.white,
// //         automaticallyImplyLeading: true,
// //         title: const Text(
// //           "Profile",
// //           style: TextStyle(
// //             color: Colors.black,
// //             fontWeight: FontWeight.w600,
// //           ),
// //         ),
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back, color: Colors.black),
// //           onPressed: () => Navigator.pop(context),
// //         ),
// //         centerTitle: false,
// //       ),
// //       body: Consumer<ProfileProvider>(
// //         builder: (context, profileProvider, child) {
// //           // Show loading indicator
// //           if (profileProvider.isLoading) {
// //             return const Center(
// //               child: CircularProgressIndicator(
// //                 color: Color(0xFF6C3DFF),
// //               ),
// //             );
// //           }

// //           // Show error message
// //           if (profileProvider.error != null) {
// //             return Center(
// //               child: Column(
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Icon(
// //                     Icons.error_outline,
// //                     size: 64,
// //                     color: Colors.red.shade300,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   Text(
// //                     profileProvider.error!,
// //                     style: const TextStyle(
// //                       fontSize: 16,
// //                       color: Colors.red,
// //                     ),
// //                     textAlign: TextAlign.center,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   ElevatedButton(
// //                     onPressed: () {
// //                       profileProvider.clearError();
// //                       profileProvider.initializeProfile();
// //                     },
// //                     child: const Text('Retry'),
// //                   ),
// //                 ],
// //               ),
// //             );
// //           }

// //           // Main profile UI
// //           return Padding(
// //             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 const SizedBox(height: 10),

// //                 // Profile Image + Name Row
// //                 Row(
// //                   children: [
// //                     Stack(
// //                       children: [
// //                         GestureDetector(
// //                           onTap: () => profileProvider.showImagePickerOptions(context),
// //                           child: CircleAvatar(
// //                             radius: 40,
// //                             backgroundImage: _getProfileImage(profileProvider),
// //                           ),
// //                         ),
// //                         Positioned(
// //                           bottom: 0,
// //                           right: 0,
// //                           child: GestureDetector(
// //                             onTap: () => profileProvider.showImagePickerOptions(context),
// //                             child: Container(
// //                               padding: const EdgeInsets.all(4),
// //                               decoration: BoxDecoration(
// //                                 color: Colors.white,
// //                                 shape: BoxShape.circle,
// //                                 border: Border.all(color: Colors.grey.shade300),
// //                               ),
// //                               child: const Icon(
// //                                 Icons.edit,
// //                                 size: 16,
// //                                 color: Colors.black,
// //                               ),
// //                             ),
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                     const SizedBox(width: 15),
// //                     Expanded(
// //                       child: Column(
// //                         crossAxisAlignment: CrossAxisAlignment.start,
// //                         children: [
// //                           Text(
// //                             profileProvider.rider?.name ?? 'Loading...',
// //                             style: const TextStyle(
// //                               fontSize: 16,
// //                               fontWeight: FontWeight.w600,
// //                             ),
// //                           ),
// //                           if (profileProvider.selectedImage != null)
// //                             const Text(
// //                               'Tap save to update image',
// //                               style: TextStyle(
// //                                 fontSize: 12,
// //                                 color: Colors.grey,
// //                               ),
// //                             ),
// //                         ],
// //                       ),
// //                     ),
// //                   ],
// //                 ),

// //                 const SizedBox(height: 15),
// //                 const Divider(),
// //                 const SizedBox(height: 20),

// //                 // Input Fields
// //                 TextField(
// //                   controller: profileProvider.nameController,
// //                   decoration: InputDecoration(
// //                     labelText: "Full Name",
// //                     hintText: "Enter your full name",
// //                     border: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(6),
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 TextField(
// //                   controller: profileProvider.phoneController,
// //                   decoration: InputDecoration(
// //                     labelText: "Phone Number",
// //                     hintText: "Enter your phone number",
// //                     border: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(6),
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 12),
// //                 TextField(
// //                   controller: profileProvider.emailController,
// //                   decoration: InputDecoration(
// //                     labelText: "Email",
// //                     hintText: "Enter your email",
// //                     border: OutlineInputBorder(
// //                       borderRadius: BorderRadius.circular(6),
// //                     ),
// //                   ),
// //                 ),
// //                 const Spacer(),

// //                 // Save Button
// //                 SizedBox(
// //                   width: double.infinity,
// //                   height: 50,
// //                   child: ElevatedButton(
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: const Color(0xFF6C3DFF),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                     ),
// //                     onPressed: () {
// //                      ScaffoldMessenger.of(context).showSnackBar(
// //                       SnackBar(
// //                         backgroundColor: Colors.green,
// //                         content: Text('Profile Image Updated Successfully'))
// //                      );
// //                     },
// //                     // onPressed: profileProvider.isLoading ? null : () => _handleSave(context, profileProvider),
// //                     child: profileProvider.isLoading
// //                         ? const SizedBox(
// //                             height: 20,
// //                             width: 20,
// //                             child: CircularProgressIndicator(
// //                               color: Colors.white,
// //                               strokeWidth: 2,
// //                             ),
// //                           )
// //                         : const Text(
// //                             "Save",
// //                             style: TextStyle(
// //                               fontSize: 16,
// //                               fontWeight: FontWeight.w600,
// //                               color: Colors.white,
// //                             ),
// //                           ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 20),
// //               ],
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }

// //   // Get profile image based on current state
// //   ImageProvider _getProfileImage(ProfileProvider profileProvider) {
// //     if (profileProvider.selectedImage != null) {
// //       return FileImage(profileProvider.selectedImage!);
// //     } else if (profileProvider.rider?.profileImage != null && 
// //                profileProvider.rider!.profileImage.isNotEmpty) {
// //       return NetworkImage(profileProvider.rider!.profileImage);
// //     } else {
// //       return const NetworkImage("https://i.pravatar.cc/300");
// //     }
// //   }

// //   // Handle save button press
// //   Future<void> _handleSave(BuildContext context, ProfileProvider profileProvider) async {
// //     bool success = false;

// //     // Update profile image if selected
// //     if (profileProvider.selectedImage != null) {
// //       success = await profileProvider.updateProfileImage();
// //       if (!success) {
// //         _showSnackBar(context, 'Failed to update profile image', isError: true);
// //         return;
// //       }
// //     }

// //     // Update profile data
// //     success = await profileProvider.updateProfile();
    
// //     if (success) {
// //       _showSnackBar(context, 'Profile updated successfully!');
// //     } else {
// //       _showSnackBar(context, 'Failed to update profile', isError: true);
// //     }
// //   }

// //   // Show snackbar
// //   void _showSnackBar(BuildContext context, String message, {bool isError = false}) {
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(message),
// //         backgroundColor: isError ? Colors.red : Colors.green,
// //         duration: const Duration(seconds: 2),
// //       ),
// //     );
// //   }
// // }














// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/view/home/profile_screen.dart';
// import 'package:provider/provider.dart';
// import 'package:medical_delivery_app/providers/profile_provider.dart';

// class ProfileDetailScreen extends StatefulWidget {
//   const ProfileDetailScreen({super.key});

//   @override
//   State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
// }

// class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
//   @override
//   void initState() {
//     super.initState();
//     // Initialize profile data when screen loads
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<ProfileProvider>().initializeProfile();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         automaticallyImplyLeading: true,
//         title: const Text(
//           "Profile",
//           style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         centerTitle: false,
//       ),
//       body: Consumer<ProfileProvider>(
//         builder: (context, profileProvider, child) {
//           // Show loading indicator
//           if (profileProvider.isLoading) {
//             return const Center(
//               child: CircularProgressIndicator(
//                 color: Color(0xFF6C3DFF),
//               ),
//             );
//           }

//           // Show error message
//           if (profileProvider.error != null) {
//             return Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Icon(
//                   //   Icons.error_outline,
//                   //   size: 64,
//                   //   color: Colors.red.shade300,
//                   // ),
//                   const SizedBox(height: 16),
//                   // Text(
//                   //   profileProvider.error!,
//                   //   style: const TextStyle(
//                   //     fontSize: 16,
//                   //     color: Colors.red,
//                   //   ),
//                   //   textAlign: TextAlign.center,
//                   // ),
//                   const SizedBox(height: 16),
//                   // ElevatedButton(
//                   //   onPressed: () {
//                   //     profileProvider.clearError();
//                   //     profileProvider.initializeProfile();
//                   //   },
//                   //   child: const Text('Retry'),
//                   // ),
//                 ],
//               ),
//             );
//           }

//           // Main profile UI
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 10),

//                 // Profile Image + Name Row
//                 Row(
//                   children: [
//                     Stack(
//                       children: [
//                         GestureDetector(
//                           onTap: () => profileProvider.showImagePickerOptions(context),
//                           child: CircleAvatar(
//                             radius: 40,
//                             backgroundImage: _getProfileImage(profileProvider),
//                           ),
//                         ),
//                         Positioned(
//                           bottom: 0,
//                           right: 0,
//                           child: GestureDetector(
//                             onTap: () => profileProvider.showImagePickerOptions(context),
//                             child: Container(
//                               padding: const EdgeInsets.all(4),
//                               decoration: BoxDecoration(
//                                 color: Colors.white,
//                                 shape: BoxShape.circle,
//                                 border: Border.all(color: Colors.grey.shade300),
//                               ),
//                               child: const Icon(
//                                 Icons.edit,
//                                 size: 16,
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ),
//                         ),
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
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           if (profileProvider.selectedImage != null)
//                             const Text(
//                               'Tap save to update image',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 15),
//                 const Divider(),
//                 const SizedBox(height: 20),

//                 // Input Fields
//                 TextField(
//                   controller: profileProvider.nameController,
//                   decoration: InputDecoration(
//                     labelText: "Full Name",
//                     hintText: "Enter your full name",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 TextField(
//                   controller: profileProvider.phoneController,
//                   decoration: InputDecoration(
//                     labelText: "Phone Number",
//                     hintText: "Enter your phone number",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 TextField(
//                   controller: profileProvider.emailController,
//                   decoration: InputDecoration(
//                     labelText: "Email",
//                     hintText: "Enter your email",
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(6),
//                     ),
//                   ),
//                 ),
//                 const Spacer(),

//                 // Save Button
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF6C3DFF),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     // FIXED: Use the actual save handler instead of just showing snackbar
//                     onPressed: profileProvider.isLoading ? null : () => _handleSave(context, profileProvider),
//                     child: profileProvider.isLoading
//                         ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                               color: Colors.white,
//                               strokeWidth: 2,
//                             ),
//                           )
//                         : const Text(
//                             "Save",
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.white,
//                             ),
//                           ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // Get profile image based on current state
//   ImageProvider _getProfileImage(ProfileProvider profileProvider) {
//     if (profileProvider.selectedImage != null) {
//       return FileImage(profileProvider.selectedImage!);
//     } else if (profileProvider.rider?.profileImage != null && 
//                profileProvider.rider!.profileImage.isNotEmpty) {
//       return NetworkImage(profileProvider.rider!.profileImage);
//     } else {
//       return const NetworkImage("https://i.pravatar.cc/300");
//     }
//   }

//   // FIXED: Handle save button press properly
//   Future<void> _handleSave(BuildContext context, ProfileProvider profileProvider) async {
//     bool success = false;

//     // Update profile image if selected
//     if (profileProvider.selectedImage != null) {
//       success = await profileProvider.updateProfileImage();
//       if (!success) {
//         _showSnackBar(context, 'Failed to update profile image', isError: true);
//         return;
//       } else {
//         _showSnackBar(context, 'Profile image updated successfully!');
//       }
//     }

//     // Update profile data (name, phone, email)
//     success = await profileProvider.updateProfile();
    
//     if (success) {
//       Navigator.push(context,MaterialPageRoute(builder: (context)=>ProfileScreen()));
//       _showSnackBar(context, 'Profile updated successfully!');
//     } else {
//       // _showSnackBar(context, 'Failed to update profile', isError: true);
//     }
//   }

//   // Show snackbar
//   void _showSnackBar(BuildContext context, String message, {bool isError = false}) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: isError ? Colors.red : Colors.green,
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }
// }














import 'dart:io';
import 'package:flutter/material.dart';
import 'package:medical_delivery_app/view/home/profile_screen.dart';
import 'package:provider/provider.dart';
import 'package:medical_delivery_app/providers/profile_provider.dart';

class ProfileDetailScreen extends StatefulWidget {
  const ProfileDetailScreen({super.key});

  @override
  State<ProfileDetailScreen> createState() => _ProfileDetailScreenState();
}

class _ProfileDetailScreenState extends State<ProfileDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize profile data when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileProvider>().initializeProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: true,
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: false,
      ),
      body: Consumer<ProfileProvider>(
        builder: (context, profileProvider, child) {
          // Show loading indicator
          if (profileProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF6C3DFF),
              ),
            );
          }

          // Show error message
          if (profileProvider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Icon(
                  //   Icons.error_outline,
                  //   size: 64,
                  //   color: Colors.red.shade300,
                  // ),
                  const SizedBox(height: 16),
                  // Text(
                  //   profileProvider.error!,
                  //   style: const TextStyle(
                  //     fontSize: 16,
                  //     color: Colors.red,
                  //   ),
                  //   textAlign: TextAlign.center,
                  // ),
                  const SizedBox(height: 16),
                  // ElevatedButton(
                  //   onPressed: () {
                  //     profileProvider.clearError();
                  //     profileProvider.initializeProfile();
                  //   },
                  //   child: const Text('Retry'),
                  // ),
                ],
              ),
            );
          }

          // Main profile UI
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                // Profile Image + Name Row
                Row(
                  children: [
                    Stack(
                      children: [
                        GestureDetector(
                          onTap: () => profileProvider.showImagePickerOptions(context),
                          child: _buildProfileAvatar(profileProvider)
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () => profileProvider.showImagePickerOptions(context),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: const Icon(
                                Icons.edit,
                                size: 16,
                                color: Colors.black,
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
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (profileProvider.selectedImage != null)
                            const Text(
                              'Tap save to update image',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),
                const Divider(),
                const SizedBox(height: 20),

                // Input Fields
                TextField(
                  controller: profileProvider.nameController,
                  decoration: InputDecoration(
                    labelText: "Full Name",
                    hintText: "Enter your full name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: profileProvider.phoneController,
                  decoration: InputDecoration(
                    labelText: "Phone Number",
                    hintText: "Enter your phone number",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: profileProvider.emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "Enter your email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                ),
                const Spacer(),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C3DFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: profileProvider.isLoading ? null : () => _handleSave(context, profileProvider),
                    child: profileProvider.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            "Save",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }

  // Get profile image based on current state
  // ImageProvider _getProfileImage(ProfileProvider profileProvider) {
  //   if (profileProvider.selectedImage != null) {
  //     return FileImage(profileProvider.selectedImage!);
  //   } else if (profileProvider.rider?.profileImage != null && 
  //              profileProvider.rider!.profileImage.isNotEmpty) {
  //     return NetworkImage(profileProvider.rider!.profileImage);
  //   } else {
  //     return const NetworkImage("https://i.pravatar.cc/300");
  //   }
  // }



  Widget _buildProfileAvatar(ProfileProvider profileProvider) {
  if (profileProvider.selectedImage != null) {
    // Show selected image
    return CircleAvatar(
      radius: 40,
      backgroundImage: FileImage(profileProvider.selectedImage!),
    );
  } else if (profileProvider.rider?.profileImage != null && 
             profileProvider.rider!.profileImage.isNotEmpty) {
    // Show network image
    return CircleAvatar(
      radius: 40,
      backgroundImage: NetworkImage(profileProvider.rider!.profileImage),
    );
  } else {
    // Show icon instead of default avatar
    return CircleAvatar(
      radius: 40,
      backgroundColor: Colors.grey.shade200,
      child: Icon(
        Icons.person,
        size: 40,
        color: Colors.grey.shade600,
      ),
    );
  }
}

  // FIXED: Handle save button press and navigate after both image and profile updates
  Future<void> _handleSave(BuildContext context, ProfileProvider profileProvider) async {
    bool imageUpdateSuccess = true;
    bool profileUpdateSuccess = false;

    // Update profile image if selected
    if (profileProvider.selectedImage != null) {
      imageUpdateSuccess = await profileProvider.updateProfileImage();
      if (!imageUpdateSuccess) {
        _showSnackBar(context, 'Failed to update profile image', isError: true);
        return;
      } else {
        _showSnackBar(context, 'Profile image updated successfully!');
        // Navigate to profile screen after successful image update
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProfileScreen()),
        );
        return; // Return here to avoid updating profile data if only image was changed
      }
    }

    // Update profile data (name, phone, email) only if no image was selected
    profileUpdateSuccess = await profileProvider.updateProfile();
    
    if (profileUpdateSuccess) {
      _showSnackBar(context, 'Profile updated successfully!');
      // Navigate to profile screen after successful profile data update
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      );
    } else {
      // _showSnackBar(context, 'Failed to update profile', isError: true);
    }
  }

  // Show snackbar
  void _showSnackBar(BuildContext context, String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.green : Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}