
# Requirements Document - FarmSense

## Functional Requirements
- FR1: User registration and authentication (phone/email).
- FR2: Capture and upload crop images.
- FR3: On-device inference (TFLite) for instant diagnosis.
- FR4: Server-side re-evaluation of images and model improvement loop.
- FR5: Market price search and history graphs.
- FR6: Offline caching and queueing of uploads.
- FR7: Admin dashboard for disease and price management.
- FR8: Feedback mechanism for users to confirm or correct diagnosis.

## Non-Functional Requirements
- NFR1: App should work on Android devices with 1.5GB RAM.
- NFR2: Diagnosis latency on-device < 2s.
- NFR3: End-to-end encryption (HTTPS).
- NFR4: Scalable backend to handle 10k monthly active users initially.

## Data Requirements
- Store minimal PII; images stored in S3-compatible storage.
- Consent required for using data to train models.

