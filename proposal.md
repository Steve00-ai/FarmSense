
# FarmSense — Full Project Proposal

## Executive Summary
FarmSense is an AI-powered mobile and web platform to help smallholder farmers in Africa detect crop diseases from phone photos, get localized treatment recommendations, view market prices, and receive weather-based advisories. The app targets increasing yields, reducing losses, and improving farmer incomes through accessible, offline-capable tools.

## Objectives
- Deliver an MVP within 12 weeks focused on maize, cassava, and tomato.
- Provide on-device disease detection using TFLite for instant results.
- Offer market price aggregation and simple marketplace features.
- Run a pilot with 200 farmers across two counties in Kenya.

## Scope
Includes mobile app (Flutter), backend APIs (Django REST), ML models (TensorFlow -> TFLite), admin web dashboard (React), database (PostgreSQL), and optional SMS/USSD integration.

## Deliverables
- Mobile apps (Android / iOS) with camera, diagnosis, history, market prices, and offline cache.
- Django backend with user management, reports, market prices, and ML inference endpoints.
- TFLite model and training pipeline notebook.
- Admin dashboard for monitoring and data management.
- Pilot plan and training materials.

## Success Metrics
- Model top-1 accuracy ≥ 85% for key diseases after pilot retraining.
- 5,000 DAU in first 6 months post-pilot.
- 30% of diagnosed cases lead to verified treatment action.

## Risks & Mitigation
- Data scarcity: mitigate via partnerships and farmer-confirmed labels.
- Device variability: quantize model and test on low-end Android phones.
- Connectivity: offline-first design and SMS fallback.

## Budget Estimate (pilot)
- Dev & testing: KES 800,000 – 1,200,000
- Cloud & infra (3 months): KES 50,000 – 150,000
- Field costs (training, airtime): KES 200,000
- Misc: KES 50,000

