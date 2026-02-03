# Mini Tracker Map 

## 🚀 Setup Steps

### Step 1: Extract and Navigate
cd mini_tracker_map

### Step 2: Install Dependencies
flutter pub get

### Step 3: Run the Application
flutter run

### Step 4: Select Device or Emulator

### Step 5: Test the Application
1. App launches to Home Screen
2. Click on "Open Map" Button
3. Map loads with Pickup (Green), Drop (Red), and Vehicle (Blue) markers
4. Tap "Start Trip" to begin vehicle animation
5. Use Pause/Resume/Reset as needed
6. Toggle "Follow Vehicle" to enable/disable camera tracking

---

## Libraries Used

### Core Dependencies

| Library | Version | Purpose | Why Chosen |
|---------|---------|---------|------------|
| flutter_map | ^6.1.0 | OpenStreetMap integration | Free alternative, no API key needed, good offline support |
| latlong2 | ^0.9.0 | Coordinate calculations | Required by flutter_map for lat/lng handling |
| provider | ^6.1.1 | State management | Simple, efficient, recommended by Flutter team |
| http | ^1.1.0 | HTTP requests | Required for map tile downloads |
| geolocator | ^10.1.0 | Location utilities | For distance calculations and location services |

### Dev Dependencies

| Library | Version | Purpose |
|---------|---------|---------|
| flutter_test | sdk | Unit and widget testing |
| flutter_lints | ^3.0.0 | Code quality and linting |

---

## Assumptions & Tradeoffs

### Assumptions Made

1. Route Type
   - Assumption: Straight line route is acceptable
   - Reason: Requirements specified "straight line is fine, routing is bonus"
   - Impact: Simpler implementation, faster development

2. Trip Duration
   - Assumption: Fixed 60-second duration as specified
   - Reason: Requirements stated "Trip duration: 60 seconds"
   - Impact: Consistent user experience

3. Update Frequency
   - Assumption: 100ms update interval (10 FPS)
   - Reason: Balance between smoothness and performance
   - Impact: Smooth animation without battery drain

4. Coordinate System
   - Assumption: Guwahati coordinates are valid and accessible
   - Reason: Provided in requirements
   - Impact: App works best in this region


### Tradeoffs Made

#### 1. Straight Line vs Road Routing
Decision: Implemented straight line  
Tradeoff:
- Pros: Faster development, simpler code, no additional API costs
- Cons: Not realistic, doesn't follow roads
- Rationale: Requirements stated straight line is acceptable
- Future: Can add Google Directions API for road routing

#### 2. State Management: Provider vs BLoC
Decision: Used Provider  
Tradeoff:
- Pros: Simpler, less boilerplate, faster development, easier to understand
- Cons: Less scalable for very large apps
- Rationale: App is small-to-medium size, Provider is sufficient
- Future: Can migrate to BLoC if app grows significantly

#### 3. Dual Map Support vs Single Provider
Decision: Supported both Google Maps and OpenStreetMap  
Tradeoff:
- Pros: No API key needed for testing, fallback option, user flexibility
- Cons: More code to maintain, larger app size
- Rationale: Better user experience, easier testing
- Future: Can make map provider configurable via settings

#### 4. Animation Method: Timer vs AnimationController
Decision: Used Timer with linear interpolation  
Tradeoff:
- Pros: Precise control, predictable timing, simpler state management
- Cons: Slightly more manual than AnimationController
- Rationale: More control over pause/resume functionality
- Future: Could refactor to use AnimationController for more Flutter-native approach

#### 5. Distance Calculation: Client-side vs API
Decision: Client-side Haversine formula  
Tradeoff:
- Pros: No API calls, works offline, faster, no cost
- Cons: Straight line distance only (not road distance)
- Rationale: Sufficient for straight line routes
- Future: Use Google Distance Matrix API for road distance


## 🎯 Summary

### All Core Requirements Met:
- Map with markers
- Smooth vehicle animation
- 60-second trip duration
- Start/Pause/Reset controls
- Follow vehicle toggle
- Live location display
- Distance calculation
- ETA countdown
- Error handling
- Clean code with state management
