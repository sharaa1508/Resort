# 🏨 Ocean View Resort - Hotel Reservation System

An advanced, computerized reservation system designed for **Ocean View Resort (Galle)** to streamline hotel operations, reduce manual errors, and improve guest management efficiency.

## 🚀 Key Features
- **3-Actor Authentication**: Specialized portals for Admin, Receptionist, and Guests.
- **Reservation Management**: Unique ID generation for guest bookings.
- **Advanced Billing Engine**: Automated cost calculation based on room rates and duration.
- **Secure Authentication**: SHA-256 password hashing with unique salts.
- **Staff Management**: Admin interface to register and manage Receptionists.
- **Automated Testing**: Comprehensive JUnit test suite for business logic.

## 🏗️ Architecture & Design
This project follows professional industry standards:
- **3-Tier Architecture**: Clear separation of Presentation, Business Logic, and Data Access layers.
- **Design Patterns**:
  - ✨ **Facade Pattern**: Simplified interface for the frontend.
  - ✨ **Factory Pattern**: Dynamic room object creation.
  - ✨ **Chain of Responsibility**: Sequential billing logic (Base Price -> Tax).
  - ✨ **Observer Pattern**: Automated notification alerts upon booking.
  - ✨ **DAO Pattern**: Clean database interaction with MySQL.
  - ✨ **Singleton Pattern**: Managed database connection pool.

## 🛠️ Technology Stack
- **Frontend**: HTML5, Vanilla CSS3 (Modern Glassmorphism Design).
- **Backend**: Java (Servlets & JSP), Jakarta EE.
- **Database**: MySQL.
- **Testing**: JUnit 4.
- **Build Tool**: Apache Ant.

## 📂 Git Workflow (Task D)
This project follows a professional branching strategy:
- `main`: Production-ready code.
- `dev`: Primary integration branch for development.
- `frontend`: Feature branch for UI/UX and Dashboard enhancements.
- **Commit Strategy**: Meaningful, descriptive commit messages documenting daily progress.

## 🧪 Testing (Task C)
Automated unit tests are provided in the `/test` directory:
- `BillingTest`: Validates the calculation engine.
- `RoomFactoryTest`: Ensures correct room allocation.
- `PasswordUtilTest`: Verifies security protocols.

---
*Developed for Advanced Programming Assignment - Ocean View Resort System.*
