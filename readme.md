# EventHive

## Project Overview

EventHive is an event and ticket booking platform. Users can create accounts, browse events, and book tickets. Organizers can create and manage events. Users can also cancel their bookings.

## Database Relationships

EventHive has three main tables: `users`, `events`, and `bookings`.

1. **Users and Events (One-to-Many):** One organizer can create many events, but each event belongs to only one organizer. The `organizer_id` in the `events` table references the `id` in the `users` table.

2. **Users and Bookings (One-to-Many):** One user can make many bookings, but each booking belongs to one user. The `attendee_id` in the `bookings` table references the `id` in the `users` table.

3. **Events and Bookings (One-to-Many):** One event can have many bookings, but each booking belongs to one event. The `event_id` in the `bookings` table references the `id` in the `events` table.

The `bookings` table connects users and events, creating a Many-to-Many relationship. This means one user can book many events, and one event can have many users.