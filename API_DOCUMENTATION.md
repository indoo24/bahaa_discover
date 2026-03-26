# Bahaa Discover - Backend API Documentation

## Overview
This document provides comprehensive specifications for developing the backend API for the Bahaa Discover tourism application. The API should follow RESTful principles and return JSON responses.

---

## Base URL
```
Production: https://api.bahaa-discover.com/v1
Development: https://dev-api.bahaa-discover.com/v1
```

---

## Authentication
All endpoints (except public ones) require JWT authentication.

**Headers:**
```
Authorization: Bearer {jwt_token}
Content-Type: application/json
Accept-Language: ar | en
```

---

## Database Schema

### 1. Users Table
Stores user account information and authentication data.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique user identifier |
| email | VARCHAR(255) | UNIQUE, NOT NULL | User email address |
| phone | VARCHAR(20) | UNIQUE | User phone number |
| password_hash | VARCHAR(255) | NOT NULL | Hashed password |
| full_name | VARCHAR(255) | NOT NULL | User's full name |
| avatar_url | TEXT | NULLABLE | Profile picture URL |
| date_of_birth | DATE | NULLABLE | User's birth date |
| gender | ENUM('male', 'female', 'other') | NULLABLE | User gender |
| is_premium | BOOLEAN | DEFAULT FALSE | Premium subscription status |
| premium_expires_at | TIMESTAMP | NULLABLE | Premium expiration date |
| total_points | INTEGER | DEFAULT 0 | Gamification points |
| total_visits | INTEGER | DEFAULT 0 | Number of places visited |
| is_verified | BOOLEAN | DEFAULT FALSE | Email verification status |
| is_active | BOOLEAN | DEFAULT TRUE | Account active status |
| created_at | TIMESTAMP | DEFAULT NOW() | Account creation timestamp |
| updated_at | TIMESTAMP | DEFAULT NOW() | Last update timestamp |

**Indexes:**
- `idx_users_email` on `email`
- `idx_users_phone` on `phone`
- `idx_users_premium` on `is_premium, premium_expires_at`

---

### 2. Places Table
Stores information about tourism places (attractions, hotels, restaurants, cafes).

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique place identifier |
| name_ar | VARCHAR(255) | NOT NULL | Arabic place name |
| name_en | VARCHAR(255) | NOT NULL | English place name |
| type | ENUM | NOT NULL | forest, heritage_village, park, mountain, market, hotel, restaurant, cafe |
| category | ENUM | NOT NULL | nature, culture, accommodation, food, adventure |
| description_ar | TEXT | NOT NULL | Arabic description |
| description_en | TEXT | NOT NULL | English description |
| latitude | DECIMAL(10,8) | NOT NULL | Location latitude |
| longitude | DECIMAL(11,8) | NOT NULL | Location longitude |
| address_ar | VARCHAR(500) | NOT NULL | Arabic address |
| address_en | VARCHAR(500) | NOT NULL | English address |
| rating | DECIMAL(2,1) | DEFAULT 0.0 | Average rating (0.0-5.0) |
| reviews_count | INTEGER | DEFAULT 0 | Number of reviews |
| visit_count | INTEGER | DEFAULT 0 | Total visits counter |
| crowd_level | ENUM('low', 'medium', 'high') | DEFAULT 'medium' | Current crowd level |
| is_open | BOOLEAN | DEFAULT TRUE | Currently open status |
| opening_hours | TEXT | NULLABLE | Opening hours description |
| entry_fee_ar | VARCHAR(100) | NULLABLE | Arabic entry fee |
| entry_fee_en | VARCHAR(100) | NULLABLE | English entry fee |
| best_time_to_visit | ENUM | NULLABLE | morning, afternoon, evening, night, year_round, summer, winter |
| is_sponsored | BOOLEAN | DEFAULT FALSE | Sponsored/featured status |
| is_offline_ready | BOOLEAN | DEFAULT FALSE | Offline content available |
| has_ar_guide | BOOLEAN | DEFAULT FALSE | AR guide available |
| best_for_photos | BOOLEAN | DEFAULT FALSE | Photography recommended |
| is_active | BOOLEAN | DEFAULT TRUE | Place active status |
| sponsor_order | INTEGER | NULLABLE | Sponsored places ordering |
| created_at | TIMESTAMP | DEFAULT NOW() | Creation timestamp |
| updated_at | TIMESTAMP | DEFAULT NOW() | Last update timestamp |

**Indexes:**
- `idx_places_type` on `type`
- `idx_places_category` on `category`
- `idx_places_sponsored` on `is_sponsored, sponsor_order`
- `idx_places_location` on `latitude, longitude` (Spatial index)
- `idx_places_rating` on `rating`

