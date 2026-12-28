# Chat Cards

Chat cards are the initial shared visual card set for Ui Mobile and
Chairside. They are pure presentation and must be fed simple display values from
the consuming app.

## Boundary

`ui_kit` owns:

```text
visual tokens
icons
card shell/header/body/footer primitives
typed display models
typed visual card widgets
example showcase
widget tests
```

Consuming apps own:

```text
backend card_type parsing
wire DTO mapping
data access and API calls
execute/cancel/write behavior
navigation
app state management
patient/thread context
```

## Treatment

Use `UiChatCardTreatment` to match the standalone showcase:

```dart
UiChatCardShell(
  treatment: UiChatCardTreatment.both,
  child: child,
)
```

Modes:

```text
plain  - base card surface
wash   - top-right spectrum wash
accent - left spectrum accent line
both   - wash plus accent line, the default
```

## Responsive Behavior

Cards rely on responsive grids/wraps internally. They support narrow mobile
widths and wider iPad widths without separate widget families.

## Visual Card Coverage

The shared visual set covers all 41 unique HTML showcase `card_type` values
with typed display widgets. Duplicate or near-duplicate HTML examples are
represented by grouped visual widgets; this is not one widget per backend
`card_type`. `UiDenialsRfiCard`, `UiOpeningsGapsCard`, and
`UiFilterClarificationCard` cover the denials/RFI, openings/gaps, and filter
clarification showcase cases.

These are visual widgets only. Apps still map backend `card_type` payloads into
simple labels, counts, display rows, and callbacks before passing data to
`ui_kit`.

The example app keeps an explicit HTML showcase coverage map in
`chatCardShowcaseHtmlCardTypeCoverage`. It documents grouped visual coverage
without adding backend parsing to the UI kit.

| HTML `card_type` | Shared visual widget |
|---|---|
| `communication`, `sms`, `email` | `UiCommunicationCard` |
| `appointment`, `appointment_cancel`, `appointment_reschedule` | `UiAppointmentActionCard` |
| `appointment_note`, `chart_note` | `UiNoteCard` |
| `contact_update` | `UiContactUpdateCard` |
| `send_forms` | `UiSendFormsCard` |
| `disambiguation` | `UiDisambiguationCard` |
| `blocked` | `UiBlockedCard` |
| `insurance_benefits_card` | `UiInsuranceCard` |
| `patient_balance_card` | `UiPatientBalanceCard` |
| `patient_health_summary_card`, `dental_history_card`, `treatment_plan_card`, `family_guarantor_card`, `patient_opportunities_card` | `UiPatientReadCard` |
| `patient_appointments_card`, `patient_communications_card`, `forms_documents_card`, `recall_hygiene_card`, `today_appointments_list_card`, `today_unconfirmed_list_card`, `today_waiting_list_card`, `patients_list_card`, `claims_list_card`, `balances_list_card`, `recalls_list_card`, `read_data` | `UiListCard` |
| `claims_preauth_card`, `claims_work_queue` | `UiClaimsWorkQueueCard` |
| `denials_rfi` | `UiDenialsRfiCard` |
| `ar_aging` | `UiArAgingCard` |
| `today_schedule_overview_card` | `UiTodayScheduleOverviewCard` |
| `provider_schedule_card` | `UiProviderScheduleCard` |
| `openings_gaps_card` | `UiOpeningsGapsCard` |
| `today_performance_card` | `UiTodaySoFarCard` |
| `filter_clarification_card` | `UiFilterClarificationCard` |
| `analytics_result_card` | `UiAnalyticsResultCard` |

## Action Labels

The example app's HTML parity samples use the exact showcase button labels.
Apps can override labels by passing their own `UiChatAction` list to each
card. `ui_kit` only renders the action row and calls the provided visual
callback; it does not execute writes, navigation, API calls, or workflow logic.

Backend `sms`, `email`, and appointment alias card types are supported by the
same shared visual components as their legacy grouped samples. The filter
clarification example keeps an app-provided action row (`Clear`, `Apply
filters`) as a UI-kit extension because the HTML card has no explicit
Apply/Clear footer.

## Example

```dart
UiProviderScheduleCard(
  locationName: 'Main Office',
  providers: const <UiProviderScheduleCardProvider>[
    UiProviderScheduleCardProvider(
      name: 'Dr. Chen',
      appointmentCountLabel: '14 appts',
      expectedProductionLabel: r'$9,850',
    ),
  ],
)
```

## Migration

1. Keep backend parsing in the app feature.
2. Map app-owned card data into the typed `ui_kit` display classes.
3. Pass callbacks to `UiChatAction`; keep API execution in the app.
4. Replace app-local visual card chrome with `UiChatCardShell` and shared card widgets.
