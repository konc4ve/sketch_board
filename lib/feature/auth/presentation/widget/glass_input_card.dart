import 'dart:ui';

import 'package:flutter/material.dart';

class GlassInputCard extends StatelessWidget {
  final bool? obscureText;
  final String hintText;
  final String fieldLabel;
  final TextEditingController controller;

  const GlassInputCard({
    this.obscureText,
    required this.controller,
    required this.fieldLabel,
    required this.hintText,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(13),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
        child: Container(
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(color: Colors.white.withAlpha(30)),
              BoxShadow(
                color: const Color.fromARGB(96, 28, 17, 47).withAlpha(150),
                spreadRadius: -5,
                blurRadius: 20,
              ),
            ],
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: Colors.white.withAlpha(80)),
          ),
          child: Padding(
            padding: EdgeInsetsGeometry.all(15),
            child: Column(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _glassFieldLabel(fieldLabel),
                GlassTextField(
                  controller: controller,
                  hintText: hintText,
                  obscureText: obscureText,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _glassFieldLabel(String fieldLabel) =>
      Text(fieldLabel, style: TextStyle(color: Colors.white.withAlpha(80)));
}

class GlassTextField extends StatelessWidget {
  const GlassTextField({
    this.obscureText,
    required this.controller,
    super.key,
    required this.hintText,
  });
  final bool? obscureText;
  final TextEditingController controller;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscureText ?? false,
      controller: controller,
      cursorWidth: 2,
      cursorColor: Colors.white,
      style: TextStyle(color: Colors.white, fontSize: 18),
      decoration: InputDecoration(
        contentPadding: EdgeInsets.zero,
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white.withAlpha(80)),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white.withAlpha(80)),
        ),
        border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.red)),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.white.withAlpha(80)),
        isDense: true,
      ),
    );
  }
}