---

### 3. Place Images Table
Stores multiple images for each place.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique image identifier |
| place_id | UUID | FOREIGN KEY | Reference to places table |
| image_url | TEXT | NOT NULL | Image URL |
| thumbnail_url | TEXT | NULLABLE | Thumbnail URL |
| display_order | INTEGER | DEFAULT 0 | Image display order |
| is_primary | BOOLEAN | DEFAULT FALSE | Primary image flag |
| created_at | TIMESTAMP | DEFAULT NOW() | Upload timestamp |

**Indexes:**
- `idx_place_images_place_id` on `place_id`

---

### 4. Place Facilities Table
Junction table for place facilities/amenities.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique identifier |
| place_id | UUID | FOREIGN KEY | Reference to places table |
| facility | ENUM | NOT NULL | parking, restrooms, wifi, restaurant, cafe, playground, prayer_room, disabled_access, camping, picnic_area, swimming_pool, spa, gym, room_service, outdoor_seating, kids_area, viewpoints |
| created_at | TIMESTAMP | DEFAULT NOW() | Creation timestamp |

**Indexes:**
- `idx_place_facilities_place_id` on `place_id`
- UNIQUE constraint on `(place_id, facility)`

---

### 5. Place Tags Table
Junction table for place tags.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique identifier |
| place_id | UUID | FOREIGN KEY | Reference to places table |
| tag | VARCHAR(50) | NOT NULL | Tag name |
| created_at | TIMESTAMP | DEFAULT NOW() | Creation timestamp |

**Indexes:**
- `idx_place_tags_place_id` on `place_id`
- `idx_place_tags_tag` on `tag`

---

### 6. Events Table
Stores information about events and activities.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique event identifier |
| title_ar | VARCHAR(255) | NOT NULL | Arabic event title |
| title_en | VARCHAR(255) | NOT NULL | English event title |
| description_ar | TEXT | NOT NULL | Arabic description |
| description_en | TEXT | NOT NULL | English description |
| category | ENUM | NOT NULL | cultural, sports, entertainment, educational, seasonal |
| start_date | TIMESTAMP | NOT NULL | Event start date/time |
| end_date | TIMESTAMP | NOT NULL | Event end date/time |
| location_name_ar | VARCHAR(255) | NOT NULL | Arabic location name |
| location_name_en | VARCHAR(255) | NOT NULL | English location name |
| latitude | DECIMAL(10,8) | NOT NULL | Event location latitude |
| longitude | DECIMAL(11,8) | NOT NULL | Event location longitude |
| organizer | VARCHAR(255) | NULLABLE | Event organizer name |
| contact_phone | VARCHAR(20) | NULLABLE | Contact phone number |
| contact_email | VARCHAR(255) | NULLABLE | Contact email |
| ticket_price_ar | VARCHAR(100) | NULLABLE | Arabic ticket price |
| ticket_price_en | VARCHAR(100) | NULLABLE | English ticket price |
| capacity | INTEGER | NULLABLE | Maximum attendees |
| registered_count | INTEGER | DEFAULT 0 | Current registrations |
| image_url | TEXT | NULLABLE | Event banner image |
| is_featured | BOOLEAN | DEFAULT FALSE | Featured event flag |
| is_active | BOOLEAN | DEFAULT TRUE | Event active status |
| created_at | TIMESTAMP | DEFAULT NOW() | Creation timestamp |
| updated_at | TIMESTAMP | DEFAULT NOW() | Last update timestamp |

**Indexes:**
- `idx_events_dates` on `start_date, end_date`
- `idx_events_category` on `category`
- `idx_events_featured` on `is_featured`

---

### 7. Trails Table
Stores hiking/walking trail information.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique trail identifier |
| name_ar | VARCHAR(255) | NOT NULL | Arabic trail name |
| name_en | VARCHAR(255) | NOT NULL | English trail name |
| description_ar | TEXT | NOT NULL | Arabic description |
| description_en | TEXT | NOT NULL | English description |
| difficulty | ENUM('easy', 'moderate', 'hard') | NOT NULL | Trail difficulty level |
| length_km | DECIMAL(5,2) | NOT NULL | Trail length in kilometers |
| duration_hours | DECIMAL(3,1) | NOT NULL | Estimated duration |
| elevation_gain_m | INTEGER | NULLABLE | Elevation gain in meters |
| trail_type | ENUM | NOT NULL | loop, out_and_back, point_to_point |
| start_latitude | DECIMAL(10,8) | NOT NULL | Start point latitude |
| start_longitude | DECIMAL(11,8) | NOT NULL | Start point longitude |
| rating | DECIMAL(2,1) | DEFAULT 0.0 | Average rating |
| reviews_count | INTEGER | DEFAULT 0 | Number of reviews |
| completion_count | INTEGER | DEFAULT 0 | Times completed |
| image_url | TEXT | NULLABLE | Trail image |
| best_season | VARCHAR(100) | NULLABLE | Best season to hike |
| is_active | BOOLEAN | DEFAULT TRUE | Trail active status |
| created_at | TIMESTAMP | DEFAULT NOW() | Creation timestamp |
| updated_at | TIMESTAMP | DEFAULT NOW() | Last update timestamp |

