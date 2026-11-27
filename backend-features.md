# Pettitude Tracker Backend Specification

Version: 1.0

Author:
    Main Developer: Mark Christian Cagampan

    Assist Developer: John Mark Romero / Arjay Maligaya / Ricardo Marion Reyes

Platform:
- Flutter Android
- Flutter iOS

Backend:
- Supabase

Authentication:
- Google Authentication

Primary Database:
- PostgreSQL

Storage:
- Supabase Storage

Maps:
- Google Maps API

AI:
- OpenAI/ Gemini API

Architecture:
- Offline First
- Local First
- Cloud Sync

---

# Backend Design Principles

The application should continue functioning even without internet access.

All user-generated information shall be stored locally first.

When internet becomes available:

- Sync records to Supabase
- Resolve conflicts
- Update cloud records

Local database remains the source of truth for daily usage.

Cloud database provides:

- Backup
- Cross-device synchronization
- Appointment scheduling
- Service discovery
- Cloud AI functions

---

# Architecture Overview

Flutter App

↓

Local SQLite

↓

Sync Service

↓

Supabase Backend

↓

Google Services

↓

External APIs

---

# Authentication

## Methods

Supported Login:

- Google Sign-In

Future:

- Apple Sign-In
- Email Authentication

---

# User Flow

User Opens App

↓

Google Login

↓

Authentication Token

↓

Supabase Auth

↓

Create User Profile

↓

Initialize Local Storage

---

# User Table

Table:

users

Fields:

id UUID

google_id TEXT

email TEXT

display_name TEXT

avatar_url TEXT

created_at TIMESTAMP

updated_at TIMESTAMP

---

# Pet Management

Table:

pets

Fields:

id UUID

owner_id UUID

name TEXT

species TEXT

breed TEXT

gender TEXT

birthday DATE

weight DOUBLE

color TEXT

notes TEXT

image_url TEXT

created_at TIMESTAMP

updated_at TIMESTAMP

---

# Pet Health Records

Table:

pet_health_records

Fields:

id UUID

pet_id UUID

record_type TEXT

description TEXT

doctor_notes TEXT

record_date DATE

attachment_url TEXT

created_at TIMESTAMP

---

# Vaccinations

Table:

vaccinations

Fields:

id UUID

pet_id UUID

vaccine_name TEXT

status TEXT

date_administered DATE

next_due_date DATE

created_at TIMESTAMP

---

# Medications

Table:

medications

Fields:

id UUID

pet_id UUID

medicine_name TEXT

dosage TEXT

frequency TEXT

start_date DATE

end_date DATE

notes TEXT

---

# Weight Tracking

Table:

weight_records

Fields:

id UUID

pet_id UUID

weight DOUBLE

record_date DATE

notes TEXT

---

# Behavior Logs

Table:

behavior_logs

Fields:

id UUID

pet_id UUID

activity_type TEXT

details JSONB

logged_at TIMESTAMP

---

# Food Analysis Records

Table:

food_analysis

Fields:

id UUID

pet_id UUID

product_name TEXT

food_score INTEGER

risk_level TEXT

analysis_result JSONB

image_url TEXT

created_at TIMESTAMP

---

# Mood Analysis Records

Table:

mood_analysis

Fields:

id UUID

pet_id UUID

mood TEXT

confidence_score DOUBLE

analysis_result JSONB

image_url TEXT

created_at TIMESTAMP

---

# AI Conversations

Table:

ai_conversations

Fields:

id UUID

user_id UUID

question TEXT

response TEXT

created_at TIMESTAMP

---

# Nearby Services Module

Table:

pet_service_providers

Fields:

id UUID

business_name TEXT

service_type TEXT

contact_number TEXT

email TEXT

address TEXT

latitude DOUBLE

longitude DOUBLE

business_hours JSONB

rating DOUBLE

verification_status TEXT

created_at TIMESTAMP

---

# Veterinary Clinics

Table:

veterinary_clinics

Fields:

id UUID

clinic_name TEXT

contact_number TEXT

email TEXT

address TEXT

latitude DOUBLE

longitude DOUBLE

emergency_supported BOOLEAN

rating DOUBLE

created_at TIMESTAMP

---

# Appointment System

Table:

appointments

Fields:

id UUID

user_id UUID

pet_id UUID

clinic_id UUID

appointment_type TEXT

status TEXT

appointment_date TIMESTAMP

remarks TEXT

created_at TIMESTAMP

updated_at TIMESTAMP

---

# Appointment Status

Possible Values:

Pending

Confirmed

Cancelled

Completed

Rescheduled

---

# Appointment Workflow

Pet Owner

↓

Select Clinic

↓

Select Service

↓

Select Date

↓

Select Time

↓

Submit Request

↓

Stored in Supabase

↓

Clinic Reviews Request

↓

Confirmation

↓

Notification Sent

---

# Service Discovery

Google Maps API Used For:

- Geocoding
- Nearby Search
- Directions

Functions:

Find Nearby:

- Veterinary Clinics
- Pet Hospitals
- Grooming Centers
- Pet Stores
- Pet Pharmacies

---

# Storage

Supabase Buckets

Bucket:

pet-images

Stores:

- Pet profile pictures

---

Bucket:

mood-analysis

Stores:

- Uploaded pet photos

---

Bucket:

food-analysis

Stores:

- Food package images

---

Bucket:

medical-documents

Stores:

- Vaccination records
- Lab results
- Prescriptions

---

# Synchronization Strategy

Every table contains:

id

created_at

updated_at

sync_status

deleted_at

---

# Sync Status Values

pending

synced

failed

deleted

---

# Sync Process

Create Record

↓

Save Locally

↓

Mark Pending

↓

Internet Available

↓

Upload To Supabase

↓

Mark Synced

---

# Conflict Resolution

Rule:

Latest updated_at wins

If conflict occurs:

- Merge non-conflicting fields
- Save server version
- Create audit log

---

# Notifications

Push Notification Provider:

Firebase Cloud Messaging

Uses:

Vaccination Reminder

Appointment Reminder

Medication Reminder

AI Alert

Emergency Announcements

---

# Security

Authentication:

Supabase Auth

Authorization:

Row Level Security

Encryption:

HTTPS

JWT Tokens

Secure Storage

---

# Row Level Security

Users can only access:

- Own Pets
- Own Records
- Own Appointments
- Own AI History

Veterinarians can access:

- Assigned Appointments
- Clinic Records

Administrators can manage:

- Clinics
- Service Providers

---

# AI Integration

Primary Provider:

Google Gemini

Features:

- Mood Analysis
- Food Analysis
- AI Assistant
- Behavioral Recommendations

---

# Future AI Services

Pet Symptom Analysis

Voice Analysis

Bark Interpretation

Meow Interpretation

Nutrition Planning

Veterinary Recommendations

---

# Monitoring

Supabase Dashboard

Track:

- Active Users
- API Usage
- Storage Usage
- Appointment Volume
- AI Requests

---

# Future Expansion

Web Portal

Veterinarian Portal

Pet Store Portal

Admin Dashboard

Telemedicine Module

Subscription Module

Marketplace Module

IoT Pet Device Integration

Wearable Pet Tracker Integration

Smart Feeder Integration

Live Camera Monitoring

Predictive Health Analytics