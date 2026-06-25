import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// The four pillars the church runs through the WDF ecosystem.
class Pillar {
  final String id;
  final String title;
  final String tagline;
  final IconData icon;
  final Color color;
  final String image;

  const Pillar({
    required this.id,
    required this.title,
    required this.tagline,
    required this.icon,
    required this.color,
    required this.image,
  });
}

const List<Pillar> kPillars = [
  Pillar(
    id: 'grocery',
    title: 'Grocery Store',
    tagline: 'Shop essentials, run the store',
    icon: Icons.shopping_basket_outlined,
    color: AppColors.pillarGrocery,
    image: 'assets/images/badges/market.jpg',
  ),
  Pillar(
    id: 'finance',
    title: 'Personal Finance',
    tagline: 'Financial wellness',
    icon: Icons.account_balance_wallet_outlined,
    color: AppColors.pillarFinance,
    image: 'assets/images/badges/finance.jpg',
  ),
  Pillar(
    id: 'salon',
    title: 'Hairdresser and Beauty',
    tagline: 'Book hair, nails & beauty services',
    icon: Icons.content_cut_outlined,
    color: AppColors.pillarSalon,
    image: 'assets/images/badges/salon.jpg',
  ),
  Pillar(
    id: 'courses',
    title: 'Courses & Bursaries',
    tagline: 'Learn new skills, apply for funding',
    icon: Icons.school_outlined,
    color: AppColors.pillarCourses,
    image: 'assets/images/badges/education.jpg',
  ),
];
