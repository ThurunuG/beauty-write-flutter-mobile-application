import 'package:flutter/material.dart';

class AppWidget{
  
  // Bold Text Field Style
  static TextStyle boldTextFieldStyle(){
    return const TextStyle(
            color: Colors.black, 
            fontSize: 20.0, 
            fontWeight: FontWeight.bold, 
            fontFamily: 'Poppins'
    );  
  }

  // Header Text Field Style
  static TextStyle headerTextFieldStyle(){
    return const TextStyle(
            color: Colors.black, 
            fontSize: 24.0, 
            fontWeight: FontWeight.bold, 
            fontFamily: 'Poppins'
    );  
  }

  // Light Text Field Style
  static TextStyle lightTextFieldStyle(){
    return const TextStyle(
            color: Colors.black38, 
            fontSize: 15.0, 
            fontWeight: FontWeight.w500, 
            fontFamily: 'Poppins'
    );  
  }

  // Semibold Text Field Style
  static TextStyle semiBoldTextFieldStyle(){
    return const TextStyle(
            color: Colors.black, 
            fontSize: 18.0, 
            fontWeight: FontWeight.w500, 
            fontFamily: 'Poppins'
    );  
  }

  // Headline Text Field Style
  static TextStyle headlineTextFieldStyle(){
    return const TextStyle(
            color: Colors.black, 
            fontSize: 28.0, 
            fontWeight: FontWeight.bold, 
            fontFamily: 'Poppins'
    );  
  }
}
