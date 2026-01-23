// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/providers/login_provider.dart';
// import 'package:medical_delivery_app/view/auth/forgot_password_screen.dart';
// import 'package:medical_delivery_app/view/auth/signup_screen.dart';
// import 'package:medical_delivery_app/view/home/navbar_screen.dart';
// import 'package:provider/provider.dart';
// // Import your provider and models here
// // import 'package:medical_delivery_app/providers/login_provider.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen>
//     with TickerProviderStateMixin {
//   late AnimationController _fadeController;
//   late AnimationController _slideController;
//   late AnimationController _buttonController;

//   late Animation<double> _fadeAnimation;
//   late Animation<Offset> _slideAnimation;
//   late Animation<double> _buttonAnimation;

//   bool _isPasswordVisible = false;

//   // Controllers for text fields
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();

  


//   @override
// void initState() {
//   super.initState();

//   WidgetsBinding.instance.addPostFrameCallback((_) {
//     if (mounted) {
//       context.read<LoginProvider>().loadSavedRiderData();
//     }
//   });

//   _fadeController = AnimationController(
//     duration: const Duration(milliseconds: 1000),
//     vsync: this,
//   );

//   _slideController = AnimationController(
//     duration: const Duration(milliseconds: 800),
//     vsync: this,
//   );

//   _buttonController = AnimationController(
//     duration: const Duration(milliseconds: 600),
//     vsync: this,
//   );

//   _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//     CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
//   );

//   _slideAnimation =
//       Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
//         CurvedAnimation(parent: _slideController, curve: Curves.easeOutBack),
//       );

//   _buttonAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//     CurvedAnimation(parent: _buttonController, curve: Curves.elasticOut),
//   );

//   // Start animations safely
//   _fadeController.forward();

//   Future.delayed(const Duration(milliseconds: 300), () {
//     if (mounted) _slideController.forward();
//   });

//   Future.delayed(const Duration(milliseconds: 800), () {
//     if (mounted) _buttonController.forward();
//   });
// }


//   @override
//   void dispose() {
//     _fadeController.dispose();
//     _slideController.dispose();
//     _buttonController.dispose();
//     _phoneController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   void _handleLogin() async {
//     if (_formKey.currentState!.validate()) {
//       final loginProvider = context.read<LoginProvider>();

//       final success = await loginProvider.login(
//         context,
//         _phoneController.text.trim(),
//         _passwordController.text.trim(),
//       );

//       if (success) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: [
//                 Icon(Icons.check_circle, color: Colors.white, size: 20),
//                 SizedBox(width: 8),
//                 Text('Login Successful!'),
//               ],
//             ),
//             backgroundColor: Colors.green,
//             behavior: SnackBarBehavior.floating,
//             duration: Duration(seconds: 2),
//           ),
//         );
//         // Navigate to home screen on successful login
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => NavbarScreen()),
//         );
//       } else {
//         // Show error message
//         ScaffoldMessenger.of(context).showSnackBar(

//           // SnackBar(
//           //   content: Text('Password Not correct'),
//           //   backgroundColor: Colors.red,
//           //   behavior: SnackBarBehavior.floating,
//           // ),

//           SnackBar(
//             content: Text(loginProvider.errorMessage),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//     }
//   }

//   String? _validatePhone(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Please enter your phone number';
//     }
//     if (value.length != 10) {
//       return 'Phone number must be 10 digits';
//     }
//     if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
//       return 'Phone number must contain only digits';
//     }
//     return null;
//   }

//   String? _validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Please enter your password';
//     }
//     if (value.length < 4) {
//       return 'Password must be at least 4 characters';
//     }
//     return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Consumer<LoginProvider>(
//           builder: (context, loginProvider, child) {
//             // Auto navigate if already logged in
//             if (loginProvider.loginState == LoginState.success &&
//                 loginProvider.rider != null) {
//               WidgetsBinding.instance.addPostFrameCallback((_) {
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (context) => NavbarScreen()),
//                 );
//               });
//             }

//             return Form(
//               key: _formKey,
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                 child: ConstrainedBox(
//                   constraints: BoxConstraints(
//                     minHeight:
//                         MediaQuery.of(context).size.height -
//                         MediaQuery.of(context).padding.top -
//                         MediaQuery.of(context).padding.bottom,
//                   ),
//                   child: IntrinsicHeight(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         const SizedBox(height: 60),

//                         // Illustration with fade animation
//                         FadeTransition(
//                           opacity: _fadeAnimation,
//                           child: SlideTransition(
//                             position: _slideAnimation,
//                             child: Container(
//                               height: 250,
//                               width: double.infinity,
//                               child: Image.asset(
//                                 'assets/splashimage.png',
//                                 fit: BoxFit.contain,
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 40),

