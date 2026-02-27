# Job Pulse - Job Application Tracker

Job Pulse is a simple HTML-based job application tracker that connects directly to Supabase for data persistence. This lightweight application allows you to track your job search journey with minimal setup.

## Features

- Pure HTML implementation
- Direct Supabase integration
- Real-time data synchronization
- Data persistence through Supabase PostgreSQL
- Simple, straightforward interface

## Setup

1. Go to [supabase.com](https://supabase.com) → create a free account → New Project
2. Once the project loads, go to SQL Editor → paste and run the entire supabase-setup.sql file
3. Go to Project Overview → copy your Project URL and publishable key

## Usage

1. Enter your Supabase Project URL and publishable key when prompted
2. Connects directly to your Supabase database
3. Start tracking job applications immediately

## Security

- Data isolation through Row Level Security (RLS)
- Each user accesses only their own data
- Anonymous key is safe for client-side use

## Why This Approach?

This implementation uses only HTML and direct Supabase integration, eliminating the need for additional frameworks or build processes. The application works immediately once connected to your Supabase project.   