**Indexes:**
- `idx_trails_difficulty` on `difficulty`
- `idx_trails_rating` on `rating`

---

### 8. Trail Waypoints Table
Stores GPS waypoints for trails.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique waypoint identifier |
| trail_id | UUID | FOREIGN KEY | Reference to trails table |
| latitude | DECIMAL(10,8) | NOT NULL | Waypoint latitude |
| longitude | DECIMAL(11,8) | NOT NULL | Waypoint longitude |
| sequence_order | INTEGER | NOT NULL | Order in trail |
| description_ar | VARCHAR(255) | NULLABLE | Arabic description |
| description_en | VARCHAR(255) | NULLABLE | English description |
| created_at | TIMESTAMP | DEFAULT NOW() | Creation timestamp |

**Indexes:**
- `idx_trail_waypoints_trail_id` on `trail_id, sequence_order`

---

### 9. Badges Table
Stores gamification badges/achievements.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique badge identifier |
| name_ar | VARCHAR(255) | NOT NULL | Arabic badge name |
| name_en | VARCHAR(255) | NOT NULL | English badge name |
| description_ar | TEXT | NOT NULL | Arabic description |
| description_en | TEXT | NOT NULL | English description |
| icon_url | TEXT | NOT NULL | Badge icon image URL |
| points | INTEGER | NOT NULL | Points awarded |
| requirement_type | ENUM | NOT NULL | visits, events, trails, reviews, check_ins |
| requirement_count | INTEGER | NOT NULL | Required count to unlock |
| rarity | ENUM('common', 'rare', 'epic', 'legendary') | DEFAULT 'common' | Badge rarity level |
| is_active | BOOLEAN | DEFAULT TRUE | Badge active status |
| created_at | TIMESTAMP | DEFAULT NOW() | Creation timestamp |

**Indexes:**
- `idx_badges_requirement` on `requirement_type`
- `idx_badges_rarity` on `rarity`

---

### 10. User Badges Table
Junction table tracking user earned badges.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique identifier |
| user_id | UUID | FOREIGN KEY | Reference to users table |
| badge_id | UUID | FOREIGN KEY | Reference to badges table |
| earned_at | TIMESTAMP | DEFAULT NOW() | When badge was earned |
| is_displayed | BOOLEAN | DEFAULT TRUE | Show on profile |

**Indexes:**
- `idx_user_badges_user_id` on `user_id`
- UNIQUE constraint on `(user_id, badge_id)`

---

### 11. Reviews Table
Stores user reviews for places.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique review identifier |
| user_id | UUID | FOREIGN KEY | Reference to users table |
| place_id | UUID | FOREIGN KEY | Reference to places table |
| rating | INTEGER | NOT NULL | Rating (1-5) |
| title | VARCHAR(255) | NULLABLE | Review title |
| comment | TEXT | NOT NULL | Review text |
| visit_date | DATE | NULLABLE | When they visited |
| is_verified_visit | BOOLEAN | DEFAULT FALSE | Verified check-in |
| helpful_count | INTEGER | DEFAULT 0 | Helpful votes |
| is_active | BOOLEAN | DEFAULT TRUE | Review active status |
| created_at | TIMESTAMP | DEFAULT NOW() | Review timestamp |
| updated_at | TIMESTAMP | DEFAULT NOW() | Last update timestamp |

**Indexes:**
- `idx_reviews_place_id` on `place_id`
- `idx_reviews_user_id` on `user_id`
- `idx_reviews_rating` on `rating`

---

### 12. User Visits Table
Tracks user check-ins/visits to places.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique visit identifier |
| user_id | UUID | FOREIGN KEY | Reference to users table |
| place_id | UUID | FOREIGN KEY | Reference to places table |
| visited_at | TIMESTAMP | DEFAULT NOW() | Visit timestamp |
| check_in_latitude | DECIMAL(10,8) | NULLABLE | Check-in location lat |
| check_in_longitude | DECIMAL(11,8) | NULLABLE | Check-in location lng |
| points_earned | INTEGER | DEFAULT 0 | Points from visit |

**Indexes:**
- `idx_user_visits_user_id` on `user_id`
- `idx_user_visits_place_id` on `place_id`
- `idx_user_visits_date` on `visited_at`

