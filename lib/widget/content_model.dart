class UnboardingContent {

  String image;
  String title;
  String description;

  // Constructor for UnboardingContent
  UnboardingContent({
    required this.description,
    required this.image,
    required this.title,
  });
}

// List of UnboardingContent items 
List<UnboardingContent> contents = [
  // First onboarding content
  UnboardingContent(
    description: "Buy our quality products\n   More than 20 times", 
    image: "images/screen1.png", 
    title: "Select from our\n  Best Products", 
  ),
  // Second onboarding content
  UnboardingContent(
    description: "Pay can pay cash on delivery and\n    Card payment is available", 
    image: "images/screen2.png", 
    title: "Easy and\n   Online Payment", 
  ),
  // Third onboarding content
  UnboardingContent(
    description: "Deliver your orders at your\n     Doorstep", 
    image: "images/screen3.png", 
    title: "Quick Delivery at Your\n   Doorstep", 
  ),
];