//                         // Welcome Back Title with slide animation
//                         SlideTransition(
//                           position: _slideAnimation,
//                           child: FadeTransition(
//                             opacity: _fadeAnimation,
//                             child: const Text(
//                               'Welcome Back',
//                               style: TextStyle(
//                                 fontSize: 28,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 8),

//                         // Subtitle with delayed animation
//                         SlideTransition(
//                           position: _slideAnimation,
//                           child: FadeTransition(
//                             opacity: _fadeAnimation,
//                             child: const Text(
//                               'Hey! Good to see you again',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 color: Colors.grey,
//                                 fontWeight: FontWeight.w400,
//                               ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 40),

//                         // Mobile Number Field with animation
//                         SlideTransition(
//                           position: _slideAnimation,
//                           child: FadeTransition(
//                             opacity: _fadeAnimation,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Mobile Number',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w500,
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 TextFormField(
//                                   controller: _phoneController,
//                                   keyboardType: TextInputType.phone,
//                                   validator: _validatePhone,
//                                   decoration: InputDecoration(
//                                     hintText: 'Enter your Mobile Number',
//                                     hintStyle: const TextStyle(
//                                       color: Colors.grey,
//                                       fontSize: 14,
//                                     ),
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.grey,
//                                         width: 1,
//                                       ),
//                                     ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.grey,
//                                         width: 1,
//                                       ),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.blue,
//                                         width: 2,
//                                       ),
//                                     ),
//                                     errorBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.red,
//                                         width: 1,
//                                       ),
//                                     ),
//                                     focusedErrorBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.red,
//                                         width: 2,
//                                       ),
//                                     ),
//                                     contentPadding: const EdgeInsets.symmetric(
//                                       horizontal: 16,
//                                       vertical: 16,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 20),

//                         // Password Field with animation
//                         SlideTransition(
//                           position: _slideAnimation,
//                           child: FadeTransition(
//                             opacity: _fadeAnimation,
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 const Text(
//                                   'Password',
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w500,
//                                     color: Colors.black,
//                                   ),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 TextFormField(
//                                   controller: _passwordController,
//                                   obscureText: !_isPasswordVisible,
//                                   validator: _validatePassword,
//                                   decoration: InputDecoration(
//                                     hintText: 'Enter your Password',
//                                     hintStyle: const TextStyle(
//                                       color: Colors.grey,
//                                       fontSize: 14,
//                                     ),
//                                     border: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.grey,
//                                         width: 1,
//                                       ),
//                                     ),
//                                     enabledBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.grey,
//                                         width: 1,
//                                       ),
//                                     ),
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.blue,
//                                         width: 2,
//                                       ),
//                                     ),
//                                     errorBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.red,
//                                         width: 1,
//                                       ),
//                                     ),
//                                     focusedErrorBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(8),
//                                       borderSide: const BorderSide(
//                                         color: Colors.red,
//                                         width: 2,
//                                       ),
//                                     ),
//                                     suffixIcon: GestureDetector(
//                                       onTap: () {
//                                         setState(() {
//                                           _isPasswordVisible =
//                                               !_isPasswordVisible;
//                                         });
//                                       },
//                                       child: Icon(
//                                         _isPasswordVisible
//                                             ? Icons.visibility
//                                             : Icons.visibility_off,
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                     contentPadding: const EdgeInsets.symmetric(
//                                       horizontal: 16,
//                                       vertical: 16,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 16),

//                         // Forgot Password with animation
//                         SlideTransition(
//                           position: _slideAnimation,
//                           child: FadeTransition(
//                             opacity: _fadeAnimation,
//                             child: Align(
//                               alignment: Alignment.centerRight,
//                               child: TextButton(
//                                 onPressed: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) =>
//                                           ResetPasswordScreen(),
//                                     ),
//                                   );
//                                 },
//                                 child: const Text(
//                                   'Forgot Your Password?',
//                                   style: TextStyle(
//                                     color: Colors.grey,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w400,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),

//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Text("Don't have an account? "),
//                             GestureDetector(
//                               onTap: () {
//                                 // Navigate to signup screen here
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) => SignupScreen(),
//                                   ),
//                                 );
//                               },
//                               child: const Text(
//                                 "Signup",
//                                 style: TextStyle(
//                                   color: Colors.blue, // clickable color
//                                   fontWeight: FontWeight.bold,
//                                   decoration: TextDecoration.underline,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 14),

//                         const Spacer(),

//                         // Error message display
//                         // if (loginProvider.loginState == LoginState.error)
//                         //   Container(
//                         //     margin: const EdgeInsets.only(bottom: 16),
//                         //     padding: const EdgeInsets.all(12),
//                         //     decoration: BoxDecoration(
//                         //       color: Colors.red.shade50,
//                         //       borderRadius: BorderRadius.circular(8),
//                         //       border: Border.all(color: Colors.red.shade200),
//                         //     ),
//                         //     child: Row(
//                         //       children: [
//                         //         Icon(
//                         //           Icons.error_outline,
//                         //           color: Colors.red,
//                         //           size: 20,
//                         //         ),
//                         //         const SizedBox(width: 8),
//                         //         Expanded(
//                         //           child: Text(
//                         //             loginProvider.errorMessage,
//                         //             style: TextStyle(
//                         //               color: Colors.red.shade700,
//                         //               fontSize: 14,
//                         //             ),
//                         //           ),
//                         //         ),
//                         //       ],
//                         //     ),
//                         //   ),

//                         // Login Button with scale animation
//                         ScaleTransition(
//                           scale: _buttonAnimation,
//                           child: Container(
//                             width: double.infinity,
//                             height: 52,
//                             child: ElevatedButton(
//                               onPressed:
//                                   loginProvider.loginState == LoginState.loading
//                                   ? null
//                                   : _handleLogin,
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFF6C5CE7),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 elevation: 0,
//                                 disabledBackgroundColor: Colors.grey.shade300,
//                               ),
//                               child:
//                                   loginProvider.loginState == LoginState.loading
//                                   ? const SizedBox(
//                                       height: 20,
//                                       width: 20,
//                                       child: CircularProgressIndicator(
//                                         strokeWidth: 2,
//                                         valueColor:
//                                             AlwaysStoppedAnimation<Color>(
//                                               Colors.white,
//                                             ),
//                                       ),
//                                     )
//                                   : const Text(
//                                       'Login',
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 30),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }















