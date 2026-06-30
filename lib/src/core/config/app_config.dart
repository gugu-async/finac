import 'package:flutter/material.dart';

class AppConfing {
  static String welcomeBack = 'Welcome back,';
  static String accountBalance = 'Account Balance';
  static String transactions = 'Transactions';
  static String seeAll = 'See all';
  static String mainAccount = 'Main Account';
  static const String showPerfil = 'ShowPerfil';
  static const String showBoxListTransactions = 'ShowBoxListTransactions';
  static const String showListTransactions = 'ShowListTransactions';
  static String account = 'Account';

  static Map<String, dynamic> animatedNavBar = {
    "showNextComponent": showPerfil,
    "milliseconds": 500,
    "begin": Offset(0.0, 1.0),
    "end": null,
    "curve": Curves.easeOut,
  };
  static Map<String, dynamic> animatedNavBar2 = {
    "showNextComponent": null,
    "milliseconds": 1500,
    "begin": Offset(0.0, 1.0),
    "end": null,
    "curve": Curves.easeOut,
  };
  static Map<String, dynamic> animatedPerfil = {
    "showNextComponent": showBoxListTransactions,
    "milliseconds": 1000,
    "begin": Offset(-1.5, 0),
    "end": null,
    "curve": Curves.easeInOut,
  };
  static Map<String, dynamic> animatedBoxListTransactions = {
    "showNextComponent": showListTransactions,
    "milliseconds": 1500,
    "begin": Offset(0, 1.5),
    "end": null,
    "curve": Curves.easeOut,
  };
}
