# 🚀 Switchly – Feature Flag Management Platform

<p align="center">
  <strong>Deploy Anytime. Release Safely.</strong>
</p>

<p align="center">
  A Multi-Tenant Feature Flag Management Platform for Modern Development Teams.
</p>

---

## 📌 About Switchly

**Switchly** is a SaaS-based Feature Flag Management Platform designed to help development teams control how and when application features are released without requiring a new deployment.

In traditional software development, deploying new code and releasing a feature to users often happen together. This creates risks when a newly deployed feature contains bugs or behaves unexpectedly.

Switchly solves this problem by separating deployment from release.

Developers can deploy code with features disabled and control their availability through feature flags. They can enable or disable features, manage different environments, and gradually release functionality without modifying or redeploying their application.

Switchly is designed around a **multi-tenant architecture**, allowing multiple organizations to manage their projects and feature flags independently within a shared platform.

## 🎯 Problem Statement

Modern development teams frequently face challenges such as:

- Releasing unfinished features to production.
- Rolling back entire deployments because of a single problematic feature.
- Managing different feature configurations across development, staging, and production.
- Releasing features to all users instead of gradually introducing them.
- Maintaining separate feature configurations for different organizations.
- Managing feature availability without involving developers in every release decision.

### 💡 Our Solution

Switchly provides a centralized platform where developers can manage feature availability independently of application deployments.

Instead of deploying code every time a feature needs to be enabled or disabled, developers can control its state through Switchly.

**Example:**

A shopping application introduces a new checkout experience.

1. Developers deploy the new checkout functionality with its feature flag disabled.
2. The feature remains unavailable to users.
3. The development team enables it for a limited percentage of users.
4. The team monitors the behavior.
5. If something goes wrong, the feature can be disabled immediately through Switchly.

No application redeployment is required to change the flag state.

---

## ✨ Core Features

### 1. Feature Flag Management
- Create and manage feature flags.
- Enable or disable individual features.
- Associate flags with specific projects.
- Manage feature availability independently of deployments.

### 2. Multi-Environment Management
Manage feature flags across multiple environments:

- Development
- Staging
- Production

Each environment maintains its own feature flag state, allowing teams to test changes safely before releasing them to production.

### 3. Multi-Tenant Architecture
- Multiple organizations operate on a shared platform.
- Each organization manages its own projects and resources.
- Organization-level data isolation.
- Secure access to tenant-specific resources.

For example, Zomato and Swiggy can both use Switchly without accessing each other's organizational data.

### 4. Authentication and Authorization
- JWT-based authentication.
- Secure API access using Bearer tokens.
- User authentication and session management.
- Role-based access control (RBAC).

### 5. Organization and Project Management
- Create and manage organizations.
- Organize development work through projects.
- Manage organization memberships.
- Associate feature flags with projects.

### 6. Feature Release Control
Planned capabilities include:

- Percentage-based rollouts.
- User and attribute-based targeting.
- Instant kill switches.
- Controlled feature experiments.
- Feature configuration without redeployment.

### 7. Developer-Focused Platform
Switchly is designed for developers and engineering teams who need a centralized way to manage feature releases through APIs and developer integrations.

---

## 🏗️ System Architecture

Switchly follows a **Modular Monolithic Architecture**.

The system is designed as a single backend application with logically separated modules, making it easier to develop, maintain, test, and scale without introducing unnecessary microservice complexity.

```text
                    SWITCHLY PLATFORM
                           |
             +-------------+-------------+
             |                           |
        Developer Console          Admin Console
             |                           |
             +-------------+-------------+
                           |
                     React Frontend
                           |
                       REST APIs
                           |
                    Spring Boot Backend
                           |
        +------------------+------------------+
        |                  |                  |
   Authentication    Organization       Feature Flag
      Module           Module              Module
        |                  |                  |
        +------------------+------------------+
                           |
                    Environment Module
                           |
                      PostgreSQL
                           |
                  Redis (Planned)
```

### Architecture Design

**Developer Console**

Used by customer organizations to manage:
- Organizations and projects.
- Feature flags.
- Environments.
- Feature configurations.

**Admin Console**

Designed for Switchly platform administrators to:
- View customer organizations.
- Monitor platform usage.
- Manage tenant accounts.
- Investigate platform-level issues.

**Backend**

The Spring Boot application handles business logic, authentication, authorization, organization management, project management, and feature flag operations.

**Database**

PostgreSQL stores persistent application data, including users, organizations, projects, feature flags, memberships, and environment-specific states.

---

## 🛠️ Technology Stack

| Component | Technology |
|---|---|
| Backend | Java 21 |
| Backend Framework | Spring Boot |
| Frontend | React |
| Frontend Build Tool | Vite |
| Frontend Language | TypeScript |
| Database | PostgreSQL 17 |
| Database Migration | Flyway |
| ORM | Hibernate / Spring Data JPA |
| Authentication | JWT |
| API Architecture | REST API |
| Containerization | Docker |
| Container Orchestration | Docker Compose |
| API Testing | Postman |
| Caching | Redis (Planned) |
| Cloud Infrastructure | AWS |
| CI/CD | GitHub Actions (Planned) |
| Version Control | Git & GitHub |

---

## 🗄️ Database Design

Switchly uses PostgreSQL for persistent data storage.

The database is designed around organizations, users, projects, feature flags, and environments.

### Main Database Tables

| Table | Purpose |
|---|---|
| `app_user` | Stores user information |
| `organization` | Stores customer organizations |
| `membership` | Manages organization memberships |
| `project` | Stores organization projects |
| `flag` | Stores feature flag definitions |
| `environment` | Stores project environments |
| `flag_environment_state` | Stores environment-specific flag states |
| `flyway_schema_history` | Tracks database migrations |

