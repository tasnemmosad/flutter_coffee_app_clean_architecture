String getDrinkImage(String name) {
 switch (name) {
    case 'Espresso':
      return 'assets/images/Capucino 1 (2).png';

    case 'Cappucino Latte':
      return 'assets/images/2.png';

    case 'Creamy Latte':
      return 'assets/images/ok (2).png';

    default:
      return 'assets/images/default.png';
  }
}