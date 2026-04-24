# Student Ride Sharing App

## Overview

Student Ride Sharing App is a student-focused ride-sharing application that connects verified university students for safe, affordable transportation. The platform enables students to offer and book rides, split costs, and build community through shared travel experiences. The application emphasizes trust and safety through student verification, driver information management, and integrated payment processing.

## User Preferences

Preferred communication style: Simple, everyday language.

## System Architecture

### Frontend Architecture

**Framework & Tooling**
- React with TypeScript for type safety and better developer experience
- Vite as the build tool and development server for fast HMR and optimized builds
- Wouter for lightweight client-side routing without the overhead of React Router
- TanStack Query (React Query) for server state management, caching, and data fetching

**UI Component System**
- Shadcn UI component library built on Radix UI primitives for accessible, customizable components
- Tailwind CSS for utility-first styling with custom design tokens
- Class Variance Authority (CVA) for type-safe component variant management
- Design system inspired by Uber/Lyft for ride cards, BlaBlaCar for trust elements, and campus aesthetics

**Typography & Design**
- Primary font: Inter for body text and UI elements
- Secondary font: Poppins for headings
- Custom color system using CSS variables for theming support
- Consistent spacing system using Tailwind's spacing primitives (4, 6, 8, 12, 16, 24 units)

**Form Management**
- React Hook Form for performant form state management
- Zod for schema validation with TypeScript integration via @hookform/resolvers

### Backend Architecture

**Server Framework**
- Express.js for HTTP server and API routing
- Node.js runtime with ES modules (type: "module")
- Session-based authentication using express-session with PostgreSQL session store

**Authentication System**
- Replit OpenID Connect (OIDC) integration via Passport.js strategy
- Session management with connect-pg-simple for PostgreSQL-backed session storage
- User identification through OIDC claims (sub claim as user ID)
- Protected routes using isAuthenticated middleware

**API Design**
- RESTful API endpoints under `/api` prefix
- Request/response logging middleware for debugging
- JSON request body parsing with raw body capture for webhook verification
- Standardized error handling with appropriate HTTP status codes

**Database Layer**
- PostgreSQL as the primary database (via Neon serverless)
- Drizzle ORM for type-safe database queries and schema management
- Database-first approach with migrations stored in `/migrations` directory
- Connection pooling via @neondatabase/serverless with WebSocket support

**Data Models**
- **Users**: Student profiles with verification status, driver information, emergency contacts, admin role
- **Rides**: Trip details including origin, destination, departure time, pricing, available seats, and map coordinates
- **Bookings**: Passenger reservations with status tracking, seat management, and payment status
- **Reviews**: Rating and feedback system for drivers and passengers
- **Messages**: Real-time chat between drivers and passengers for ride coordination
- **EmergencyAlerts**: Safety system for users to send SOS alerts during rides
- **SupportTickets**: Help center ticket system for user inquiries and issues
- **FAQs**: Frequently asked questions managed by admins for the help center
- **Sessions**: Server-side session storage for authentication state

**New Features (Latest Update)**
- **Student Verification**: .edu email validation with token-based verification system
  - Automatic token generation for .edu emails during registration
  - API endpoints: /api/auth/verify-email, /api/auth/request-verification
  - 24-hour token expiry with resend capability
  - Tokens not exposed in API responses (logged to console for development)
- **Messaging System**: In-app chat between drivers and passengers for ride coordination
  - Multi-passenger support: drivers can select which passenger to message
  - Server-side receiver derivation with explicit receiverId for drivers
  - Real-time message display with unread count
- **Safety Center**: Emergency alert system with notification persistence
  - Users can send SOS alerts with location and notes
  - Notifications persisted in database for each recipient (emergency contact, driver, admin)
  - Notification status tracking (pending/sent/delivered/failed)
  - Admin endpoints for notification management and manual follow-up
- **Help Center**: FAQ search and support ticket submission system
  - Users can view their tickets with admin responses
- **Admin Dashboard**: Platform management for users, rides, alerts, tickets, FAQs, and notifications
  - GET /api/admin/notifications/pending - view pending notifications
  - GET /api/admin/alerts/:id/notifications - view notifications for specific alert
  - PATCH /api/admin/notifications/:id/status - update notification status
- **Campus Map**: Leaflet/OpenStreetMap integration for viewing ride locations
- **EmergencyNotifications**: New data model for tracking notification delivery
  - Fields: alertId, recipientType, recipientContact, channel, status, message, attempts
  - Supports SMS, email, push, and in-app notification channels

**Storage Pattern**
- Repository pattern implementation via IStorage interface
- DatabaseStorage class encapsulating all database operations
- Type-safe queries using Drizzle ORM with schema relations
- Computed fields for related data (RideWithDriver, BookingWithDetails types)

### External Dependencies

**Payment Processing**
- Stripe integration for secure payment handling
- @stripe/stripe-js and @stripe/react-stripe-js for client-side payment UI
- Server-side Stripe SDK for payment intent creation and webhook processing
- Environment variable: STRIPE_SECRET_KEY required for payment operations

**Database**
- Neon Serverless PostgreSQL as the managed database provider
- WebSocket-based connection via @neondatabase/serverless
- Environment variable: DATABASE_URL required for database connectivity
- Drizzle Kit for schema migrations and database management

**Authentication**
- Replit OIDC provider for student authentication
- Environment variables: ISSUER_URL, REPL_ID, SESSION_SECRET
- Automatic user provisioning on first login via upsertUser pattern

**Development Tools**
- Replit-specific Vite plugins for development experience:
  - Runtime error overlay modal
  - Cartographer for code navigation
  - Dev banner for environment awareness

**Asset Management**
- Generated images stored in `/attached_assets/generated_images/`
- Static assets served from client-side build output
- Vite alias configuration for easy asset imports (@assets)

**Font Delivery**
- Google Fonts CDN for Inter and Poppins font families
- Preconnect hints for performance optimization
- Font weights: 400, 500, 600, 700 for various UI states

**Session Storage**
- PostgreSQL-backed session store via connect-pg-simple
- Session TTL: 7 days with automatic cleanup
- Secure, httpOnly cookies for session management