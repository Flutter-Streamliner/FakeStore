# Fake Store

E-Commerce Flutter application built with Clean Architecture, BLoC state management, and Dependency Injection.

## Features

- **Welcome Screen** -- App entry point with branding and login navigation
- **Login** -- JWT authentication via Platzi Fake Store API with field validation and show/hide password
- **Product Listing** -- Fetches products with lazy loading (offset-based pagination)
- **Product Details** -- Full description, category, rating, and add-to-cart
- **Cart Management** -- Add/remove products, update quantity, swipe-to-delete, cart total
- **Wishlist (Local Storage)** -- Add/remove products, persisted locally via SharedPreferences

## Architecture

Clean Architecture with feature-based structure:

```
lib/
├── core/
│   ├── constants/      # AppText, AppAssets
│   ├── di/             # GetIt dependency injection
│   ├── network/        # Dio API client, endpoints
│   ├── router/         # GoRouter configuration
│   └── theme/          # AppColors, AppTextStyles, AppButtonStyles
├── features/
│   ├── auth/           # Login (data/domain/presentation)
│   ├── products/       # Product list & detail (data/domain/presentation)
│   ├── cart/           # Cart management (domain/presentation)
│   └── wishlist/       # Wishlist with local storage (data/presentation)
└── shared/
    ├── widgets/        # Reusable widgets (AppTextField, ProductImage, LogoutHeader)
    └── pages/          # MainShell (bottom navigation)
```

Each feature follows **data / domain / presentation** layers:
- **Domain** -- Entities, repository interfaces, use cases
- **Data** -- Models, data sources (remote/local), repository implementations
- **Presentation** -- BLoC (events, states, bloc), pages, widgets

## Tech Stack

| Purpose | Package |
|---|---|
| API Calls | Dio |
| State Management | flutter_bloc (BLoC) |
| Dependency Injection | get_it |
| Routing | GoRouter (StatefulShellRoute for bottom nav) |
| Local Storage | shared_preferences |
| SVG Icons | flutter_svg |
| Image Caching | cached_network_image |
| Fonts | google_fonts (Urbanist, Inter, Lora) |

## API

Uses [Platzi Fake Store API](https://fakeapi.platzi.com/):
- **Base URL:** `https://api.escuelajs.co/api/v1`
- `POST /auth/login` -- JWT authentication
- `GET /auth/profile` -- User profile
- `GET /products?offset=N&limit=N` -- Paginated products

## Getting Started

```bash
flutter pub get
flutter run
```

**Demo credentials:**
- Email: `john@mail.com`
- Password: `changeme`

## State Management

Four BLoCs manage the app state:
- **AuthBloc** -- Login/logout, holds current user
- **ProductListBloc** -- Paginated product fetching with lazy loading
- **CartBloc** -- In-memory cart (add, remove, update quantity)
- **WishlistBloc** -- Wishlist with SharedPreferences persistence
