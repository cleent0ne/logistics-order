# Logistics Order API

Spring Boot backend for a logistics order management system with customers, riders, admins, strict order lifecycle rules, and production-minded API boundaries.

## Tech Stack

- Java 21
- Spring Boot 3.5
- Spring Web, Security, Validation, Data JPA, Actuator
- PostgreSQL for runtime persistence
- Flyway for database migrations
- H2 for fast test-time persistence
- Maven

## Domain

The system models the order lifecycle after a customer places an order:

```text
PENDING -> CONFIRMED -> ASSIGNED -> IN_TRANSIT -> DELIVERED
```

Cancellation and rider rejection are controlled transitions, not free-form status edits. Every state change must pass role, ownership, and current-state validation.

## Local Development

Prerequisites:

- JDK 21
- `JAVA_HOME` pointing to your JDK 21 installation
- Maven 3.9+ only if you do not use the included Maven Wrapper
- PostgreSQL 16+ or a compatible local database

Create a local database, then provide these environment variables:

```bash
DB_HOST=localhost
DB_PORT=5432
DB_NAME=logistics_order
DB_USERNAME=postgres
DB_PASSWORD=postgres
```

Run the application:

```bash
./mvnw spring-boot:run
```

Run tests:

```bash
./mvnw test
```

On Windows, use:

```powershell
.\mvnw.cmd test
```

Health endpoint:

```text
GET /actuator/health
```

## Project Structure

```text
src/main/java/com/cleentone/logisticsorder
  config        Cross-cutting framework configuration
  user          Users, roles, and authentication boundaries
  order         Order aggregate, state machine, DTOs, services, controllers
  rider         Rider assignment and rider-facing workflows
  admin         Admin-facing workflows and reporting
  common        Shared exceptions, API errors, and utilities
```
