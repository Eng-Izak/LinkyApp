import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:linky_app/core/dependency_injection/dependency_injection.dart';
import 'package:linky_app/core/utils/observers/states_observer.dart';
import 'package:linky_app/firebase_options.dart';
import 'package:linky_app/linky_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  DependencyInjection.init();
  Bloc.observer = StatesObserver();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const LinkyApp());
}
