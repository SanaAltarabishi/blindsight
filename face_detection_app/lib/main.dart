// import 'package:flutter/material.dart';
// import 'package:face_detection_app/presentation/screens/face_manager_screen.dart';

// void main() {
//   runApp(const FaceManagerApp());
// }

// class FaceManagerApp extends StatelessWidget {
//   const FaceManagerApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'إدارة الوجوه',
//       theme: ThemeData(
//         primarySwatch: Colors.blueGrey,
//         useMaterial3: true,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Colors.white,
//           foregroundColor: Colors.black,
//           elevation: 0,
//         ),
//       ),
//       home: const FaceManagerScreen(),
//     );
//   }
// }
import 'package:face_detection_app/presentation/screens/face_manager_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:face_detection_app/core/config/app_strings.dart';
import 'package:face_detection_app/core/config/theme.dart';

void main() {
  runApp(
    const ProviderScope(
      child: FaceManagerApp(),
    ),
  );
}

class FaceManagerApp extends StatelessWidget {
  const FaceManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appTitle,
      theme: buildAppTheme(),
      home: const FaceManagerPage(),
    );
  }
}