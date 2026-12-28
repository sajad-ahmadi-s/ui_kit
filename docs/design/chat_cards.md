# Composing cards

Use `UiContentSurface` for a title and a group of related values. The same layout works for a project summary, a file preview, or a message.

```dart
const UiContentSurface(
  title: 'Website refresh',
  child: UiKeyValueList(
    rows: [
      UiKeyValueRow(label: 'Owner', value: 'Mia Chen'),
      UiKeyValueRow(label: 'Status', value: 'Approved'),
    ],
  ),
)
```

For a single metric, use `UiStatCard`. For a list of items with a title and optional supporting text, compose `UiListItem` widgets in the host app.

Keep feature models and actions in the app. Supply localized display values and callbacks to the widgets. Check long labels, narrow screens, and right-to-left layouts in the gallery.
