Практична робота 12.2 Варіант 1

Структура
```text
test/
└── widget/
    ├── screens/
    │   └── note_list_screen_test.dart
    └── widgets/
        ├── note_card_test.dart
        └── note_form_widget_test.dart

integration_test/
└── app_test.dart
```

Залежності
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.3
  intl: ^0.20.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  integration_test:
    sdk: flutter
  flutter_lints: ^6.0.0
```

Запуск
1) Встановити залежності

```bash
flutter pub get
```

2) Запуск застосунку

```bash
flutter run
```

3) Запуск widget тестів

```bash
flutter test
```

4) Запуск integration тесту

На емуляторі / девайсі:

```bash
flutter test integration_test/app_test.dart
```

Що покривають тести

### NoteFormWidget
- обов'язковість поля `Title`
- мінімальна довжина `Body`
- коректний submit для валідної форми
- лічильник символів
- наявність кнопки з іконкою `save`

### NoteListScreen
- empty state
- рендер списку нотаток
- наявність FAB
- навігація на екран редагування

### NoteCard
- показ `title`, preview та дати
- long press з опціями `Edit` / `Delete`
- swipe right з підтвердженням видалення
