# 🏨 Ocean View Resort - Hotel Reservation System

An advanced, computerized reservation system designed for **Ocean View Resort (Galle)** to streamline hotel operations, reduce manual errors, and improve guest management efficiency.

## 🚀 Key Features

### 🔐 Multi-Actor Authentication
- **Admin**: Full system control, user management, and advanced reporting.
- **Receptionist**: Booking confirmation, room management, and checkout processing.
- **Guest (USER)**: Real-time availability checks, personal booking requests, and digital receipts.

### 📅 Reservation Management
- **Smart Allocation**: Room-specific booking with unique `RES-CODE` generation.
- **Real-time Status**: Track bookings through PENDING, CONFIRMED, and PAID states.
- **Automated Validation**: Built-in logic to prevent date overlaps and invalid entries.

### 💰 Financial & Billing Suite (New!)
- **Dynamic Billing Engine**: Automated cost calculation including 10% Service Tax.
- **Payment Finalization**: Support for CASH, CARD, and ONLINE payment methods.
- **Bill Persistence**: All invoices are saved to a dedicated `bills` table with unique `INV-ID`.
- **Billing History**: Role-based dashboards to view and track all financial transactions.

## 🏗️ Architecture & Design
This project follows professional industry standards:
- **3-Tier Architecture**: Clear separation of Presentation, Business Logic, and Data Access layers.
- **Design Patterns**:
  - ✨ **Facade Pattern**: Unified entry point for complex business operations.
  - ✨ **Factory Pattern**: Encapsulated creation of specialized Room objects.
  - ✨ **Chain of Responsibility**: Sequential processing of billing components.
  - ✨ **Observer Pattern**: Real-time updates across components.
  - ✨ **DAO Pattern**: Abstracted database interaction logic.
  - ✨ **Singleton Pattern**: Centralized database connection management via `DBUtil`.

## 🛠️ Technology Stack
- **Frontend**: HTML5, Vanilla CSS3 (Premium Glassmorphism Design, RemixIcons).
- **Backend**: Java Servlets, JSP, Jakarta EE.
- **Database**: MySQL (with automated schema migration logic).
- **Testing**: JUnit 4 for core logic validation.
- **Build Tool**: Apache Ant / NetBeans Projects.

## 📂 Git & Workflow
This repository follows a professional feature-branching strategy:
- `main`: Stable, production-ready code.
- `frontend`: Active development for UI/UX and feature implementation.
- **Commit History**: Descriptive messages documenting the implementation of the SOLID principles and architectural patterns.

## 🧪 Testing & Validation
Comprehensive testing is integrated into the build process:
- **Unit Tests**: Coverage for Billing, Room Selection, and Security protocols.
- **Test Cases**: 40+ documented test cases covering every functional requirement from login to checkout.

---
*Developed for Advanced Programming Assignment - Ocean View Resort System.*
