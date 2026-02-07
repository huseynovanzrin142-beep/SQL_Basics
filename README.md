# 🏛️ eduschema: Academic Infrastructure Management System

**eduschema** is a production-ready relational database schema designed to manage the structural and human resource complexities of a modern educational institution. The system focuses on **data integrity, strict business logic enforcement, and high-performance analytical querying.**

## 📐 System Architecture & ER Diagram

The database is built on a relational model ensuring minimal redundancy and maximum consistency. 

> <img width="1463" height="857" alt="image" src="https://github.com/user-attachments/assets/c7fff00b-79c2-4fdf-8bcf-fbf5c30643bf" />

> ### 🗺️ Database Architecture & Schema Visualization
"The following Entity-Relationship Diagram (ERD) illustrates the logical structure and data flow of the eduschema ecosystem. It highlights the relational constraints and entity integrity maintained across the academic hierarchy."


---

## 🛠️ Technical Core & Business Logic

The architecture implements several advanced SQL features to ensure the "source of truth" remains uncompromised:

### 1. Data Integrity & Constraint Logic
- **Financial Validation:** The `Departments` table utilizes `CHECK` constraints to prevent negative financing, ensuring fiscal accuracy.
- **Strict HR Rules:** The `Teachers` table enforces historical employment validation (`>= 1990-01-01`) and logical wage-to-premium ratios.
- **Uniqueness Enforcement:** Critical entities like `Departments` and `Faculties` use `UNIQUE` constraints to prevent duplicate institutional entries.

### 2. Hierarchical Scaling
- **Departmental Granularity:** Tracks financing across specialized fields (Mathematics, Physics, etc.).
- **Faculty Management:** Links academic deans to specific faculties with default fail-safes.
- **Group Analytics:** Tracks student group progress through a 5-year academic cycle and rating system (0.0 to 5.0 range).

### 3. Advanced Querying Capabilities
The repository includes a suite of complex SQL queries designed for:
- **Financial Audit:** Identifying high/low-budget departments.
- **Payroll Analysis:** Calculating premium percentages and filtering elite staff (Professors vs. Assistants).
- **Temporal Tracking:** Filtering personnel based on employment milestones.

---

## 📂 Database Schema Overview

| Table | Primary Focus | Key Constraints |
| :--- | :--- | :--- |
| **Departments** | Financial Allocation | `Financing >= 0`, `Unique Name` |
| **Faculties** | Academic Leadership | `Unique Dean/Name Mapping` |
| **Groups** | Academic Performance | `Rating (0-5)`, `Year (1-5)` |
| **Teachers** | HR & Payroll | `EmploymentDate`, `Min Salary`, `Premium` |

---

## 🚀 Deployment & Usage

1. **Environment:** Optimized for **Microsoft SQL Server (T-SQL)**.
2. **Setup:**
   - Execute `CREATE DATABASE AcademyDb`.
   - Run the schema definition scripts to build tables and constraints.
   - Execute the `INSERT` blocks to populate the environment with seed data.
3. **Analytical Testing:** Use the provided `SELECT` scripts to perform institutional audits and payroll checks.

---

## 📈 Future Roadmap
- [ ] **Relational Expansion:** Implementing a Many-to-Many relationship between `Groups` and `Teachers` (Course Assignments).
- [ ] **Trigger Automation:** Automated logging of salary updates.
- [ ] **Stored Procedures:** Encapsulating enrollment and hiring workflows.

---
*Developed with a focus on RDBMS best practices and SQL optimization.*

