# Library Management & Analytics System (LMAS)

## Overview

Library Management & Analytics System (LMAS) is a web-based platform designed to streamline library operations, manage physical inventory, support member services and enable data-driven decision-making.

The system integrates relational database management, external data acquisition, ETL pipelines, SQL analytics and business intelligence reporting.

## Planned Features

- Multi-branch library management
- Book catalogue and physical inventory management
- Member registration and membership management
- Book issue, return and renewal
- Reservations and overdue fine management
- Role-based access control
- Online book metadata integration
- Automated data collection and transformation
- SQL analytics and reporting
- Interactive Power BI dashboards

## Technology Stack

| Component | Technology |
|---|---|
| Programming | Python |
| Web Framework | Django |
| Frontend | HTML, CSS, Bootstrap |
| Database | PostgreSQL |
| Database Administration | pgAdmin 4 |
| Data Processing | Pandas |
| Data Integration | REST APIs and ETL |
| Data Analysis | SQL |
| Business Intelligence | Power BI |
| Version Control | Git and GitHub |
| Deployment | Docker and Cloud Hosting |

## Database Architecture

The PostgreSQL database is organized into four schemas:

| Schema | Purpose |
|---|---|
| public | Operational data |
| staging | Data ingestion and validation |
| historical | External historical datasets |
| reporting | Analytical views and reporting |

## Project Structure

    Library-Management-Analytics-System/
    ├── 01_Project_Planning/
    ├── 02_System_Design/
    ├── 03_Raw_Data/
    ├── 04_ETL/
    ├── 05_Database/
    ├── 06_Application/
    ├── 07_SQL_Analysis/
    ├── 08_PowerBI/
    ├── 09_Testing/
    ├── 10_Deployment/
    ├── 11_Documentation/
    └── README.md

## Development Status

- [x] Business Requirements Document
- [x] Software Requirements Specification
- [x] High-Level Design
- [x] Database Design Specification
- [x] Application Interface Design
- [x] PostgreSQL Database Initialization
- [x] Database Schema Creation
- [x] Initial Branch Master Table
- [ ] Complete Operational Database
- [ ] External Data Collection
- [ ] ETL Pipeline Development
- [ ] Django Application Development
- [ ] SQL Business Analytics
- [ ] Power BI Dashboard Development
- [ ] Testing and Validation
- [ ] Application Deployment

## Data Sources

The system is designed to integrate publicly available bibliographic metadata and historical library datasets.

External historical datasets will be maintained separately from operational library records.

## Documentation

Project requirements and technical design documents are maintained in:

- 01_Project_Planning
- 02_System_Design

Database implementation scripts are maintained in:

- 05_Database

## Author

Kunal Labana

## Project Status

Under Active Development.