### Environment-Specific Flag States

A feature flag can have different states in different environments.

For example:

| Feature | Development | Staging | Production |
|---|---|---|---|
| New Checkout | ON | ON | OFF |
| Dark Mode | ON | ON | ON |
| AI Recommendations | ON | OFF | OFF |

Switchly stores environment-specific enabled states separately from the main feature flag definition.

Flyway manages database schema changes through versioned SQL migration files.

---

## 🔐 Security and Multi-Tenancy

Multi-tenancy is one of the fundamental architectural principles of Switchly.

A single deployment serves multiple customer organizations while ensuring that their data remains isolated.

### Example

```text
                  SWITCHLY
                     |
          +----------+----------+
          |                     |
       ZOMATO                 SWIGGY
          |                     |
       Projects              Projects
          |                     |
       Flags                 Flags
          |                     |
     Environments          Environments
```

**Tenant Isolation Principle:**

- Zomato must never access Swiggy's organizational data.
- Swiggy must never access Zomato's organizational data.
- Users should only access resources permitted by their organization membership and role.
- Platform administrators have a separate administrative access boundary.

JWT authentication provides the identity context for securing API requests. Authorization and tenant isolation are enforced through backend access-control logic.

---

## 🐳 Docker and Infrastructure

Switchly uses Docker to simplify application infrastructure and database management.

PostgreSQL runs inside a Docker container, providing a consistent development environment.

### Docker Configuration

- PostgreSQL 17
- Docker Compose
- Persistent database volume
- Containerized infrastructure
- Configurable database connectivity

### Docker Hub

Backend API image:

`vishrutsingh21/switchly-api:latest`

### Start Infrastructure

```bash
cd infra
docker compose up -d
```

Check running containers:

```bash
docker ps
```

Stop infrastructure:

```bash
docker compose down
```

---

## ⚙️ Installation and Setup

### Prerequisites

Make sure the following tools are installed:

- Java 21+
- Maven
- Docker Desktop
- Git
- PostgreSQL (optional if using Docker)
- IntelliJ IDEA or VS Code
- Postman

### 1. Clone the Repository

```bash
git clone https://github.com/vishrut21/switchly.git

cd switchly
```

### 2. Start PostgreSQL

```bash
cd infra

docker compose up -d
```

### 3. Run the Backend

Open another terminal:

```bash
cd api
```

Run the application:

```bash
mvn spring-boot:run
```

The backend API will be available at:

```text
http://localhost:8080
```

### 4. Test APIs

Use Postman to test the REST API endpoints.

For protected endpoints, authenticate first and include the JWT token in the Authorization header:

```text
Authorization: Bearer <your_jwt_token>
```

---

## 📡 API Overview

Switchly exposes REST APIs for managing application resources.

The API surface includes the following functional areas:

| Module | Responsibility |
|---|---|
| Authentication | User registration and login |
| Organizations | Organization management |
| Projects | Project management |
| Feature Flags | Feature flag creation and management |
| Environments | Environment management |
| Flag States | Environment-specific flag state management |
| Memberships | Organization membership management |

Refer to the backend implementation and Postman collection for the currently available endpoints and request formats.

---

## 🗺️ Project Roadmap

Switchly is being developed incrementally.

| Phase | Planned Development |
|---|---|
| Foundation | Product design and system architecture |
| Infrastructure | PostgreSQL, Docker, and deployment setup |
| Backend | Spring Boot REST APIs |
| Authentication | JWT authentication and authorization |
| Multi-Tenancy | Organization isolation and access control |
| Feature Management | Feature flags and environment states |
| Frontend | Developer and Admin consoles |
| Feature Evaluation | Centralized flag evaluation service |
| SDK | Integration with external applications |
| Caching | Redis-based performance optimization |
| AI Integration | Natural-language feature flag management |
| Testing | Integration, security, and tenant-isolation testing |
| Deployment | AWS deployment and CI/CD automation |

---

## 🔮 Future Enhancements

The long-term vision is to evolve Switchly into a developer-friendly feature management ecosystem.

Potential enhancements include:

- **Percentage Rollouts:** Release features gradually to selected percentages of users.
- **Targeting Rules:** Enable features based on user attributes and conditions.
- **Feature Analytics:** Track feature usage and release performance.
- **Audit Logs:** Maintain a history of feature flag changes.
- **SDK Integration:** Allow external applications to evaluate flags through lightweight SDKs.
- **Redis Caching:** Improve feature evaluation performance.
- **AI-Powered Management:** Create and manage flags using natural-language instructions.
- **Automated Deployment:** Integrate with CI/CD pipelines.
- **A/B Testing:** Compare different feature experiences.

---

## 🎯 Project Vision

The goal of Switchly is to make feature releases safer, faster, and more flexible.

Instead of treating every feature release as a deployment event, Switchly gives development teams independent control over feature availability.

It aims to provide the essential capabilities of a modern feature management platform through a secure, scalable, and developer-friendly SaaS architecture.

---

## 👨‍💻 Developer

**Vishrut Singh**

- GitHub: [@vishrut21](https://github.com/vishrut21)
- Project: [Switchly Repository](https://github.com/vishrut21/switchly)
- Portfolio: [vishrutin.netlify.app](https://vishrutin.netlify.app/)

---

<p align="center">
  <strong>Switchly</strong>
  <br/>
  Deploy Anytime. Release Safely.
</p>
