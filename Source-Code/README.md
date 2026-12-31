# DAYORA — Government Working Days Calculator

DAYORA is a clean, modern, and beginner-friendly government-service Flutter application for calculating official working days between two dates.

## Key Features
- **Citizen Login & Guest Access**: Responsive sign-in screen supporting both mobile phones and computers.
- **Home Dashboard**: DAYORA branding, emblem logo, introduction, and quick-start button.
- **Working Day Calculator**: Starting & Ending Date pickers, validation with helpful error messages, configurable weekend days (`Mon`–`Sun`), public holiday exclusions, and Reset/Swap controls.
- **Calculation Result Cards**: Separate cards for Working Days, Total Calendar Days, Weekends, and Public Holidays, plus excluded holiday details.
- **Date Range Comparison**: Side-by-side comparison of Range A vs. Range B with a highlighted difference banner.
- **Calendar View**: Monthly grid with distinct indicators and legend for working days, weekends, and public holidays.
- **Calculation History**: View detailed summaries, delete individual records, or clear all records.
- **Government Services Portal**: Regional holiday management (editable list), service directory with search and category/type filters, eligibility checklist, interactive required documents checklist, and step-by-step application procedure.
- **Printable PDF Report**: Preview and prepare a neat, print-ready calculation report.
- **Security, Privacy & Notifications**: Input sanitization, floating user-friendly notifications, and full user control over session data.

## Responsive Design
- **Mobile (`< 600px`)**: Bottom `NavigationBar`, slide-out drawer menu, stacked layouts.
- **Tablet & Desktop (`>= 760px`)**: Side `NavigationRail` and spacious multi-column layouts.

## Getting Started
```bash
flutter pub get
flutter test
flutter run
```