// import 'package:flutter/material.dart';
// import 'package:medical_delivery_app/providers/login_provider.dart';
// import 'package:medical_delivery_app/view/auth/forgot_password_screen.dart';
// import 'package:medical_delivery_app/view/auth/signup_screen.dart';
// import 'package:medical_delivery_app/view/home/navbar_screen.dart';
// import 'package:provider/provider.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   bool _isPasswordVisible = false;

//   // Controllers for text fields
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final _formKey = GlobalKey<FormState>();

//   @override
//   void initState() {
//     super.initState();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) {
//         context.read<LoginProvider>().loadSavedRiderData();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _phoneController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   void _handleLogin() async {
//     if (_formKey.currentState!.validate()) {
//       final loginProvider = context.read<LoginProvider>();

//       final success = await loginProvider.login(
//         context,
//         _phoneController.text.trim(),
//         _passwordController.text.trim(),
//       );

//       if (success) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Row(
//               children: [
//                 Icon(Icons.check_circle, color: Colors.white, size: 20),
//                 SizedBox(width: 8),
//                 Text('Login Successful!'),
//               ],
//             ),
//             backgroundColor: Colors.green,
//             behavior: SnackBarBehavior.floating,
//             duration: Duration(seconds: 2),
//           ),
//         );
//         // Navigate to home screen on successful login
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => NavbarScreen()),
//         );
//       } else {
//         // Show error message
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(loginProvider.errorMessage),
//             backgroundColor: Colors.red,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       }
//     }
//   }

//   String? _validatePhone(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Please enter your phone number';
//     }
//     if (value.length != 10) {
//       return 'Phone number must be 10 digits';
//     }
//     if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
//       return 'Phone number must contain only digits';
//     }
//     return null;
//   }

//   String? _validatePassword(String? value) {
//     if (value == null || value.isEmpty) {
//       return 'Please enter your password';
//     }
//     if (value.length < 4) {
//       return 'Password must be at least 4 characters';
//     }
//     return null;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Consumer<LoginProvider>(
//           builder: (context, loginProvider, child) {
//             // Auto navigate if already logged in
//             if (loginProvider.loginState == LoginState.success &&
//                 loginProvider.rider != null) {
//               WidgetsBinding.instance.addPostFrameCallback((_) {
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (context) => NavbarScreen()),
//                 );
//               });
//             }