---

### 13. User Favorites Table
Stores user bookmarked/favorite places.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique identifier |
| user_id | UUID | FOREIGN KEY | Reference to users table |
| place_id | UUID | FOREIGN KEY | Reference to places table |
| created_at | TIMESTAMP | DEFAULT NOW() | Bookmark timestamp |

**Indexes:**
- `idx_user_favorites_user_id` on `user_id`
- UNIQUE constraint on `(user_id, place_id)`

---

### 14. Notifications Table
Stores push notifications sent to users.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique notification identifier |
| user_id | UUID | FOREIGN KEY | Reference to users table |
| title_ar | VARCHAR(255) | NOT NULL | Arabic notification title |
| title_en | VARCHAR(255) | NOT NULL | English notification title |
| body_ar | TEXT | NOT NULL | Arabic notification body |
| body_en | TEXT | NOT NULL | English notification body |
| type | ENUM | NOT NULL | event, offer, achievement, system, reminder |
| reference_id | UUID | NULLABLE | Related entity ID |
| reference_type | VARCHAR(50) | NULLABLE | Entity type (place, event, etc) |
| is_read | BOOLEAN | DEFAULT FALSE | Read status |
| sent_at | TIMESTAMP | DEFAULT NOW() | Sent timestamp |

**Indexes:**
- `idx_notifications_user_id` on `user_id, is_read`
- `idx_notifications_type` on `type`

---

### 15. Advertisements Table
Stores promotional ads/banners.

| Field | Type | Constraints | Description |
|-------|------|-------------|-------------|
| id | UUID | PRIMARY KEY | Unique ad identifier |
| title_ar | VARCHAR(255) | NOT NULL | Arabic ad title |
| title_en | VARCHAR(255) | NOT NULL | English ad title |
| description_ar | TEXT | NULLABLE | Arabic description |
| description_en | TEXT | NULLABLE | English description |
| image_url | TEXT | NOT NULL | Ad banner image |
| link_url | TEXT | NULLABLE | Target URL when clicked |
| placement | ENUM | NOT NULL | home_banner, explore_banner, place_details, events_banner |
| display_order | INTEGER | DEFAULT 0 | Display priority |
| start_date | TIMESTAMP | NOT NULL | Campaign start date |
| end_date | TIMESTAMP | NOT NULL | Campaign end date |
| click_count | INTEGER | DEFAULT 0 | Total clicks |
| impression_count | INTEGER | DEFAULT 0 | Total views |
| is_active | BOOLEAN | DEFAULT TRUE | Ad active status |
| created_at | TIMESTAMP | DEFAULT NOW() | Creation timestamp |

**Indexes:**
- `idx_ads_placement` on `placement, is_active`
- `idx_ads_dates` on `start_date, end_date`

---

## API Endpoints

### Authentication Endpoints

#### 1. Register User
```
POST /auth/register
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "phone": "+966501234567",
  "password": "SecurePassword123",
  "full_name": "Ahmed Ali",
  "date_of_birth": "1990-05-15",
  "gender": "male"
}
```

**Response (201 Created):**
```json
{
  "success": true,
  "message": "تم التسجيل بنجاح",
  "data": {
    "user": {
      "id": "uuid",
      "email": "user@example.com",
      "full_name": "Ahmed Ali",
      "is_premium": false,
      "total_points": 0
    },
    "token": "jwt_token_here"
  }
}
```

---

