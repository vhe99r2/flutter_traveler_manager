import 'dart:async';

import '../../presentation/bloc/bottom_navigation_bloc.dart';

class NavigationRepository {
  final _controller = StreamController<BottomNavigationEvent>.broadcast();
  Stream<BottomNavigationEvent> get navigationStream => _controller.stream;
  
  void notifyNavigation(BottomNavigationEvent event) {
    _controller.add(event);
  }

  void dispose() {
    _controller.close();
  }
}