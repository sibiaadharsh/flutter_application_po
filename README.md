# flutter_application_po
<<<<<<< HEAD

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
=======
flutter web application UI -wherein I've explored layout widgets and form controlwidgets -including data tables, timeline stepper widgets, toggle theme and basic state management techniques(set state)
# Flutter Web - Purchase Order UI

## Overview
This project is a **Flutter Web application** that replicates a modern Purchase Order creation interface, similar to an enterprise procurement dashboard. The UI is designed for **ease of use, responsiveness, and clarity**, providing users with a seamless experience while managing POs.

---

## Key Features

- **Interactive Form Controls**
  - Dropdowns for **Project Selection** and **Vendor Selection**
  - Radio buttons for **PO Method** (Direct PO / Quotation-based PO)
  - Radio buttons for **PO Type** (Material / Machinery / Others)
  - Toggleable GST inclusion for materials
  - Editable material list with dynamic **Add Material** button

- **Dynamic Tables**
  - Material list showing **HSN/SCN, Brand, Size, Grade, Steel Type**
  - Columns for **Quantity, Rate per Ton, Total Price**
  - Actions to edit or remove materials dynamically
  - **Total, GST, and Grand Total** calculated in real-time

- **Terms & Conditions Section**
  - Text input and selection for **Payment Terms, Delivery, and Tax**
  - Supports dynamic addition via **Add T&C** button

- **Delivery & Vendor Information**
  - Inputs for **Delivery Location, Email, Mobile Number**
  - Vendor submission method selection (**OTP / Link**)

- **Progress Tracker**
  - Vertical **Progress Status Sidebar** indicating stages like:
    - PO Closed
    - Payment Sent
    - Materials Delivered
    - Invoice Uploaded
    - PO Accepted

- **Theme Toggle**
  - Dark / Light mode support using **Toggle Theme** functionality
  - Maintains consistency across forms, tables, and progress indicators

---

## State Management
- Implemented using **Provider / Riverpod** for:
  - Managing form state
  - Dynamic material list updates
  - Progress status tracking
  - Theme switching

---

## Packages & Dependencies
- **`flutter/material.dart`** – UI widgets & theming
- **`provider` / `riverpod`** – State management
- **`intl`** – Formatting numbers and currency
- **`flutter_hooks`** (optional) – Cleaner state & lifecycle management
- **`responsive_framework` / `flutter_layout_grid`** – Web responsiveness

---

## Code Practices
- Modular **widget decomposition** for readability (e.g., `MaterialTable`, `POForm`, `ProgressSidebar`)
- **Clean and maintainable code**:
  - Meaningful variable & class names
  - Reusable components
  - Proper state separation
- Consistent **padding, margins, and alignment** for professional UI layout
- Easy-to-follow logic for calculations (Totals, GST, Grand Total)
- Well-commented sections for clarity

---

## How to Run
1. Ensure Flutter Web is set up:
   ```bash
   flutter channel stable
   flutter upgrade
   flutter config --enable-web
>>>>>>> db20b605878044b6d70ba2eda8fffe4c9f5e73b5
