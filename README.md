# Vistalia

> A premium eyewear shopping application built with Flutter.

## Overview

Vistalia is a mobile storefront for eyeglasses, sunglasses and accessories. It covers the complete shopping experience, from product discovery to order confirmation and account management. The application is a front-end demonstration: products, accounts, orders and payments use sample or simulated data.

## Project Objectives

- Create an elegant shopping experience for eyewear.
- Keep the path from product to checkout short and clear.
- Organize the code by feature so the application can grow.

## Features

### Discovery

- Home page with a carousel, categories and popular products.
- Product search.
- Product pages with images, ratings, description and color selection.

### Purchasing

- Cart with quantity controls and an automatic total.
- Add to Cart and Buy Now options.
- Checkout form and order confirmation.

### Account

- Sign-in, registration and password recovery screens.
- Orders, addresses, payment methods and password screens.
- Settings, help centre, contact, privacy policy and terms of service.

## Technologies Used

| Technology | Usage |
|---|---|
| Flutter | Cross-platform UI framework (Material Design) |
| Dart `^3.6.1` | Programming language |
| `provider` 6.1 | State management |
| `go_router` 13.2 | Declarative navigation |
| `cached_network_image` 3.3 | Image loading and caching |
| `carousel_slider` 5.0 | Product carousel |
| `flutter_svg` 2.0 | Category icons |
| `animate_do` 3.3 | Interface animations |
| `google_fonts` 6.1 | Poppins typeface |

## UI/UX Design

- A violet and indigo palette (`#8B5CF6`, `#6366F1`) with colorful category accents.
- Poppins typography and spacious product cards.
- Shared image transitions between product screens.
- Light and dark themes, with animated backgrounds.

## Project Architecture

Vistalia uses a feature-first structure with an MVVM approach. Views display the interface, view models manage state and actions, and `go_router` connects the screens.

| Location | Responsibility |
|---|---|
| `lib/core/` | Theme, colors and shared widgets |
| `lib/features/auth/` | Account access |
| `lib/features/home/` | Products, details and search |
| `lib/features/cart/` | Cart |
| `lib/features/checkout/` | Checkout and confirmation |
| `lib/features/profile/` | Account, orders, settings and support |

## Installation

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart `^3.6.1`
- Android Studio, Xcode or Chrome, depending on the target platform
- Git

### Setup

```bash
git clone https://github.com/dhiasaied/Vistalia.git
cd Vistalia
flutter pub get
```

## Getting Started

List the available devices, then launch the app:

```bash
flutter devices
flutter run
```

Run it in the browser:

```bash
flutter run -d chrome
```

Create release builds:

```bash
flutter build apk --release   # Android
flutter build web --release   # Web
```

Check the code with the static analyzer:

```bash
flutter analyze
```

## Project Structure

```text
Vistalia/
├── assets/icons/           # Category icons in SVG format
├── lib/main.dart           # Entry point, providers and routes
├── lib/core/               # Theme and shared components
├── lib/features/auth/      # Account screens and state
├── lib/features/home/      # Catalogue, product details and search
├── lib/features/cart/      # Cart
├── lib/features/checkout/  # Checkout
├── lib/features/profile/   # Profile and support screens
├── test/                   # Widget test
└── pubspec.yaml            # Dependencies and assets
```

## Configuration

No API key is required. Sample products are defined in `lib/features/home/viewmodels/home_viewmodel.dart`, and theme values in `lib/core/`. An internet connection is needed to load product photos and fonts.

## Screenshots & Preview

Screenshots have not been added to this repository yet. To preview the project, run it locally as described in [Getting Started](#getting-started).

## Video Presentation

No video presentation is currently available for this project.

## Performance & Optimization

- Remote product images are cached on the device.
- Lists and grids are built on demand.
- Animation and text controllers are disposed when they are no longer needed.

## Responsive Design

A shared responsive wrapper, `MediaQuery`, `SafeArea` and flexible layouts adapt the interface to phones and wider screens.

## Security

- Account, address and checkout forms are validated, and passwords are hidden.
- Sign-in and payment are simulated. No payment provider is connected, so real card details should never be entered.

## Future Improvements

- Connect products, accounts and orders to a back end.
- Add secure payments.
- Save the cart and favourites between sessions.
- Offer a virtual try-on experience.

## Author

**Dhia Eddine Saied** - Full Stack Developer and UI/UX Designer

- GitHub: [@dhiasaied](https://github.com/dhiasaied)
- LinkedIn: [saied-dhia](https://www.linkedin.com/in/saied-dhia/)
- TikTok: [@devdhia](https://www.tiktok.com/@devdhia)

## License

© Dhia Eddine Saied — All Rights Reserved.
