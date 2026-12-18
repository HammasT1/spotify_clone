import 'package:flutter/material.dart';

class Plan {
  final String id;
  final String name;
  final String price;
  final String period;
  final String accounts;
  final List<String> features;
  final Color color;

  const Plan({
    required this.id,
    required this.name,
    required this.price,
    required this.period,
    required this.accounts,
    required this.features,
    required this.color,
  });
}

const premiumPlans = [
  Plan(
    id: 'individual',
    name: 'Individual',
    price: '\$4.99',
    period: '/ month',
    accounts: '1 Premium account',
    features: [
      'Ad-free music listening',
      'Download songs to listen offline',
      'Play songs in any order',
      'High-quality audio',
    ],
    color: Color(0xff42C83C),
  ),
  Plan(
    id: 'duo',
    name: 'Duo',
    price: '\$6.49',
    period: '/ month',
    accounts: '2 Premium accounts',
    features: [
      'Everything in Individual',
      'For couples who live together',
      'A shared playlist for the two of you',
    ],
    color: Color(0xffF4A261),
  ),
  Plan(
    id: 'family',
    name: 'Family',
    price: '\$7.99',
    period: '/ month',
    accounts: 'Up to 6 Premium accounts',
    features: [
      'Everything in Individual',
      'For family members under one roof',
      'Parental controls for explicit music',
    ],
    color: Color(0xff7B61FF),
  ),
  Plan(
    id: 'student',
    name: 'Student',
    price: '\$2.49',
    period: '/ month',
    accounts: '1 verified Premium account',
    features: [
      'Everything in Individual',
      'Discount for eligible students',
    ],
    color: Color(0xff2EC4B6),
  ),
];
