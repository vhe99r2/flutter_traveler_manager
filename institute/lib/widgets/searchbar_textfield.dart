import 'package:flutter/cupertino.dart';

class SearchbarTextField extends StatefulWidget {
  const SearchbarTextField({super.key, required this.controller, this.onChange});
  final TextEditingController controller;
  final String? Function(String?)? onChange;

  @override
  State<SearchbarTextField> createState() => _SearchbarTextFieldState();
}

class _SearchbarTextFieldState extends State<SearchbarTextField> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }



}