#### 2. Login
```
POST /auth/login
```

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "SecurePassword123"
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "email": "user@example.com",
      "full_name": "Ahmed Ali",
      "avatar_url": "https://...",
      "is_premium": false,
      "total_points": 150,
      "total_visits": 5
    },
    "token": "jwt_token_here"
  }
}
```

---

#### 3. Refresh Token
```
POST /auth/refresh
```

**Headers:**
```
Authorization: Bearer {old_token}
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "token": "new_jwt_token_here"
  }
}
```

---

#### 4. Logout
```
POST /auth/logout
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم تسجيل الخروج بنجاح"
}
```

---

### Places Endpoints

#### 5. Get All Places
```
GET /places
```

**Query Parameters:**
- `page` (integer, default: 1) - Page number
- `limit` (integer, default: 20) - Items per page
- `type` (string, optional) - Filter by type
- `category` (string, optional) - Filter by category
- `is_sponsored` (boolean, optional) - Filter sponsored places
- `min_rating` (decimal, optional) - Minimum rating filter
- `search` (string, optional) - Search in names and descriptions
- `lat` (decimal, optional) - User latitude for distance calculation
- `lng` (decimal, optional) - User longitude for distance calculation
- `sort_by` (string, default: 'rating') - Sort field (rating, distance, visits, name)
- `sort_order` (string, default: 'desc') - Sort order (asc, desc)

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "places": [
      {
        "id": "uuid",
        "name": "غابة رغدان",
        "nameEn": "Raghdan Forest",
        "type": "forest",
        "category": "nature",
        "description": "غابة كثيفة...",
        "descriptionEn": "Dense forest...",
        "images": [
          "https://example.com/image1.jpg",
          "https://example.com/image2.jpg"
        ],
        "location": {
          "latitude": 20.0129,
          "longitude": 41.4677,
          "address": "طريق الملك فهد، الباحة",
          "addressEn": "King Fahd Road, Al Baha"
        },
        "rating": 4.8,
        "reviewsCount": 342,
        "visitCount": 5420,
        "crowdLevel": "medium",
        "distance": 2.5,
        "facilities": ["parking", "restrooms", "cafe", "playground"],
        "isOpen": true,
        "openingHours": "6:00 AM - 9:00 PM",
        "entryFee": "مجاني",
        "entryFeeEn": "Free",
        "bestTimeToVisit": "morning",
        "isSponsored": false,
        "isOfflineReady": true,
        "hasARGuide": false,
        "bestForPhotos": true,
        "tags": ["nature", "family_friendly", "photography"]
      }
    ],
    "pagination": {
      "current_page": 1,
      "total_pages": 5,
      "total_items": 100,
      "items_per_page": 20
    }
  }
}
```

---

#### 6. Get Place by ID
```
GET /places/{place_id}
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "place": {
      "id": "uuid",
      "name": "غابة رغدان",
      "nameEn": "Raghdan Forest",
      // ... all place fields
      "weather": {
        "temperature": 22,
        "condition": "صافي",
        "conditionEn": "Clear",
        "humidity": 45
      },
      "recent_reviews": [
        {
          "id": "uuid",
          "user": {
            "id": "uuid",
            "full_name": "Ahmed Ali",
            "avatar_url": "https://..."
          },
          "rating": 5,
          "comment": "مكان رائع جداً",
          "created_at": "2025-12-10T14:30:00Z"
        }
      ]
    }
  }
}
```

---

#### 7. Add New Place (Admin Only)
```
POST /places
```

**Request Body:**
```json
{
  "name_ar": "فندق قصر الباحة",
  "name_en": "Al Baha Palace Hotel",
  "type": "hotel",
  "category": "accommodation",
  "description_ar": "فندق فخم...",
  "description_en": "Luxurious hotel...",
  "latitude": 20.0145,
  "longitude": 41.4698,
  "address_ar": "شارع الملك عبدالعزيز",
  "address_en": "King Abdulaziz Street",
  "opening_hours": "24 hours",
  "entry_fee_ar": "550 ريال/الليلة",
  "entry_fee_en": "550 SAR/night",
  "is_sponsored": true,
  "facilities": ["parking", "restaurant", "wifi", "swimming_pool"],
  "tags": ["luxury", "family_friendly", "business"]
}
```

**Response (201 Created):**
```json
{
  "success": true,
  "message": "تمت إضافة المكان بنجاح",
  "data": {
    "place_id": "uuid"
  }
}
```

---

#### 8. Update Place (Admin Only)
```
PUT /places/{place_id}
```

**Request Body:** Same as Add Place

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم تحديث المكان بنجاح"
}
```

---

#### 9. Delete Place (Admin Only)
```
DELETE /places/{place_id}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم حذف المكان بنجاح"
}
```

---

### Events Endpoints

#### 10. Get All Events
```
GET /events
```

**Query Parameters:**
- `page` (integer, default: 1)
- `limit` (integer, default: 20)
- `category` (string, optional) - Filter by category
- `status` (string, optional) - upcoming, ongoing, past
- `search` (string, optional) - Search query
- `start_date` (date, optional) - Filter events after date
- `end_date` (date, optional) - Filter events before date

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "events": [
      {
        "id": "uuid",
        "title": "مهرجان الباحة الشتوي",
        "titleEn": "Al Baha Winter Festival",
        "description": "مهرجان شتوي متكامل...",
        "descriptionEn": "Complete winter festival...",
        "category": "cultural",
        "startDate": "2025-12-20T16:00:00Z",
        "endDate": "2026-01-05T23:00:00Z",
        "status": "upcoming",
        "location": {
          "name": "حديقة الأمير حسام",
          "nameEn": "Prince Hussam Park",
          "latitude": 20.0156,
          "longitude": 41.4689
        },
        "organizer": "هيئة السياحة",
        "contactPhone": "+966501234567",
        "contactEmail": "info@bahafestival.com",
        "ticketPrice": "50 ريال",
        "ticketPriceEn": "50 SAR",
        "capacity": 5000,
        "registeredCount": 1234,
        "imageUrl": "https://example.com/event.jpg",
        "isFeatured": true
      }
    ],
    "pagination": {
      "current_page": 1,
      "total_pages": 3,
      "total_items": 45,
      "items_per_page": 20
    }
  }
}
```

