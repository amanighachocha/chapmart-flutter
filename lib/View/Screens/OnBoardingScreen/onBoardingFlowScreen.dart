import 'package:flutter/material.dart';
import 'package:nextshop/View/Screens/LoginScreen/loginScreen.dart';
import 'onBoardingScreen.dart';

class OnboardingFlowScreen extends StatefulWidget {
  @override
  State<OnboardingFlowScreen> createState() => _OnboardingFlowScreenState();
}

class _OnboardingFlowScreenState extends State<OnboardingFlowScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<OnboardingContent> onboardingPages = [
    OnboardingContent(
      imagePath: 'assets/images/Group 14-min.png',
      title: 'Welcome',
      description: 'Welcome to our app. Let us walk you through it.',
    ),
    OnboardingContent(
      imagePath: 'assets/images/Group 14-min.png',
      title: 'Shop Online',
      description: 'Search and compare for products from different stores.',
    ),
    OnboardingContent(
      imagePath: 'assets/images/Group 14-min.png',
      title: 'Buy Securely',
      description: 'Complete checkout with easy and pay securely.',
    ),
    OnboardingContent(
      imagePath: 'assets/images/Group 14-min.png',
      title: 'Review Stores',
      description: 'Follow stores and review your favourite products.',
    ),
  ];

  void _handlePageChange(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void _handleFinish() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingScreen(
      controller: _controller,
      contentList: onboardingPages,
      currentPage: _currentPage,
      onPageChanged: _handlePageChange,
      onLastPage: _handleFinish,
    );
  }
}