//             return Form(
//               key: _formKey,
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(horizontal: 24.0),
//                 child: ConstrainedBox(
//                   constraints: BoxConstraints(
//                     minHeight:
//                         MediaQuery.of(context).size.height -
//                         MediaQuery.of(context).padding.top -
//                         MediaQuery.of(context).padding.bottom,
//                   ),
//                   child: IntrinsicHeight(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         const SizedBox(height: 60),

//                         // Illustration
//                         Container(
//                           height: 250,
//                           width: double.infinity,
//                           child: Image.asset(
//                             'assets/splashimage.png',
//                             fit: BoxFit.contain,
//                           ),
//                         ),

//                         const SizedBox(height: 40),

//                         // Welcome Back Title
//                         const Text(
//                           'Welcome Back',
//                           style: TextStyle(
//                             fontSize: 28,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),

//                         const SizedBox(height: 8),

//                         // Subtitle
//                         const Text(
//                           'Hey! Good to see you again',
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Colors.grey,
//                             fontWeight: FontWeight.w400,
//                           ),
//                         ),

//                         const SizedBox(height: 40),

//                         // Mobile Number Field
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const Text(
//                               'Mobile Number',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w500,
//                                 color: Colors.black,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             TextFormField(
//                               controller: _phoneController,
//                               keyboardType: TextInputType.phone,
//                               validator: _validatePhone,
//                               decoration: InputDecoration(
//                                 hintText: 'Enter your Mobile Number',
//                                 hintStyle: const TextStyle(
//                                   color: Colors.grey,
//                                   fontSize: 14,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.grey,
//                                     width: 1,
//                                   ),
//                                 ),
//                                 enabledBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.grey,
//                                     width: 1,
//                                   ),
//                                 ),
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.blue,
//                                     width: 2,
//                                   ),
//                                 ),
//                                 errorBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.red,
//                                     width: 1,
//                                   ),
//                                 ),
//                                 focusedErrorBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.red,
//                                     width: 2,
//                                   ),
//                                 ),
//                                 contentPadding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 16,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),

//                         const SizedBox(height: 20),

//                         // Password Field
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const Text(
//                               'Password',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w500,
//                                 color: Colors.black,
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             TextFormField(
//                               controller: _passwordController,
//                               obscureText: !_isPasswordVisible,
//                               validator: _validatePassword,
//                               decoration: InputDecoration(
//                                 hintText: 'Enter your Password',
//                                 hintStyle: const TextStyle(
//                                   color: Colors.grey,
//                                   fontSize: 14,
//                                 ),
//                                 border: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.grey,
//                                     width: 1,
//                                   ),
//                                 ),
//                                 enabledBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.grey,
//                                     width: 1,
//                                   ),
//                                 ),
//                                 focusedBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.blue,
//                                     width: 2,
//                                   ),
//                                 ),
//                                 errorBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.red,
//                                     width: 1,
//                                   ),
//                                 ),
//                                 focusedErrorBorder: OutlineInputBorder(
//                                   borderRadius: BorderRadius.circular(8),
//                                   borderSide: const BorderSide(
//                                     color: Colors.red,
//                                     width: 2,
//                                   ),
//                                 ),
//                                 suffixIcon: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       _isPasswordVisible = !_isPasswordVisible;
//                                     });
//                                   },
//                                   child: Icon(
//                                     _isPasswordVisible
//                                         ? Icons.visibility
//                                         : Icons.visibility_off,
//                                     color: Colors.grey,
//                                   ),
//                                 ),
//                                 contentPadding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 16,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),

//                         const SizedBox(height: 16),

//                         // Forgot Password
//                         Align(
//                           alignment: Alignment.centerRight,
//                           child: TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => ResetPasswordScreen(),
//                                 ),
//                               );
//                             },
//                             child: const Text(
//                               'Forgot Your Password?',
//                               style: TextStyle(
//                                 color: Colors.grey,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w400,
//                               ),
//                             ),
//                           ),
//                         ),

//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Text("Don't have an account? "),
//                             GestureDetector(
//                               onTap: () {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) => SignupScreen(),
//                                   ),
//                                 );
//                               },
//                               child: const Text(
//                                 "Signup",
//                                 style: TextStyle(
//                                   color: Colors.blue,
//                                   fontWeight: FontWeight.bold,
//                                   decoration: TextDecoration.underline,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 14),

//                         const Spacer(),

//                         // Login Button
//                         Container(
//                           width: double.infinity,
//                           height: 52,
//                           child: ElevatedButton(
//                             onPressed:
//                                 loginProvider.loginState == LoginState.loading
//                                 ? null
//                                 : _handleLogin,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: const Color(0xFF6C5CE7),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               elevation: 0,
//                               disabledBackgroundColor: Colors.grey.shade300,
//                             ),
//                             child:
//                                 loginProvider.loginState == LoginState.loading
//                                 ? const SizedBox(
//                                     height: 20,
//                                     width: 20,
//                                     child: CircularProgressIndicator(
//                                       strokeWidth: 2,
//                                       valueColor:
//                                           AlwaysStoppedAnimation<Color>(
//                                             Colors.white,
//                                           ),
//                                     ),
//                                   )
//                                 : const Text(
//                                     'Login',
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                           ),
//                         ),

//                         const SizedBox(height: 30),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }















import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:medical_delivery_app/providers/login_provider.dart';
import 'package:medical_delivery_app/view/auth/forgot_password_screen.dart';
import 'package:medical_delivery_app/view/auth/signup_screen.dart';
import 'package:medical_delivery_app/view/home/navbar_screen.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _isPasswordVisible = false;

  // Controllers for text fields
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<LoginProvider>().loadSavedRiderData();
      }
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      final loginProvider = context.read<LoginProvider>();

      final success = await loginProvider.login(
        context,
        _phoneController.text.trim(),
        _passwordController.text.trim(),
      );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Text('Login Successful!'),
              ],
            ),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
        // Navigate to home screen on successful login
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => NavbarScreen()),
        );
      } else {
        // Show error message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(loginProvider.errorMessage),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your phone number';
    }
    if (value.length != 10) {
      return 'Phone number must be exactly 10 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'Phone number must contain only digits';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 4) {
      return 'Password must be at least 4 characters';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Consumer<LoginProvider>(
          builder: (context, loginProvider, child) {
            // Auto navigate if already logged in
            if (loginProvider.loginState == LoginState.success &&
                loginProvider.rider != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => NavbarScreen()),
                );
              });
            }

            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight:
                        MediaQuery.of(context).size.height -
                        MediaQuery.of(context).padding.top -
                        MediaQuery.of(context).padding.bottom,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 60),

                        // Illustration
                        Container(
                          height: 250,
                          width: double.infinity,
                          child: Image.asset(
                            'assets/splashimage.png',
                            fit: BoxFit.contain,
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Welcome Back Title
                        const Text(
                          'Welcome Back',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Subtitle
                        const Text(
                          'Hey! Good to see you again',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        const SizedBox(height: 40),

                        // Mobile Number Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Mobile Number',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _phoneController,
                              keyboardType: TextInputType.phone,
                              validator: _validatePhone,
                              maxLength: 10,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              decoration: InputDecoration(
                                hintText: 'Enter your Mobile Number',
                                hintStyle: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                                counterText: '',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                    width: 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.blue,
                                    width: 2,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.red,
                                    width: 1,
                                  ),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.red,
                                    width: 2,
                                  ),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Password Field
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Password',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: !_isPasswordVisible,
                              validator: _validatePassword,
                              decoration: InputDecoration(
                                hintText: 'Enter your Password',
                                hintStyle: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                    width: 1,
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                    width: 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.blue,
                                    width: 2,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.red,
                                    width: 1,
                                  ),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.red,
                                    width: 2,
                                  ),
                                ),
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _isPasswordVisible = !_isPasswordVisible;
                                    });
                                  },
                                  child: Icon(
                                    _isPasswordVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                    color: Colors.grey,
                                  ),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Forgot Password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResetPasswordScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'Forgot Your Password?',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don't have an account? "),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => SignupScreen(),
                                  ),
                                );
                              },
                              child: const Text(
                                "Signup",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 14),

                        const Spacer(),

                        // Login Button
                        Container(
                          width: double.infinity,
                          height: 52,
                          child: ElevatedButton(
                            onPressed:
                                loginProvider.loginState == LoginState.loading
                                ? null
                                : _handleLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6C5CE7),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              elevation: 0,
                              disabledBackgroundColor: Colors.grey.shade300,
                            ),
                            child:
                                loginProvider.loginState == LoginState.loading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor:
                                          AlwaysStoppedAnimation<Color>(
                                            Colors.white,
                                          ),
                                    ),
                                  )
                                : const Text(
                                    'Login',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}