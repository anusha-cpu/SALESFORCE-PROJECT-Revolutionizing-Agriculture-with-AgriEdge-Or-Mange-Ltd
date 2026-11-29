# AgriEdge – System Architecture

## 1. Project Overview

AgriEdge is a Salesforce-based agriculture order and shipment management application. It uses Salesforce Custom Objects and Apex to manage agricultural orders and their related shipment operations.

## 2. Technology Stack

- Salesforce CRM
- Apex Programming
- Salesforce Custom Objects
- Salesforce DX
- Visual Studio Code
- Git and GitHub

## 3. Main Salesforce Components

| Component | Purpose |
|---|---|
| AgriEdge Order (`AgriEdge_Order__c`) | Stores agricultural order information |
| AgriEdge Shipment (`AgriEdge_Shipment__c`) | Stores shipment information |
| `AgriEdgeOrderShipmentHelper` | Contains Apex business logic for processing order status changes |

## 4. Application Architecture

The application follows this general processing structure:

1. Agricultural order records are maintained in Salesforce.
2. Order status changes are processed by Apex logic.
3. The `processOrderStatusChange` method handles related shipment insert and update operations.
4. Shipment information is maintained in the AgriEdge Shipment object.

## 5. Apex Business Logic

**Apex Class:** `AgriEdgeOrderShipmentHelper`

**Method:** `processOrderStatusChange`

Responsibilities:

- Accepts updated AgriEdge Order records.
- Processes order status changes.
- Prepares related shipment records for insertion or updating.

## 6. Data Model

The project uses two main custom objects:

- `AgriEdge_Order__c`
- `AgriEdge_Shipment__c`

The shipment object stores shipment information associated with orders. Confirm the actual Salesforce relationship field and relationship type in Object Manager before documenting the exact relationship.

## 7. Future Enhancements

- Automated order-to-shipment processing.
- Shipment tracking and delivery status updates.
- Improved order and shipment reporting.
- Additional validation and error handling.

## 8. Repository

[AgriEdge Salesforce Project – GitHub](https://github.com/anusha-cpu/SALESFORCE-PROJECT-Revolutionizing-Agriculture-with-AgriEdge-Or-Mange-Ltd)
