# AgriEdge – Salesforce-Based Agriculture Order & Shipment Management System

## Project Overview

AgriEdge is a Salesforce-based application designed to manage agricultural orders and their shipment processes.

The project uses Salesforce Apex and custom objects to handle order-related operations and shipment management.

## Technologies Used

- Salesforce CRM
- Apex Programming
- Salesforce Custom Objects
- Salesforce DX
- Visual Studio Code
- Git & GitHub

## Key Components

### 1. AgriEdge Order Management
Custom Salesforce object used to maintain agricultural order records.

### 2. AgriEdge Shipment Management
Custom Salesforce object used to manage shipment records associated with orders.

### 3. Apex Automation
The `AgriEdgeOrderShipmentHelper` Apex class contains the `processOrderStatusChange` method, which processes order status changes and handles related shipment insert and update operations.

## Salesforce Components

| Component | Description |
|---|---|
| AgriEdge Order | Order management |
| AgriEdge Shipment | Shipment management |
| AgriEdgeOrderShipmentHelper | Apex business logic |

## Project Structure

```text
AgriEdge/
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           ├── objects/
│           ├── triggers/
│           └── flows/
├── manifest/
├── .gitignore
├── sfdx-project.json
└── README.md
```

## Installation & Setup

1. Clone this repository.
2. Open the project in Visual Studio Code.
3. Install Salesforce Extension Pack.
4. Authenticate your Salesforce Developer Org.
5. Retrieve or deploy the required metadata using Salesforce CLI.

## Project Repository

GitHub: [AgriEdge Salesforce Project](https://github.com/anusha-cpu/SALESFORCE-PROJECT-Revolutionizing-Agriculture-with-AgriEdge-Or-Mange-Ltd)

## Author

Salesforce Developer | AgriEdge Project


