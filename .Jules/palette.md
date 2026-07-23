## 2025-02-12 - Delete Action UX

**Learning:** Destructive actions without confirmation or loading state feedback can cause user anxiety and accidental data loss. Immediate visual feedback (like a loading spinner and disabling the button) reassures the user that the action was registered and is being processed.

**Action:** Whenever implementing a destructive action (like delete or remove), ensure it has a confirmation step, a loading state that prevents duplicate clicks, and clear visual feedback indicating the action is in progress.

## 2024-06-21 - Agent Creator Page Form Labels
**Learning:** React requires the use of `htmlFor` instead of `for` for linking `<label>` elements to input `id`s for accessibility, and Next.js projects strongly enforce this via linting. Custom `<Label>` components need to explicitly accept and pass down the `htmlFor` prop to ensure compatibility.
**Action:** When creating or modifying forms or custom form label components, always ensure they accept `htmlFor` and that associated input components have matching `id` attributes.

## 2025-02-12 - Screen Reader Labels for Search and Chat Inputs
**Learning:** Relying solely on `placeholder` attributes or context for inputs (like the main chat input or search bars) creates an inaccessible experience for screen reader users, as placeholders are not guaranteed to be announced or serve as accessible names.
**Action:** Always provide an explicitly associated `<label>` for every input field. For clean UIs where a visible label is not desired, use a visually hidden label (e.g., using Tailwind's `sr-only` class) linked to the input via `htmlFor` and `id` attributes to ensure robust screen reader support.
