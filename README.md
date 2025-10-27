# 📱 Simplex UI Challenge: Flutter Basics

Welcome to the **Simplex** project! This is a simple, single-screen Flutter application designed to demonstrate fundamental UI widgets, layout, and interaction.

The entire UI is built within a single file, implementing the four core requirements of the challenge.

---

## 🎯 UI Components and Features

This application showcases four key elements of Flutter UI development:

| Feature | Widget Used | Description |
| :--- | :--- | :--- |
| **Title Bar** | `AppBar` | Displays the application name, "Simplex App," providing a consistent top navigation structure. |
| **Welcome Message** | `Text` | A styled widget that warmly motivates the user |
| **Interactive Button** | `ElevatedButton` | A primary interactive element. When tapped, it triggers an action (printing a debug message to the console). |
| **Display Image** | `Image.network` | Loads and displays a placeholder image directly from the internet, demonstrating basic network asset handling. |

---

## 💻 Technical Implementation Notes

The application uses standard Flutter best practices for layout and structure:

* **Structure:** The main screen is built as a `StatelessWidget`.
* **Layout:** Widgets are aligned vertically using a `Center` widget containing a `Column`.
* **Aesthetics:** Consistent `padding` and `SizedBox` are used to ensure proper **spacing and alignment** between all interactive and display elements, giving the app a polished look.

## 🚀 How to Run Simplex

1.  **Save the Code:** Ensure the Flutter code is saved as a single file (typically `main.dart` in a Flutter project's `lib` folder).
2.  **Run:** Execute the application on an emulator, device, or desktop using the Flutter command:

```bash
flutter run