---

#### 11. Get Event by ID
```
GET /events/{event_id}
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "event": {
      // ... all event fields
    }
  }
}
```

---

#### 12. Register for Event
```
POST /events/{event_id}/register
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم التسجيل في الفعالية بنجاح",
  "data": {
    "registration_id": "uuid",
    "qr_code": "base64_encoded_qr_code"
  }
}
```

---

### Trails Endpoints

#### 13. Get All Trails
```
GET /trails
```

**Query Parameters:**
- `page` (integer, default: 1)
- `limit` (integer, default: 20)
- `difficulty` (string, optional) - easy, moderate, hard
- `min_length` (decimal, optional) - Minimum length in km
- `max_length` (decimal, optional) - Maximum length in km
- `sort_by` (string, default: 'rating') - rating, length, difficulty

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "trails": [
      {
        "id": "uuid",
        "name": "مسار قمة الجبل",
        "nameEn": "Mountain Peak Trail",
        "description": "مسار جبلي مميز...",
        "descriptionEn": "Distinctive mountain trail...",
        "difficulty": "moderate",
        "lengthKm": 5.2,
        "durationHours": 2.5,
        "elevationGain": 450,
        "trailType": "loop",
        "startPoint": {
          "latitude": 20.0234,
          "longitude": 41.4567
        },
        "rating": 4.6,
        "reviewsCount": 89,
        "completionCount": 342,
        "imageUrl": "https://example.com/trail.jpg",
        "bestSeason": "الربيع والخريف"
      }
    ],
    "pagination": {
      "current_page": 1,
      "total_pages": 2,
      "total_items": 25,
      "items_per_page": 20
    }
  }
}
```

---

#### 14. Get Trail with Waypoints
```
GET /trails/{trail_id}
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "trail": {
      "id": "uuid",
      "name": "مسار قمة الجبل",
      // ... all trail fields
      "waypoints": [
        {
          "id": "uuid",
          "latitude": 20.0234,
          "longitude": 41.4567,
          "sequenceOrder": 1,
          "description": "نقطة البداية",
          "descriptionEn": "Starting point"
        },
        {
          "id": "uuid",
          "latitude": 20.0245,
          "longitude": 41.4578,
          "sequenceOrder": 2,
          "description": "نقطة المراقبة",
          "descriptionEn": "Viewpoint"
        }
      ]
    }
  }
}
```

---

#### 15. Complete Trail
```
POST /trails/{trail_id}/complete
```

**Request Body:**
```json
{
  "completion_time_minutes": 145,
  "rating": 5,
  "comment": "مسار رائع"
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم تسجيل إنجاز المسار",
  "data": {
    "points_earned": 50,
    "badges_unlocked": [
      {
        "id": "uuid",
        "name": "مستكشف المسارات",
        "icon_url": "https://..."
      }
    ]
  }
}
```

---

### Badges & Gamification Endpoints

#### 16. Get All Badges
```
GET /badges
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "badges": [
      {
        "id": "uuid",
        "name": "مستكشف مبتدئ",
        "nameEn": "Beginner Explorer",
        "description": "قم بزيارة 5 أماكن",
        "descriptionEn": "Visit 5 places",
        "iconUrl": "https://example.com/badge.png",
        "points": 50,
        "requirementType": "visits",
        "requirementCount": 5,
        "rarity": "common",
        "isUnlocked": true,
        "progress": {
          "current": 5,
          "required": 5
        },
        "unlockedAt": "2025-12-01T10:30:00Z"
      }
    ]
  }
}
```

---

#### 17. Get User Profile & Stats
```
GET /users/profile
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": "uuid",
      "full_name": "Ahmed Ali",
      "email": "user@example.com",
      "avatar_url": "https://...",
      "is_premium": false,
      "premium_expires_at": null,
      "total_points": 450,
      "total_visits": 12,
      "badges_count": 5,
      "created_at": "2025-10-15T08:00:00Z"
    },
    "stats": {
      "places_visited": 12,
      "events_attended": 3,
      "trails_completed": 4,
      "reviews_written": 8,
      "total_distance_km": 23.5
    },
    "recent_badges": [
      {
        "id": "uuid",
        "name": "مصور محترف",
        "icon_url": "https://...",
        "earned_at": "2025-12-05T14:20:00Z"
      }
    ]
  }
}
```

---

#### 18. Update User Profile
```
PUT /users/profile
```

**Request Body:**
```json
{
  "full_name": "Ahmed Ali",
  "phone": "+966501234567",
  "date_of_birth": "1990-05-15",
  "avatar_url": "https://..."
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم تحديث الملف الشخصي بنجاح"
}
```

---

### Reviews Endpoints

#### 19. Add Review
```
POST /places/{place_id}/reviews
```

**Request Body:**
```json
{
  "rating": 5,
  "title": "مكان رائع",
  "comment": "تجربة ممتازة، المكان نظيف ومنظم...",
  "visit_date": "2025-12-10"
}
```

**Response (201 Created):**
```json
{
  "success": true,
  "message": "تم إضافة التقييم بنجاح",
  "data": {
    "review_id": "uuid",
    "points_earned": 10
  }
}
```

---

#### 20. Get Place Reviews
```
GET /places/{place_id}/reviews
```

**Query Parameters:**
- `page` (integer, default: 1)
- `limit` (integer, default: 20)
- `sort_by` (string, default: 'recent') - recent, helpful, rating

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "reviews": [
      {
        "id": "uuid",
        "user": {
          "id": "uuid",
          "full_name": "Ahmed Ali",
          "avatar_url": "https://..."
        },
        "rating": 5,
        "title": "مكان رائع",
        "comment": "تجربة ممتازة...",
        "visitDate": "2025-12-10",
        "isVerifiedVisit": true,
        "helpfulCount": 15,
        "createdAt": "2025-12-10T16:30:00Z"
      }
    ],
    "pagination": {
      "current_page": 1,
      "total_pages": 5,
      "total_items": 95,
      "items_per_page": 20
    },
    "summary": {
      "average_rating": 4.7,
      "total_reviews": 95,
      "rating_distribution": {
        "5": 60,
        "4": 25,
        "3": 8,
        "2": 1,
        "1": 1
      }
    }
  }
}
```

