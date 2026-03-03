# Figma -> SwiftUI Mapping

Source:
- https://www.figma.com/make/RfTfoQIDcXlpY7BAOHqqIj/Reminder-app-design?t=ZT48YhzPq4U2M3Xf-0

## Frame to View Mapping
- Home / Reminder List -> `Features/ReminderList/ReminderListView.swift`
- Reminder Detail -> `Features/ReminderDetail/ReminderDetailView.swift`
- Create Reminder -> `Features/CreateReminder/CreateReminderView.swift`

## Reusable Components
- Reminder card -> `Components/ReminderCard.swift`
- Primary CTA button -> `Components/PrimaryButton.swift`
- Empty state block -> `Components/EmptyStateView.swift`

## Design Tokens
- Colors -> `DesignSystem/AppColor.swift`
- Typography -> `DesignSystem/AppTypography.swift`
- Spacing and radius -> `DesignSystem/AppSpacing.swift`
