# Design Guidelines: Student Ride-Sharing App

## Design Approach

**Reference-Based Approach** drawing inspiration from:
- **Uber/Lyft**: Clean ride card layouts, map integration, status tracking
- **BlaBlaCar**: Trust-building elements, passenger-driver profiles, cost transparency
- **Instagram**: Social profile elements, photo-centric user profiles
- **Campus aesthetic**: Youthful, trustworthy, community-focused

**Core Principle**: Build trust through transparency, clarity, and friendly design that appeals to college students while maintaining professionalism for safety features.

## Typography System

**Primary Font**: Inter (Google Fonts) - modern, highly legible
**Secondary Font**: Poppins (Google Fonts) - friendly headings

**Hierarchy**:
- Hero Headlines: Poppins Bold, text-5xl to text-6xl
- Section Headers: Poppins SemiBold, text-3xl to text-4xl
- Ride Card Titles: Poppins Medium, text-lg to text-xl
- Body Text: Inter Regular, text-base
- Small Details (time, distance): Inter Medium, text-sm
- Micro Labels: Inter Medium, text-xs uppercase tracking-wide

## Layout & Spacing System

**Tailwind Spacing Primitives**: Use 4, 6, 8, 12, 16, 24 units
- Component padding: p-4, p-6, p-8
- Section spacing: py-16, py-24
- Card gaps: gap-4, gap-6
- Tight spacing (badges, tags): gap-2, p-2

**Container Strategy**:
- Max width: max-w-7xl for main content
- Forms/Details: max-w-2xl centered
- Full-width for maps and hero sections

## Page Structures

### Landing Page (Marketing)
**Layout**: 7 sections, mobile-first responsive

1. **Hero Section** (100vh on desktop, 90vh mobile):
   - Large hero image showing students happily sharing a ride
   - Centered headline with blurred-background CTA buttons
   - Trust indicators below fold: "10,000+ rides shared" "Verified students only"

2. **How It Works** (3-column grid on desktop, stack on mobile):
   - Icon-driven process cards (Sign up → Find Rides → Share Costs)
   - Each card: large icon, title, 2-line description

3. **Features Grid** (2x2 grid desktop, stack mobile):
   - Feature cards with icons: Safety First, Cost Splitting, Campus Integration, Verified Community
   - Each includes benefit-focused copy

4. **Safety & Trust** (2-column: text + image):
   - Left: Safety features list with checkmarks
   - Right: Image of verification badge/safety features

5. **Student Testimonials** (3-column cards):
   - Photo, quote, name, university
   - Authentic student photos build trust

6. **Stats Section** (4-column on desktop):
   - Large numbers: Rides Shared, CO2 Saved, Students Connected, Average Savings
   - Icon above each stat

7. **CTA Section** (centered, py-24):
   - Secondary headline, primary CTA, app store buttons
   - Background: subtle campus-themed pattern

### App Dashboard
**Layout**: Sidebar navigation (collapsible on mobile) + main content area

**Navigation**: Vertical sidebar with icons + labels
- Find Rides, My Rides, Offer Ride, Messages, Profile, Settings

**Main Content**: 
- Dashboard cards for upcoming rides, ride requests, quick stats
- Use card-based layouts throughout (gap-6 grid)

### Ride Search/Browse
**Layout**: Filter sidebar (drawer on mobile) + ride cards grid

**Ride Cards**: 
- Prominent driver photo + rating (top-left)
- Route visualization (origin → destination with time)
- Key info: departure time, available seats, price per seat
- Quick action: "Request Seat" button
- Badges: "Verified Student" "Rated 4.8★" "Leaving in 2h"

### Ride Details Page
**Layout**: Split 60/40 on desktop, stack on mobile
- Left: Map showing route, driver profile card, vehicle info
- Right: Booking panel with price breakdown, seat selection, payment

### User Profile
**Layout**: Cover photo + profile photo (Instagram-style)
- Profile stats row: Rides Given, Rides Taken, Rating, Member Since
- About section, Vehicle info (for drivers), Reviews grid
- Verification badges prominently displayed

## Component Library

### Cards
- Elevated shadow: shadow-md hover:shadow-lg transition
- Rounded corners: rounded-xl
- Padding: p-6 for content cards
- Border: optional subtle border-gray-200

### Buttons
- Primary: Large, rounded-lg, px-6 py-3, font-medium
- Secondary: Outline style with hover fill
- Icon buttons: rounded-full for actions
- On images: backdrop-blur-md with semi-transparent background

### Forms
- Input fields: rounded-lg, border-gray-300, focus:ring-2
- Labels: text-sm font-medium mb-2
- Helper text: text-xs text-gray-500
- Inline validation with icon indicators

### Badges & Tags
- Rounded-full, px-3 py-1, text-xs font-medium
- Different variants: success (verified), info (seats available), warning (leaving soon)

### Navigation
- Clean iconography from Heroicons
- Active state: accent border or background
- Mobile: bottom tab bar for primary actions

### Modals & Overlays
- Backdrop: backdrop-blur-sm
- Content: rounded-2xl, max-w-lg centered
- Close button: top-right, rounded-full icon button

## Images

**Hero Image**: 
- Full-width, 100vh hero showing diverse college students in/around a car, laughing and interacting
- Atmosphere: Sunny campus setting, friendly and safe
- Treatment: Slight overlay gradient for text readability

**Section Images**:
- Safety section: Close-up of verification badge on phone screen
- Feature showcases: UI mockups on phone screens in student hands
- Testimonials: Authentic, candid student headshots
- Background patterns: Subtle campus elements (buildings silhouettes, maps) as decorative accents

**Profile Photos**: Circular avatars throughout (rounded-full)

**Vehicle Photos**: 4:3 aspect ratio, rounded-lg

## Special Interactions

**Map Integration**: 
- Full-screen capable
- Custom markers for pickup/dropoff
- Route visualization with estimated time

**Rating System**:
- Star icons (Heroicons: StarIcon)
- Display as filled/half/empty stars
- Aggregate rating with review count

**Real-time Updates**:
- Status badges that update (Waiting, Confirmed, In Progress, Completed)
- Toast notifications for ride updates

**Cost Display**:
- Large, prominent pricing
- Breakdown revealed on click/hover
- Transparent fee structure

## Accessibility & Mobile
- Touch targets: minimum 44px height for all interactive elements
- Form inputs: large enough for mobile keyboards (h-12 minimum)
- Bottom sheets for mobile actions (instead of dropdowns)
- Sticky headers with back navigation on mobile
- Pull-to-refresh on lists

This design creates a trustworthy, modern student ride-sharing platform that balances safety-focused professionalism with youthful, campus-friendly aesthetics.