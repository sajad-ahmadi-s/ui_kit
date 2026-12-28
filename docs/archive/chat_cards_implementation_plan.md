# Chat Cards Implementation Notes

## Source

Standalone showcase:

```text
Card Showcase (standalone).html
```

This implementation note records how the standalone design reference was used.
The bundled template was inspected for card CSS, icon paths, renderer helpers,
treatment modes, and catalog card examples.

## Visual Areas Referenced

1. Write cards: SMS, email, appointment book/cancel/reschedule, notes, contact update, send forms.
2. System cards: blocked action, disambiguation, filter clarification.
3. Patient read cards: insurance benefits, patient balance, health/history/treatment/forms/recall/family/opportunities style cards.
4. Office and RCM cards: today schedule, provider schedule, claims work queue, AR aging, openings/gaps, today performance.
5. List cards: appointments, unconfirmed, waiting list, patients, claims, balances, recalls.
6. Analytics cards: headline metric, anomaly banner, comparison grid, breakdown rows.
7. Lightweight context cards: today so far, cultural/fact style cards.

## Icons

Existing package icons covered most showcase needs:

```text
check, chat, mail, calendar, doc, clipboard, help, shield, shield-off, list,
heart, book, bars, team, alert, refresh, send, arrow-r, right, down, external,
sparkle, activity
```

Added missing package SVG assets:

```text
assets/icons/calendar-x.svg
assets/icons/user.svg
assets/icons/wallet.svg
```

## Project Structure

```text
ui_kit/
|-- assets/icons/
|   |-- calendar-x.svg
|   |-- user.svg
|   `-- wallet.svg
|-- docs/
|   |-- chat_cards_implementation_plan.md
|   `-- design/chat_cards.md
|-- example/lib/src/sections/
|   `-- chat_cards_section.dart
|-- example/test/
|   `-- chat_card_selector_test.dart
|-- lib/src/widgets/chat/
|   |-- chat.dart
|   |-- ui_chat_card_treatment.dart
|   |-- ui_chat_display_models.dart
|   |-- ui_chat_card_shell.dart
|   |-- ui_chat_card_header.dart
|   |-- ui_chat_metric_row.dart
|   |-- ui_chat_metric_grid.dart
|   |-- ui_chat_pill.dart
|   |-- ui_chat_divider_row.dart
|   |-- ui_chat_action_row.dart
|   |-- ui_ai_sparkle_indicator.dart
|   |-- ui_assistant_response_shell.dart
|   `-- cards/
|       |-- ui_communication_card.dart
|       |-- ui_appointment_action_card.dart
|       |-- ui_note_card.dart
|       |-- ui_contact_update_card.dart
|       |-- ui_disambiguation_card.dart
|       |-- ui_blocked_card.dart
|       |-- ui_filter_clarification_card.dart
|       |-- ui_insurance_card.dart
|       |-- ui_patient_balance_card.dart
|       |-- ui_provider_schedule_card.dart
|       |-- ui_today_schedule_overview_card.dart
|       |-- ui_claims_work_queue_card.dart
|       |-- ui_denials_rfi_card.dart
|       |-- ui_ar_aging_card.dart
|       |-- ui_openings_gaps_card.dart
|       |-- ui_list_card.dart
|       |-- ui_analytics_result_card.dart
|       |-- ui_send_forms_card.dart
|       |-- ui_today_so_far_card.dart
|       `-- ui_cultural_card.dart
`-- test/widgets/chat/
    `-- ui_chat_cards_test.dart
```

## Initial Visual Set Built

1. Shared primitives: card shell, header, pills, divider rows, metric rows, metric grids, action rows, assistant response shell, sparkle indicator.
2. Initial write/system visual cards: communication, appointment, note, contact update, send forms, disambiguation, blocked, filter clarification.
3. Initial read and office visual cards: insurance, patient balance, provider schedule, today schedule overview, claims work queue, denials/RFI, openings/gaps, AR aging, list, analytics result, today so far, cultural/fact.
4. Public display models: patient header, list item, metric grid item, per-card value objects.

## Test Strategy

1. Widget tests cover primitive rendering, treatment modes, assistant footer, sparkle rendering, representative card content, and narrow/wide constraints.
2. Selector tests cover initial selection, changing selection, provider schedule selection, blocked selection, and narrow/wide layouts.
3. Existing package tests are retained.
4. Golden tests were not added because the package did not have golden infrastructure.

## App-Specific Work Left Out

1. Mapping backend `card_type` values into these widgets.
2. API DTOs and wire contracts.
3. Data-layer calls and execute/cancel actions.
4. Chat message integration, navigation, patient/thread context, and selected row behavior.
5. App-specific state management.
