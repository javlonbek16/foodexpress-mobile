[//]: # (# FoodExpress — Mobile)

[//]: # ()
[//]: # (> **Texnologiya:** Flutter &#40;Dart&#41;)

[//]: # (> **Markaziy hujjatlar:** [foodexpress-docs]&#40;https://github.com/javlonbek16/foodexpress-docs&#41;)

[//]: # ()
[//]: # (## 1. Maqsad)

[//]: # (Mijoz uchun mobil ilova: login, restoran/menyu ko'rish, buyurtma berish, buyurtma holatini **real-time** kuzatish.)

[//]: # ()
[//]: # (## 2. Talablar)

[//]: # (### Funksional)

[//]: # (- [ ] Login / register &#40;Auth `:3001`&#41;.)

[//]: # (- [ ] Restoran va menyu ko'rish &#40;Restaurant `:8001`&#41;.)

[//]: # (- [ ] Savatcha + buyurtma berish &#40;Order `:8081`&#41;.)

[//]: # (- [ ] Buyurtma holatini real-time/polling bilan ko'rsatish.)

[//]: # (- [ ] "Mening buyurtmalarim".)

[//]: # ()
[//]: # (### Texnik)

[//]: # (- [ ] Servislarga to'g'ridan murojaat &#40;Gateway yo'q&#41;, JWT `Authorization` header.)

[//]: # (- [ ] Secure storage'да token saqlash; avtomatik refresh oqimi &#40;401 → refresh → retry&#41;.)

[//]: # (- [ ] State management &#40;Provider/Riverpod/Bloc — jamoa tanlaydi&#41;.)

[//]: # (- [ ] Faqat `CUSTOMER` oqimi.)

[//]: # (- [ ] API base URL'lari config/`.env` orqali &#40;lokalда emulator uchun `10.0.2.2`&#41;.)

[//]: # ()
[//]: # (## 3. Acceptance criteria)

[//]: # (- ✅ Mijoz login qilib, mobil ilovadан buyurtma bera oladi.)

[//]: # (- ✅ Buyurtma holati o'zgarishi ilovada yangilanadi.)

[//]: # (- ✅ Token muddati tuganда avtomatik refresh ishlaydi.)

[//]: # ()
[//]: # (## 4. Chegaralar)

[//]: # (- ❌ API Gateway yo'q. ✅ Faqat lokal &#40;emulator/qurilma&#41;.)

[//]: # ()
[//]: # (## 5. O'rganish maqsadi)

[//]: # (Flutter UI, REST API integratsiya, secure token storage, refresh oqimi, real-time/polling holat yangilash.)


# FoodExpress Mobile

A modern Flutter food delivery application built with **Clean Architecture**, **BLoC**, and **Repository Pattern**.

This project was developed to practice scalable Flutter architecture, state management, API integration, dependency injection, and clean code principles.

---

## Features

* Authentication
* Home screen
* Promotional banners
* Food categories
* Restaurant listing
* Restaurant details
* Menu categories
* Product details
* Shopping cart
* Create order
* Order history
* Responsive UI
* Loading & Error states

---

## Tech Stack

* Flutter
* Dart
* flutter_bloc
* Dio
* GetIt
* SharedPreferences
* GoRouter
* Clean Architecture
* Repository Pattern

---

## Architecture

```text
lib
├── application
│   ├── auth
│   ├── banner
│   ├── cart
│   ├── category
│   ├── order
│   └── restaurant
│   
│
├── domain
│   ├── common
│   ├── failures
│   ├── usecases
│   └── services
│
├── infrastructure
│   ├── datasource
│   ├── models
│   ├── repositories
│   └── network
│
└── presentation
    ├── pages
    ├── components
    └── routes
```

---

## What I Learned

During this project I focused on writing production-ready Flutter code.

Implemented:

* Clean Architecture
* Feature-based folder structure
* BLoC state management
* Dependency Injection with GetIt
* Repository Pattern
* REST API integration using Dio
* Local cart storage with SharedPreferences
* Reusable widgets
* Error handling
* Loading states
* Modular code organization

---

## Screens

* Splash
* Login
* Home
* Restaurant Details
* Food Details
* Cart
* Orders
* Profile

---

## Getting Started

```bash
git clone https://github.com/yourusername/foodexpress_mobile.git

flutter pub get

flutter run
```

---

## Project Goal

The goal of this project was to improve Flutter architecture knowledge by building a real-world food delivery application using modern development practices.

---

## Author

**Nodirbek Narzullayev**

Flutter Developer
