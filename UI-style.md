# Pettitude Tracker

Version: 1.0

Author: Mark Christian Cagampan

Platform:
- Android
- iOS

Framework:
- Flutter

Architecture:
- Offline First
- Clean Architecture
- Feature First Structure

Database:
- SQLite

Optional Cloud:
- suppabase

AI:

- OpenAI API
- Gemini API

---

# 1. Product Vision

Pettitude Tracker is an AI-powered pet companion application designed to help pet owners monitor pet health, understand pet behavior, find pet services, identify safe foods, and keep organized health records.

The system must be intuitive for beginners while providing advanced AI features for experienced pet owners.

---

# 2. Primary Goals

The application should:

- Monitor pet health
- Track behaviors
- Detect emotional states
- Analyze food safety
- Store health records
- Recommend nearby veterinary services
- Book appointments
- Provide AI guidance
- Work offline whenever possible

---

# 3. User Types

## Pet Owner

Can:

- Add pets
- Manage records
- Analyze pet photos
- Scan food labels
- Book appointments

---

## Veterinarian (Future)

Can:

- Manage appointments
- View patient information
- Respond to inquiries

---

## Administrator (Future)

Can:

- Manage clinics
- Manage stores
- Moderate content

---

# 4. Color Palette

Primary Forest Green
#105332

Secondary Sage Green
#5D8772

Accent Amber
#C88417

Highlight Yellow
#F9B500

Background
#F7FAF8

Surface
#FFFFFF

Text
#111827

---

# 5. Typography

Font Family:
Poppins

Fallback:
Inter

---

# 6. Icon System

Library:
Lucide Icons

Icons:

Home
Paw
HeartPulse
Brain
Sparkles
Bell
MapPin
Camera
Upload
Hospital
ShoppingBag
Syringe

---

# 7. Application Modules

## Dashboard

Features:

- Daily overview
- Health snapshot
- Mood summary
- Recent alerts
- Upcoming appointments

---

## Pets Module

Features:

- Multiple pets
- Detailed profiles
- Breed data
- Weight history

Record:

- Name
- Species
- Breed
- Age
- Birthday
- Weight
- Notes
- Images

---

## Health Module

Features:

- Vaccinations
- Medication
- Allergies
- Deworming
- Appointments

History Tracking

Medical Timeline

Export Reports

---

## Behavior Module

Monitor:

- Sleeping
- Eating
- Drinking
- Exercise
- Mood

Generate:

- Weekly reports
- Monthly reports
- Trend reports

---

# 8. AI MODULE

The AI system must be prominently available throughout the application.

---

## AI Assistant

Supports conversational interactions.

Example Questions:

Why is my cat hiding?

Why is my dog barking?

Why is my pet less active?

Can my pet eat this food?

What vaccinations are required?

---

## AI Mood Analyzer

Purpose:

Understand pet emotions through image recognition.

Input:

- Camera
- Gallery Upload

Process:

Analyze:

- Eyes
- Ears
- Tail
- Body Position
- Facial Characteristics

Possible Results:

- Happy
- Relaxed
- Curious
- Playful
- Stressed
- Anxious
- Aggressive
- Lethargic

Output:

Mood Score

Confidence Score

Recommendations

Warnings

Next Actions

---

## Food Label Analyzer

Purpose:

Determine whether food is safe.

Input:

- Camera Scan
- Photo Upload

OCR must extract:

- Ingredients
- Nutrition Facts
- Product Name

AI Analysis:

Detect:

- Harmful Ingredients
- Allergens
- Artificial Preservatives
- Toxic Ingredients

Output:

Safety Rating

Health Score

Recommendation

Warning Messages

---

## Future AI Features

- Bark Analysis
- Meow Analysis
- AI Nutrition Plan
- AI Vet Recommendations
- Symptom Assessment

---

# 9. Sound Training Module

Features:

- Cat Calls
- Clicker Sounds
- Puppy Training Sounds
- Recall Sounds
- Calming Sounds

Favorites

Custom Playlists

Offline Playback

---

# 10. Nearby Services

Purpose:

Find nearby pet resources.

Categories:

- Clinics
- Hospitals
- Groomers
- Food Stores
- Pharmacies

Features:

- Maps
- Search
- Filters
- Directions
- Save Favorites

---

# 11. Appointment Booking

Workflow:

Choose Clinic

Choose Service

Choose Date

Choose Time

Confirm

Services:

- Vaccination
- Consultation
- Surgery
- Grooming
- Check-up

Notifications:

Reminder
Confirmation
Cancellation

---

# 12. Emergency Services

Dedicated Emergency Button.

Functions:

Find nearest:

- Emergency clinic
- Pet hospital

Actions:

Call
Navigate
Book Urgent Visit

---

# 13. Reports

Generate PDF:

Health Report

Weight Report

Behavior Report

Vaccination Report

Appointment Report

AI Insights Report

---

# 14. Notifications

Local Notifications

Examples:

Vaccination Due

Medication Due

Appointment Reminder

Weight Check Reminder

Food Schedule Reminder

---

# 15. Offline Strategy

Must work offline for:

- Pet records
- Medical records
- Reports
- Images
- Behavior tracking

Requires internet:

- AI Features
- Maps
- Appointments
- Service Discovery

Use Queue Sync when reconnecting.

---

# 16. Security

Secure local storage

Encrypted records

Safe API keys

No sensitive information in source code

---

# 17. Flutter Tech Stack

State Management:
Riverpod

Navigation:
GoRouter

Database:
Isar

Networking:
Dio

Maps:
Google Maps Flutter

Location:
Geolocator

Camera:
Camera
Image Picker

OCR:
Google ML Kit

Notifications:
Flutter Local Notifications

Charts:
FL Chart

Fonts:
Google Fonts

Icons:
Lucide

AI:
Gemini API

---

# 18. UI Design Standards

Inspired by:

- Modern Finance Apps
- Pet Care Platforms
- Dashboard Applications

Requirements:

- Large cards
- Rounded corners
- Soft shadows
- Spacious layouts
- Material 3 styling
- Bottom navigation
- Floating action buttons
- Friendly