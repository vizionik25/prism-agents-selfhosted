## 2025-02-12 - Delete Action UX

**Learning:** Destructive actions without confirmation or loading state feedback can cause user anxiety and accidental data loss. Immediate visual feedback (like a loading spinner and disabling the button) reassures the user that the action was registered and is being processed.

**Action:** Whenever implementing a destructive action (like delete or remove), ensure it has a confirmation step, a loading state that prevents duplicate clicks, and clear visual feedback indicating the action is in progress.

## 2024-06-21 - Agent Creator Page Form Labels
**Learning:** React requires the use of `htmlFor` instead of `for` for linking `<label>` elements to input `id`s for accessibility, and Next.js projects strongly enforce this via linting. Custom `<Label>` components need to explicitly accept and pass down the `htmlFor` prop to ensure compatibility.
**Action:** When creating or modifying forms or custom form label components, always ensure they accept `htmlFor` and that associated input components have matching `id` attributes.
## 2025-02-12 - Next.js Middleware and Auth Bypasses
**Learning:** When using Playwright for visual verification, injecting mock authentication state into local storage using `page.add_init_script` is insufficient for routes protected by Next.js server-side middleware. The middleware relies on cookies (not local storage) and will intercept the request before the page loads, redirecting the browser to the login page regardless of the injected local storage state.
**Action:** When visual verification is required for a component used on a middleware-protected route, temporarily export the component and render it on a dedicated, unprotected test page (e.g., `frontend/src/app/test-component/page.tsx`) to safely isolate and test it. Remember to revert the export change and remove the test page before committing.