---

### Favorites & Visits Endpoints

#### 21. Add Place to Favorites
```
POST /favorites/{place_id}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تمت الإضافة إلى المفضلة"
}
```

---

#### 22. Remove from Favorites
```
DELETE /favorites/{place_id}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم الحذف من المفضلة"
}
```

---

#### 23. Get User Favorites
```
GET /favorites
```

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "favorites": [
      {
        "place": {
          // ... place object
        },
        "added_at": "2025-12-01T10:00:00Z"
      }
    ]
  }
}
```

---

#### 24. Check-In to Place
```
POST /places/{place_id}/check-in
```

**Request Body:**
```json
{
  "latitude": 20.0129,
  "longitude": 41.4677
}
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم تسجيل الزيارة بنجاح",
  "data": {
    "visit_id": "uuid",
    "points_earned": 20,
    "badges_unlocked": [],
    "total_visits": 13
  }
}
```

---

#### 25. Get User Visit History
```
GET /visits
```

**Query Parameters:**
- `page` (integer, default: 1)
- `limit` (integer, default: 20)

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "visits": [
      {
        "id": "uuid",
        "place": {
          "id": "uuid",
          "name": "غابة رغدان",
          "imageUrl": "https://..."
        },
        "visited_at": "2025-12-10T14:30:00Z",
        "points_earned": 20
      }
    ],
    "pagination": {
      "current_page": 1,
      "total_pages": 2,
      "total_items": 12,
      "items_per_page": 20
    }
  }
}
```

---

### Notifications Endpoints

#### 26. Get User Notifications
```
GET /notifications
```

**Query Parameters:**
- `page` (integer, default: 1)
- `limit` (integer, default: 20)
- `unread_only` (boolean, default: false)

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "notifications": [
      {
        "id": "uuid",
        "title": "فعالية جديدة",
        "body": "تم إضافة فعالية قريبة منك",
        "type": "event",
        "referenceId": "event_uuid",
        "referenceType": "event",
        "isRead": false,
        "sentAt": "2025-12-10T10:00:00Z"
      }
    ],
    "unread_count": 5,
    "pagination": {
      "current_page": 1,
      "total_pages": 2,
      "total_items": 25,
      "items_per_page": 20
    }
  }
}
```

---

#### 27. Mark Notification as Read
```
PUT /notifications/{notification_id}/read
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم تحديث الإشعار"
}
```

---

#### 28. Mark All Notifications as Read
```
PUT /notifications/read-all
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم تحديث جميع الإشعارات"
}
```

---

### Advertisements Endpoints

#### 29. Get Active Ads
```
GET /ads
```

**Query Parameters:**
- `placement` (string, required) - home_banner, explore_banner, place_details, events_banner

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "ads": [
      {
        "id": "uuid",
        "title": "عرض خاص - خصم 50%",
        "description": "احجز الآن واستمتع بخصم...",
        "imageUrl": "https://example.com/ad.jpg",
        "linkUrl": "https://example.com/offer",
        "placement": "home_banner",
        "displayOrder": 1
      }
    ]
  }
}
```

