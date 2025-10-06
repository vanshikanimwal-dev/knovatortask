import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/post_repository.dart';
import 'data/services/api_service.dart';
import 'data/services/local_storage_service.dart';
import 'logic/post_bloc.dart';
import 'logic/post_event.dart';
import 'presentation/screens/post_list_screen.dart';

void main() {
  // Ensure Flutter binding is initialized for SharedPreferences
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize services and repository
    final apiService = ApiService();
    final localStorageService = LocalStorageService();
    final postRepository = PostRepository(
      apiService: apiService,
      localStorageService: localStorageService,
    );

    return MaterialApp(
      title: 'Knovator Posts App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Inter',
      ),
      // Use BlocProvider to inject the BLoC into the widget tree
      home: BlocProvider(
        create: (context) {
          // Create the BLoC and immediately dispatch the initial fetch event
          return PostBloc(repository: postRepository)
            ..add(FetchPostsEvent());
        },
        child: const PostListScreen(),
      ),
    );
  }
}
