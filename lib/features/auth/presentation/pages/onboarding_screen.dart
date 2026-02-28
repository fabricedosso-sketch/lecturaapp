import 'package:flutter/material.dart';
import 'package:lectura/core/theme/app_textstyles.dart';
import 'package:lectura/features/auth/domain/entities/onboarding_item.dart';
import 'package:lectura/features/auth/presentation/pages/steps_signup/signup_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  final List<dynamic> _items = items;

  // handle get started button pressed
  void _handleGetStarted(){
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const SignUpScreen()),
    );
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: _items.length,
            onPageChanged: (index){
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    _items[index].image,
                    height: MediaQuery.of(context).size.height * 0.4,
                  ),
                  const SizedBox(height: 40),
                  Text(
                    _items[index].title,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.withColor(
                      AppTextStyle.h1, 
                      Theme.of(context).textTheme.bodyLarge!.color!,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32),
                    child: Text(
                      _items[index].description,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.withColor(
                        AppTextStyle.bodyLarge, 
                        Colors.grey[400]! ,
                      ),
                    ),
                  ),
                ],
              );
            }
          ),
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:List.generate(
                _items.length, 
                (index) => AnimatedContainer(
                  duration: Duration(
                    milliseconds: 300
                  ),
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _currentPage == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index 
                    ? Theme.of(context).primaryColor 
                    :(Colors.grey[300]),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 28,
            left: 16,
            right: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => _handleGetStarted(), 
                  child: Text(
                    "Sauter",
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium, 
                      Colors.grey[600]!,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: (){
                    if(_currentPage < _items.length - 1) {
                      _pageController.nextPage(
                        duration: Duration(
                          milliseconds: 300
                        ), 
                        curve: Curves.easeInOut,
                      );
                    } else {
                      _handleGetStarted();
                    }
                  }, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    )
                  ),
                  child: Text(
                    _currentPage < _items.length - 1 
                    ? 'Suivant' 
                    : 'Commencer',
                    style: AppTextStyle.withColor(
                      AppTextStyle.buttonMedium,
                      Colors.white
                    ),
                  )
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

