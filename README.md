# Hotel Management System

A full-stack Hotel Management System built with **Spring Boot**, **SQLite**, and vanilla **HTML/CSS/JS**.

---

## Tech Stack

| Layer      | Technology                        |
|------------|-----------------------------------|
| Backend    | Java 21, Spring Boot 3.2.5        |
| Database   | SQLite (via Hibernate JPA)        |
| Frontend   | HTML5, CSS3, Vanilla JavaScript   |
| Build Tool | Maven (via Maven Wrapper)         |

---

## Prerequisites

Make sure you have installed:
- **Java 21+** → https://adoptium.net
- **Maven 3.9+** OR use the included `mvnw` wrapper (no install needed)

Check Java:
```bash
java -version
```

---

## How to Run

### 1. Clone or unzip the project

```bash
cd hotel-management
```

### 2. Run with Maven Wrapper

**Windows (PowerShell or CMD):**
```powershell
.\mvnw spring-boot:run
```

**Mac / Linux:**
```bash
chmod +x mvnw
./mvnw spring-boot:run
```

### 3. Open in browser

```
http://localhost:8081
```

---

## First Launch

On first run, the app automatically creates:
- `hotel.db` — SQLite database file (in your project root)
- 6 rooms seeded: 101, 102 (Single), 201, 202 (Double), 301, 302 (Suite)

Data persists across restarts via SQLite.

---

## Features

| Feature          | Description                                      |
|------------------|--------------------------------------------------|
| View Rooms       | See all rooms with type, price, and status       |
| Book a Room      | Enter guest details and get cost preview         |
| Check Out        | Generate full bill (days × price/night)          |
| View Guests      | Table of all checked-in guests with total bills  |

---

## API Endpoints

| Method | Endpoint                   | Description          |
|--------|----------------------------|----------------------|
| GET    | `/api/rooms`               | All rooms            |
| GET    | `/api/rooms/available`     | Available rooms only |
| GET    | `/api/guests`              | All current guests   |
| POST   | `/api/book`                | Book a room          |
| POST   | `/api/checkout/{roomNo}`   | Check out a guest    |

### Book Room — Request Body
```json
{
  "roomNumber": 101,
  "name": "Priya Patel",
  "phone": "9876543210",
  "days": 3
}
```

---

## Project Structure

```
hotel-management/
├── src/
│   └── main/
│       ├── java/com/hotel/
│       │   ├── HotelManagementApplication.java   ← Main entry point
│       │   ├── controller/
│       │   │   └── HotelController.java          ← REST API endpoints
│       │   ├── model/
│       │   │   ├── Room.java                     ← Room entity
│       │   │   └── Guest.java                    ← Guest entity
│       │   ├── repository/
│       │   │   ├── RoomRepository.java           ← DB queries for rooms
│       │   │   └── GuestRepository.java          ← DB queries for guests
│       │   └── service/
│       │       └── BookingService.java           ← Business logic
│       └── resources/
│           ├── application.properties            ← Config (port, DB)
│           └── static/
│               ├── index.html                    ← Frontend UI
│               ├── css/style.css                 ← Styles
│               └── js/app.js                     ← Frontend logic
├── pom.xml                                       ← Maven dependencies
├── mvnw / mvnw.cmd                               ← Maven wrapper
└── README.md
```

---

## Room Pricing

| Room Type   | Price / Night |
|-------------|---------------|
| Single Room | $100          |
| Double Room | $180          |
| Suite Room  | $300          |

---

## Troubleshooting

**Port already in use?**
Change the port in `src/main/resources/application.properties`:
```properties
server.port=8082
```

**`mvnw` permission denied on Mac/Linux?**
```bash
chmod +x mvnw
```

**First run is slow?**
Maven downloads dependencies on first run (~1-2 min). Subsequent runs are fast.
