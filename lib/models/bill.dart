import 'package:flutter/material.dart';

class Bill {
  final String amount;
  final String date;
  final String status;
  final String cardType;
  final String cardNumber;
  final List<Color> cardColors;

  const Bill({
    required this.amount,
    required this.date,
    required this.status,
    required this.cardType,
    required this.cardNumber,
    required this.cardColors,
  });
}

/// Made-up bills. The app is not connected to any bank or card.
const sampleBills = [
  Bill(
    amount: '\$120.50',
    date: 'Aug 20, 2025',
    status: 'Paid',
    cardType: 'Visa',
    cardNumber: '**** **** **** 4532',
    cardColors: [Color(0xFF1a1a1a), Color(0xFF2d2d2d)],
  ),
  Bill(
    amount: '\$75.00',
    date: 'Aug 15, 2025',
    status: 'Pending',
    cardType: 'Mastercard',
    cardNumber: '**** **** **** 8765',
    cardColors: [Color(0xFF2a2a2a), Color(0xFF3a3a3a)],
  ),
  Bill(
    amount: '\$200.30',
    date: 'Aug 10, 2025',
    status: 'Paid',
    cardType: 'American Express',
    cardNumber: '**** **** **** 1098',
    cardColors: [Color(0xFF1a1a1a), Color(0xFF2a2a2a)],
  ),
];