---

#### 30. Track Ad Click
```
POST /ads/{ad_id}/click
```

**Response (200 OK):**
```json
{
  "success": true,
  "message": "تم تسجيل النقرة"
}
```

---

### Search & Filters Endpoints

#### 31. Global Search
```
GET /search
```

**Query Parameters:**
- `q` (string, required) - Search query
- `type` (string, optional) - places, events, trails, all
- `page` (integer, default: 1)
- `limit` (integer, default: 20)

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "results": {
      "places": [
        // ... place objects
      ],
      "events": [
        // ... event objects
      ],
      "trails": [
        // ... trail objects
      ]
    },
    "counts": {
      "places": 15,
      "events": 3,
      "trails": 7
    }
  }
}
```

---

### Weather Endpoint

#### 32. Get Weather for Location
```
GET /weather
```

**Query Parameters:**
- `lat` (decimal, required) - Latitude
- `lng` (decimal, required) - Longitude

**Response (200 OK):**
```json
{
  "success": true,
  "data": {
    "temperature": 22,
    "feels_like": 20,
    "condition": "صافي",
    "conditionEn": "Clear",
    "humidity": 45,
    "wind_speed": 12,
    "forecast": [
      {
        "date": "2025-12-11",
        "temp_high": 24,
        "temp_low": 18,
        "condition": "غائم جزئياً"
      }
    ]
  }
}
```

---

## Error Response Format

All error responses follow this structure:

```json
{
  "success": false,
  "error": {
    "code": "ERROR_CODE",
    "message": "رسالة الخطأ بالعربية",
    "message_en": "Error message in English",
    "details": {}
  }
}
```

### Common Error Codes:

- `UNAUTHORIZED` (401) - Invalid or expired token
- `FORBIDDEN` (403) - Insufficient permissions
- `NOT_FOUND` (404) - Resource not found
- `VALIDATION_ERROR` (422) - Invalid input data
- `SERVER_ERROR` (500) - Internal server error
- `RATE_LIMIT_EXCEEDED` (429) - Too many requests

---

## Additional Requirements

### 1. Pagination
All list endpoints should support pagination with:
- `page` parameter (default: 1)
- `limit` parameter (default: 20, max: 100)
- Response includes `pagination` object with total counts

### 2. Localization
- API should detect language from `Accept-Language` header
- Support both Arabic (`ar`) and English (`en`)
- Return localized field names accordingly

### 3. Rate Limiting
Implement rate limiting:
- Public endpoints: 100 requests/minute per IP
- Authenticated endpoints: 500 requests/minute per user
- Admin endpoints: 1000 requests/minute

### 4. Caching
Implement caching for:
- Places list: 5 minutes
- Events list: 2 minutes
- Badges list: 1 hour
- User profile: 1 minute

### 5. File Uploads
For image uploads:
- Accept: `multipart/form-data`
- Max file size: 5MB
- Allowed formats: JPG, PNG, WebP
- Generate thumbnails automatically
- Store in CDN/S3

### 6. Push Notifications
Integrate with Firebase Cloud Messaging (FCM) for push notifications:
- Store device tokens
- Send notifications for events, achievements, nearby places
- Support scheduling notifications

### 7. Analytics
Track the following metrics:
- API response times
- Endpoint usage statistics
- User engagement (visits, reviews, favorites)
- Popular places and events
- Search queries

### 8. Security
- Use HTTPS only
- Implement JWT with expiration
- Hash passwords with bcrypt (min 10 rounds)
- Validate all inputs
- Sanitize user-generated content
- Implement CORS properly
- Use prepared statements for SQL

### 9. Testing
Provide:
- Postman collection for all endpoints
- Sample data for testing
- Sandbox environment

### 10. Documentation
Provide:
- OpenAPI/Swagger documentation
- API changelog
- Migration guides for version updates

---

## Recommended Tech Stack

**Backend Framework:**
- Node.js with Express.js
- OR Python with FastAPI/Django
- OR PHP with Laravel
- OR Go with Gin

**Database:**
- PostgreSQL (recommended) with PostGIS for location data
- OR MySQL 8.0+

**Caching:**
- Redis

**File Storage:**
- AWS S3 or compatible (MinIO, Cloudflare R2)

**Search:**
- ElasticSearch (optional, for advanced search)

**Monitoring:**
- Prometheus + Grafana
- Sentry for error tracking

---


