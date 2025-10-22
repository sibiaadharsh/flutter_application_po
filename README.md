🧾 Flutter Purchase Order (PO) Management App

A modern Flutter web and mobile app for managing Purchase Orders (POs) with an interactive UI, dynamic tables, real-time calculations, and theme customization.
Built with scalability and clean state management in mind using Provider / Riverpod.

🚀 Key Features
🧩 Interactive Form Controls

Dropdowns for Project and Vendor selection

Radio buttons for:
## PO Method: Direct PO / Quotation-based PO

## PO Type: Material / Machinery / Others

## Toggle switch for GST inclusion

Editable material list with dynamic Add Material button

## 📊 Dynamic Tables

Displays fields: HSN/SCN, Brand, Size, Grade, Steel Type

Columns for Quantity, Rate per Ton, and Total Price

Edit or remove materials dynamically

Real-time Total, GST, and Grand Total calculation

📜 Terms & Conditions

## Inputs for Payment Terms, Delivery, and Tax

Add new T&C dynamically using Add T&C button

🚚 Delivery & Vendor Info

Fields for Delivery Location, Email, and Mobile Number

Vendor submission via OTP or Link

## 📈 Progress Tracker

Vertical sidebar showing PO stages:

1. PO Closed

2. Payment Sent

3. Materials Delivered

4. Invoice Uploaded

5. PO Accepted

## 🌓 Theme Toggle

Dark / Light mode support

Consistent design across forms, tables, and progress indicators

⚙️ State Management

Powered by Provider / Riverpod for:

## Form state management

Dynamic material updates

Progress tracking

Theme switching

## 🧰 Packages & Dependencies

flutter/material.dart – Core UI components & theming

provider / riverpod – State management

intl – Currency & number formatting

flutter_hooks (optional) – Clean lifecycle management

responsive_framework / flutter_layout_grid – Responsive design
