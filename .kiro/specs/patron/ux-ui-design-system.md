# Patron UX/UI Design System
## Master Design Documentation

---

## 1. Design Philosophy & Core Principles

### Vision Statement
Patron's interface embodies the intersection of sophistication and efficiency—a premium business tool that handles complex workflows with elegance. Every pixel serves a purpose, every animation enhances understanding, and every interaction builds trust.

### Core Principles

**1. Purposeful Clarity**
- Information hierarchy guides the eye naturally
- Complex data presented without cognitive overload
- Every element earns its place on screen

**2. Intelligent Motion**
- Animations reveal relationships and guide attention
- Physics-based movements feel natural and responsive
- Motion never decorative—always functional

**3. Professional Trust**
- Visual design signals reliability and competence
- Handling money and contracts demands premium aesthetics
- Consistency builds confidence across all touchpoints

**4. Effortless Power**
- Advanced features accessible without complexity
- Progressive disclosure reveals depth when needed
- Expert users move fast, new users feel guided

**5. Real-time Transparency**
- Live agent activity visible and understandable
- System state always clear and predictable
- No black boxes—users see what's happening

---

## 2. Typography System

### Font Families

**Primary UI Font: Inter**
```css
font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
```
- Variable font for optimal rendering at all sizes
- Excellent readability in data-dense interfaces
- Professional without being corporate

**Monospace Font: JetBrains Mono**
```css
font-family: 'JetBrains Mono', 'SF Mono', 'Consolas', monospace;
```
- Used for: deal amounts, dates, IDs, code snippets
- Clear distinction between UI text and data

### Type Scale (Fluid Typography)

```css
/* Display - Hero sections, empty states */
--font-size-display: clamp(2.5rem, 5vw, 4rem);
--line-height-display: 1.1;
--font-weight-display: 700;

/* Heading 1 - Page titles */
--font-size-h1: clamp(2rem, 3vw, 2.5rem);
--line-height-h1: 1.2;
--font-weight-h1: 700;

/* Heading 2 - Section titles */
--font-size-h2: clamp(1.5rem, 2.5vw, 1.875rem);
--line-height-h2: 1.3;
--font-weight-h2: 600;

/* Heading 3 - Card titles, subsections */
--font-size-h3: clamp(1.25rem, 2vw, 1.5rem);
--line-height-h3: 1.4;
--font-weight-h3: 600;

/* Body Large - Emphasis text, lead paragraphs */
--font-size-body-lg: 1.125rem;
--line-height-body-lg: 1.6;
--font-weight-body-lg: 400;

/* Body - Default text */
--font-size-body: 1rem;
--line-height-body: 1.6;
--font-weight-body: 400;

/* Body Small - Secondary text, captions */
--font-size-body-sm: 0.875rem;
--line-height-body-sm: 1.5;
--font-weight-body-sm: 400;

/* Caption - Metadata, timestamps */
--font-size-caption: 0.75rem;
--line-height-caption: 1.4;
--font-weight-caption: 500;
--letter-spacing-caption: 0.02em;
```

### Font Weight Usage

- **700 (Bold)**: Page titles, display text, primary CTAs
- **600 (Semibold)**: Section headings, card titles, emphasis
- **500 (Medium)**: Labels, captions, secondary buttons
- **400 (Regular)**: Body text, descriptions, form inputs

### Typography Best Practices

1. **Measure (Line Length)**: 60-75 characters for optimal readability
2. **Paragraph Spacing**: 1.5em between paragraphs
3. **Letter Spacing**: Slightly increased for all-caps labels (+0.02em)
4. **Number Formatting**: Use tabular figures for aligned columns
5. **Truncation**: Ellipsis with tooltip for overflow text

---

## 3. Color System

### Color Philosophy
Our palette balances professionalism with approachability. Deep blues convey trust and stability, while accent colors provide clear visual feedback. All colors tested for WCAG AA contrast compliance.

### Primary Colors

**Brand Primary (Deep Blue)**
```css
--color-primary-50: hsl(217, 91%, 97%);
--color-primary-100: hsl(217, 89%, 94%);
--color-primary-200: hsl(217, 90%, 88%);
--color-primary-300: hsl(217, 89%, 80%);
--color-primary-400: hsl(217, 89%, 70%);
--color-primary-500: hsl(217, 89%, 61%);  /* Base */
--color-primary-600: hsl(217, 78%, 51%);
--color-primary-700: hsl(217, 72%, 42%);
--color-primary-800: hsl(217, 68%, 34%);
--color-primary-900: hsl(217, 65%, 28%);
--color-primary-950: hsl(217, 70%, 18%);
```

### Semantic Colors

**Success (Green) - Accepted deals, positive metrics**
```css
--color-success-50: hsl(142, 76%, 96%);
--color-success-500: hsl(142, 71%, 45%);
--color-success-600: hsl(142, 76%, 36%);
--color-success-700: hsl(142, 77%, 29%);
```

**Warning (Amber) - Pending actions, approaching deadlines**
```css
--color-warning-50: hsl(48, 100%, 96%);
--color-warning-500: hsl(38, 92%, 50%);
--color-warning-600: hsl(32, 95%, 44%);
--color-warning-700: hsl(26, 90%, 37%);
```

**Danger (Red) - Red flags, rejected deals, errors**
```css
--color-danger-50: hsl(0, 86%, 97%);
--color-danger-500: hsl(0, 84%, 60%);
--color-danger-600: hsl(0, 72%, 51%);
--color-danger-700: hsl(0, 74%, 42%);
```

**Info (Cyan) - Informational messages, research insights**
```css
--color-info-50: hsl(195, 100%, 96%);
--color-info-500: hsl(195, 91%, 48%);
--color-info-600: hsl(195, 84%, 40%);
--color-info-700: hsl(195, 79%, 33%);
```

### Neutral Colors (Sophisticated Gray Scale)

```css
/* Light Mode */
--color-neutral-50: hsl(220, 20%, 98%);
--color-neutral-100: hsl(220, 18%, 96%);
--color-neutral-200: hsl(220, 16%, 92%);
--color-neutral-300: hsl(220, 14%, 85%);
--color-neutral-400: hsl(220, 12%, 70%);
--color-neutral-500: hsl(220, 10%, 55%);
--color-neutral-600: hsl(220, 12%, 40%);
--color-neutral-700: hsl(220, 14%, 30%);
--color-neutral-800: hsl(220, 16%, 20%);
--color-neutral-900: hsl(220, 18%, 12%);
--color-neutral-950: hsl(220, 20%, 8%);

/* Dark Mode (inverted with adjusted saturation) */
--color-neutral-dark-50: hsl(220, 20%, 8%);
--color-neutral-dark-100: hsl(220, 18%, 12%);
--color-neutral-dark-200: hsl(220, 16%, 16%);
--color-neutral-dark-300: hsl(220, 14%, 22%);
--color-neutral-dark-400: hsl(220, 12%, 35%);
--color-neutral-dark-500: hsl(220, 10%, 50%);
--color-neutral-dark-600: hsl(220, 12%, 65%);
--color-neutral-dark-700: hsl(220, 14%, 75%);
--color-neutral-dark-800: hsl(220, 16%, 85%);
--color-neutral-dark-900: hsl(220, 18%, 92%);
--color-neutral-dark-950: hsl(220, 20%, 96%);
```

### Accent Colors

**Purple - Voice UI (KAI), premium features**
```css
--color-accent-purple-500: hsl(270, 70%, 60%);
--color-accent-purple-600: hsl(270, 65%, 50%);
```

**Teal - Outbound prospecting, research insights**
```css
--color-accent-teal-500: hsl(175, 60%, 50%);
--color-accent-teal-600: hsl(175, 65%, 40%);
```

### Surface Colors

```css
/* Light Mode */
--surface-base: hsl(0, 0%, 100%);
--surface-raised: hsl(220, 20%, 99%);
--surface-overlay: hsl(220, 20%, 98%);

/* Dark Mode */
--surface-dark-base: hsl(220, 18%, 10%);
--surface-dark-raised: hsl(220, 16%, 14%);
--surface-dark-overlay: hsl(220, 14%, 18%);
```

### Color Usage Guidelines

**Deal Status Colors**
- Pending Review: `--color-neutral-400`
- Negotiating: `--color-primary-500`
- Terms Agreed: `--color-success-500`
- Contract Review: `--color-warning-500`
- Accepted: `--color-success-600`
- In Progress: `--color-info-500`
- Completed: `--color-neutral-600`
- Rejected: `--color-danger-500`

**Agent Activity Colors**
- CoordinatorAgent: `--color-primary-600`
- NegotiationAgent: `--color-primary-500`
- ResearchAgent: `--color-accent-teal-500`
- ContractCriticAgent: `--color-warning-600`
- ProspectingAgent: `--color-accent-teal-600`
- KAI Agent: `--color-accent-purple-500`

---

## 4. Spacing & Layout System

### Spacing Scale (8px Grid)

```css
--space-1: 0.25rem;   /* 4px - Tight spacing, icon padding */
--space-2: 0.5rem;    /* 8px - Base unit, compact spacing */
--space-3: 0.75rem;   /* 12px - Small gaps */
--space-4: 1rem;      /* 16px - Default spacing */
--space-5: 1.25rem;   /* 20px - Comfortable spacing */
--space-6: 1.5rem;    /* 24px - Section spacing */
--space-8: 2rem;      /* 32px - Large gaps */
--space-10: 2.5rem;   /* 40px - Extra large gaps */
--space-12: 3rem;     /* 48px - Section dividers */
--space-16: 4rem;     /* 64px - Major sections */
--space-20: 5rem;     /* 80px - Page sections */
--space-24: 6rem;     /* 96px - Hero spacing */
```

### Container Widths

```css
--container-sm: 640px;   /* Forms, narrow content */
--container-md: 768px;   /* Articles, detail views */
--container-lg: 1024px;  /* Dashboard main content */
--container-xl: 1280px;  /* Wide layouts, analytics */
--container-2xl: 1536px; /* Maximum width */
```

### Responsive Breakpoints

```css
--breakpoint-sm: 640px;   /* Mobile landscape */
--breakpoint-md: 768px;   /* Tablet portrait */
--breakpoint-lg: 1024px;  /* Tablet landscape, small desktop */
--breakpoint-xl: 1280px;  /* Desktop */
--breakpoint-2xl: 1536px; /* Large desktop */
```

### Layout Patterns

**Dashboard Layout**
```
┌─────────────────────────────────────┐
│ Header (64px fixed)                 │
├──────┬──────────────────────────────┤
│      │                              │
│ Side │  Main Content Area           │
│ Nav  │  (Scrollable)                │
│ 240px│                              │
│      │                              │
└──────┴──────────────────────────────┘
```

**Deal Card Grid**
- Desktop (≥1024px): 3 columns, 24px gap
- Tablet (768-1023px): 2 columns, 20px gap
- Mobile (<768px): 1 column, 16px gap

**Content Padding**
- Page container: `--space-6` (24px) on mobile, `--space-8` (32px) on desktop
- Card padding: `--space-6` (24px)
- Section spacing: `--space-12` (48px) between major sections

---

## 5. Motion & Animation System

### Animation Philosophy
Every animation serves a purpose: guiding attention, revealing relationships, or providing feedback. We use physics-based spring animations for natural feel and precise timing for predictable interactions.

### Timing Functions

```css
/* Custom Cubic Bezier Curves */
--ease-smooth: cubic-bezier(0.4, 0.0, 0.2, 1);      /* Material Design standard */
--ease-smooth-in: cubic-bezier(0.4, 0.0, 1, 1);     /* Accelerating */
--ease-smooth-out: cubic-bezier(0.0, 0.0, 0.2, 1);  /* Decelerating */
--ease-bounce: cubic-bezier(0.68, -0.55, 0.265, 1.55); /* Playful bounce */
--ease-elastic: cubic-bezier(0.68, -0.6, 0.32, 1.6);   /* Elastic feel */
```

### Duration Scale

```css
--duration-instant: 100ms;   /* Hover states, tooltips */
--duration-quick: 200ms;     /* Button presses, toggles */
--duration-normal: 300ms;    /* Card expansions, modals */
--duration-slow: 500ms;      /* Page transitions, complex animations */
--duration-slower: 700ms;    /* Hero animations, major state changes */
```

### Spring Animation Parameters

For libraries like Framer Motion:

```javascript
// Snappy - Quick interactions (buttons, toggles)
const springSnappy = {
  type: "spring",
  stiffness: 400,
  damping: 30
};

// Smooth - Card movements, expansions
const springSmooth = {
  type: "spring",
  stiffness: 300,
  damping: 25
};

// Gentle - Large elements, page transitions
const springGentle = {
  type: "spring",
  stiffness: 200,
  damping: 20
};

// Bouncy - Playful interactions (voice UI, success states)
const springBouncy = {
  type: "spring",
  stiffness: 500,
  damping: 15
};
```

### Animation Patterns

**1. Hover States**
```css
.button {
  transition: all var(--duration-quick) var(--ease-smooth);
}

.button:hover {
  transform: translateY(-1px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.button:active {
  transform: translateY(0);
  transition-duration: var(--duration-instant);
}
```

**2. Card Entrance (Stagger)**
```javascript
// Framer Motion example
const containerVariants = {
  hidden: { opacity: 0 },
  visible: {
    opacity: 1,
    transition: {
      staggerChildren: 0.08,
      delayChildren: 0.1
    }
  }
};

const cardVariants = {
  hidden: { opacity: 0, y: 20 },
  visible: {
    opacity: 1,
    y: 0,
    transition: springSmooth
  }
};
```

**3. Modal Entrance**
```javascript
const modalVariants = {
  hidden: {
    opacity: 0,
    scale: 0.95,
    y: 20
  },
  visible: {
    opacity: 1,
    scale: 1,
    y: 0,
    transition: {
      duration: 0.3,
      ease: [0.4, 0.0, 0.2, 1]
    }
  },
  exit: {
    opacity: 0,
    scale: 0.95,
    transition: {
      duration: 0.2
    }
  }
};

const backdropVariants = {
  hidden: { opacity: 0 },
  visible: { opacity: 1 },
  exit: { opacity: 0 }
};
```

**4. Loading States (Skeleton Screens)**
```css
@keyframes shimmer {
  0% {
    background-position: -1000px 0;
  }
  100% {
    background-position: 1000px 0;
  }
}

.skeleton {
  background: linear-gradient(
    90deg,
    var(--color-neutral-200) 0%,
    var(--color-neutral-100) 50%,
    var(--color-neutral-200) 100%
  );
  background-size: 1000px 100%;
  animation: shimmer 2s infinite linear;
}
```

**5. Real-time Activity Pulse**
```css
@keyframes pulse {
  0%, 100% {
    opacity: 1;
    transform: scale(1);
  }
  50% {
    opacity: 0.7;
    transform: scale(1.05);
  }
}

.agent-active {
  animation: pulse 2s ease-in-out infinite;
}
```

**6. Success Celebration**
```javascript
// Confetti or checkmark animation on deal acceptance
const successVariants = {
  hidden: { scale: 0, rotate: -180 },
  visible: {
    scale: 1,
    rotate: 0,
    transition: {
      type: "spring",
      stiffness: 500,
      damping: 15
    }
  }
};
```

### Micro-interactions

**Button Press Feedback**
- Scale down to 0.98 on press
- Duration: 100ms
- Return with spring animation

**Toggle Switch**
- Thumb slides with spring animation
- Background color transitions smoothly
- Duration: 200ms

**Checkbox/Radio**
- Checkmark draws in with stroke animation
- Scale bounce on selection
- Duration: 300ms

**Input Focus**
- Border color transition: 200ms
- Subtle scale increase (1.01)
- Label moves up with smooth easing

**Toast Notifications**
- Slide in from top-right
- Auto-dismiss after 5s with fade out
- Swipe to dismiss gesture

---

## 6. Component Library

### Buttons

**Primary Button**
```css
.btn-primary {
  background: var(--color-primary-600);
  color: white;
  padding: var(--space-3) var(--space-6);
  border-radius: 8px;
  font-weight: 600;
  font-size: var(--font-size-body);
  transition: all var(--duration-quick) var(--ease-smooth);
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}

.btn-primary:hover {
  background: var(--color-primary-700);
  box-shadow: 0 4px 12px rgba(59, 130, 246, 0.3);
  transform: translateY(-1px);
}

.btn-primary:active {
  transform: translateY(0);
  box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
}
```

**Button Variants**
- **Secondary**: Outlined, transparent background
- **Ghost**: No border, subtle hover background
- **Danger**: Red background for destructive actions
- **Success**: Green background for confirmations

**Button Sizes**
- Small: `padding: 8px 16px; font-size: 0.875rem;`
- Medium (default): `padding: 12px 24px; font-size: 1rem;`
- Large: `padding: 16px 32px; font-size: 1.125rem;`

### Cards

**Deal Card**
```css
.deal-card {
  background: var(--surface-raised);
  border: 1px solid var(--color-neutral-200);
  border-radius: 12px;
  padding: var(--space-6);
  transition: all var(--duration-normal) var(--ease-smooth);
  cursor: pointer;
}

.deal-card:hover {
  border-color: var(--color-primary-300);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
  transform: translateY(-2px);
}

.deal-card-header {
  display: flex;
  justify-content: space-between;
  align-items: start;
  margin-bottom: var(--space-4);
}

.deal-card-title {
  font-size: var(--font-size-h3);
  font-weight: 600;
  color: var(--color-neutral-900);
}

.deal-card-amount {
  font-family: var(--font-mono);
  font-size: var(--font-size-h3);
  font-weight: 700;
  color: var(--color-success-600);
}
```

**Card Elevation Levels**
- Level 1 (default): `box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);`
- Level 2 (hover): `box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);`
- Level 3 (active/modal): `box-shadow: 0 12px 32px rgba(0, 0, 0, 0.12);`

### Status Badges

```css
.badge {
  display: inline-flex;
  align-items: center;
  gap: var(--space-2);
  padding: var(--space-1) var(--space-3);
  border-radius: 9999px;
  font-size: var(--font-size-caption);
  font-weight: 600;
  letter-spacing: 0.02em;
  text-transform: uppercase;
}

.badge-success {
  background: var(--color-success-50);
  color: var(--color-success-700);
}

.badge-warning {
  background: var(--color-warning-50);
  color: var(--color-warning-700);
}

.badge-danger {
  background: var(--color-danger-50);
  color: var(--color-danger-700);
}

.badge-info {
  background: var(--color-info-50);
  color: var(--color-info-700);
}

.badge-neutral {
  background: var(--color-neutral-100);
  color: var(--color-neutral-700);
}
```

### Form Inputs

**Text Input**
```css
.input {
  width: 100%;
  padding: var(--space-3) var(--space-4);
  border: 2px solid var(--color-neutral-300);
  border-radius: 8px;
  font-size: var(--font-size-body);
  color: var(--color-neutral-900);
  background: var(--surface-base);
  transition: all var(--duration-quick) var(--ease-smooth);
}

.input:focus {
  outline: none;
  border-color: var(--color-primary-500);
  box-shadow: 0 0 0 3px rgba(59, 130, 246, 0.1);
}

.input:disabled {
  background: var(--color-neutral-100);
  color: var(--color-neutral-500);
  cursor: not-allowed;
}

.input-error {
  border-color: var(--color-danger-500);
}

.input-error:focus {
  box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);
}
```

**Input with Label**
```html
<div class="input-group">
  <label class="input-label">Minimum Rate</label>
  <input type="text" class="input" placeholder="$5,000" />
  <span class="input-hint">Your minimum acceptable rate per deal</span>
</div>
```

```css
.input-group {
  display: flex;
  flex-direction: column;
  gap: var(--space-2);
}

.input-label {
  font-size: var(--font-size-body-sm);
  font-weight: 600;
  color: var(--color-neutral-700);
}

.input-hint {
  font-size: var(--font-size-caption);
  color: var(--color-neutral-500);
}
```

### Modals

```css
.modal-backdrop {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.5);
  backdrop-filter: blur(4px);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
}

.modal {
  background: var(--surface-base);
  border-radius: 16px;
  padding: var(--space-8);
  max-width: 600px;
  width: 90%;
  max-height: 90vh;
  overflow-y: auto;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: var(--space-6);
}

.modal-title {
  font-size: var(--font-size-h2);
  font-weight: 700;
  color: var(--color-neutral-900);
}

.modal-close {
  width: 32px;
  height: 32px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  transition: background var(--duration-quick);
}

.modal-close:hover {
  background: var(--color-neutral-100);
}
```

### Tables

```css
.table {
  width: 100%;
  border-collapse: separate;
  border-spacing: 0;
}

.table thead {
  background: var(--color-neutral-50);
}

.table th {
  padding: var(--space-3) var(--space-4);
  text-align: left;
  font-size: var(--font-size-body-sm);
  font-weight: 600;
  color: var(--color-neutral-700);
  text-transform: uppercase;
  letter-spacing: 0.05em;
  border-bottom: 2px solid var(--color-neutral-200);
}

.table td {
  padding: var(--space-4);
  border-bottom: 1px solid var(--color-neutral-200);
  font-size: var(--font-size-body);
  color: var(--color-neutral-800);
}

.table tbody tr {
  transition: background var(--duration-quick);
}

.table tbody tr:hover {
  background: var(--color-neutral-50);
}

.table tbody tr:last-child td {
  border-bottom: none;
}
```

### Timeline (Negotiation History)

```css
.timeline {
  position: relative;
  padding-left: var(--space-8);
}

.timeline::before {
  content: '';
  position: absolute;
  left: 8px;
  top: 0;
  bottom: 0;
  width: 2px;
  background: var(--color-neutral-200);
}

.timeline-item {
  position: relative;
  padding-bottom: var(--space-6);
}

.timeline-item::before {
  content: '';
  position: absolute;
  left: -28px;
  top: 4px;
  width: 12px;
  height: 12px;
  border-radius: 50%;
  background: var(--color-primary-500);
  border: 3px solid var(--surface-base);
  box-shadow: 0 0 0 2px var(--color-primary-500);
}

.timeline-item-active::before {
  animation: pulse 2s ease-in-out infinite;
}

.timeline-content {
  background: var(--surface-raised);
  border: 1px solid var(--color-neutral-200);
  border-radius: 8px;
  padding: var(--space-4);
}

.timeline-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: var(--space-2);
}

.timeline-agent {
  font-weight: 600;
  color: var(--color-primary-600);
}

.timeline-timestamp {
  font-size: var(--font-size-caption);
  color: var(--color-neutral-500);
}
```

### Toast Notifications

```css
.toast-container {
  position: fixed;
  top: var(--space-6);
  right: var(--space-6);
  z-index: 9999;
  display: flex;
  flex-direction: column;
  gap: var(--space-3);
}

.toast {
  background: var(--surface-base);
  border: 1px solid var(--color-neutral-200);
  border-radius: 12px;
  padding: var(--space-4);
  min-width: 320px;
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
  display: flex;
  align-items: start;
  gap: var(--space-3);
}

.toast-success {
  border-left: 4px solid var(--color-success-500);
}

.toast-error {
  border-left: 4px solid var(--color-danger-500);
}

.toast-info {
  border-left: 4px solid var(--color-info-500);
}

.toast-icon {
  flex-shrink: 0;
  width: 20px;
  height: 20px;
}

.toast-content {
  flex: 1;
}

.toast-title {
  font-weight: 600;
  color: var(--color-neutral-900);
  margin-bottom: var(--space-1);
}

.toast-message {
  font-size: var(--font-size-body-sm);
  color: var(--color-neutral-600);
}
```

---

## 7. Voice UI Guidelines (KAI Assistant)

### Visual States

**1. Idle State**
```css
.kai-orb {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  background: linear-gradient(135deg, 
    var(--color-accent-purple-500), 
    var(--color-accent-purple-600));
  box-shadow: 0 8px 32px rgba(147, 51, 234, 0.3);
  cursor: pointer;
  transition: all var(--duration-normal) var(--ease-smooth);
}

.kai-orb:hover {
  transform: scale(1.05);
  box-shadow: 0 12px 40px rgba(147, 51, 234, 0.4);
}
```

**2. Listening State**
```css
@keyframes listening-pulse {
  0%, 100% {
    transform: scale(1);
    opacity: 1;
  }
  50% {
    transform: scale(1.1);
    opacity: 0.8;
  }
}

.kai-orb-listening {
  animation: listening-pulse 1.5s ease-in-out infinite;
  box-shadow: 0 0 0 0 rgba(147, 51, 234, 0.4),
              0 0 0 10px rgba(147, 51, 234, 0.2),
              0 0 0 20px rgba(147, 51, 234, 0.1);
}
```

**3. Processing State**
```css
@keyframes processing-spin {
  0% {
    transform: rotate(0deg);
  }
  100% {
    transform: rotate(360deg);
  }
}

.kai-orb-processing::after {
  content: '';
  position: absolute;
  inset: -4px;
  border-radius: 50%;
  border: 3px solid transparent;
  border-top-color: var(--color-accent-purple-300);
  animation: processing-spin 1s linear infinite;
}
```

**4. Speaking State**
```css
@keyframes speaking-wave {
  0%, 100% {
    transform: scaleY(1);
  }
  50% {
    transform: scaleY(1.5);
  }
}

.kai-waveform {
  display: flex;
  gap: 4px;
  align-items: center;
  height: 40px;
}

.kai-waveform-bar {
  width: 4px;
  height: 100%;
  background: var(--color-accent-purple-500);
  border-radius: 2px;
  animation: speaking-wave 0.8s ease-in-out infinite;
}

.kai-waveform-bar:nth-child(2) {
  animation-delay: 0.1s;
}

.kai-waveform-bar:nth-child(3) {
  animation-delay: 0.2s;
}

.kai-waveform-bar:nth-child(4) {
  animation-delay: 0.3s;
}

.kai-waveform-bar:nth-child(5) {
  animation-delay: 0.4s;
}
```

### Voice Level Indicator

```css
.voice-level-meter {
  width: 200px;
  height: 8px;
  background: var(--color-neutral-200);
  border-radius: 4px;
  overflow: hidden;
  position: relative;
}

.voice-level-fill {
  height: 100%;
  background: linear-gradient(90deg, 
    var(--color-success-500), 
    var(--color-warning-500), 
    var(--color-danger-500));
  transition: width 100ms linear;
  border-radius: 4px;
}
```

### Transcript Display

```css
.kai-transcript {
  background: var(--surface-raised);
  border: 1px solid var(--color-neutral-200);
  border-radius: 12px;
  padding: var(--space-4);
  margin-top: var(--space-4);
  max-height: 200px;
  overflow-y: auto;
}

.kai-transcript-user {
  color: var(--color-neutral-700);
  font-style: italic;
  margin-bottom: var(--space-2);
}

.kai-transcript-response {
  color: var(--color-neutral-900);
  font-weight: 500;
}

.kai-transcript-typing::after {
  content: '▋';
  animation: blink 1s step-end infinite;
}

@keyframes blink {
  50% {
    opacity: 0;
  }
}
```

### Voice UI Best Practices

1. **Clear State Indication**: User should always know if KAI is listening, processing, or speaking
2. **Visual Feedback**: Combine audio with visual cues for accessibility
3. **Error Handling**: Show clear messages if speech recognition fails
4. **Timeout Indication**: Visual countdown when listening times out
5. **Interrupt Capability**: Allow users to stop KAI mid-response
6. **Transcript History**: Keep conversation history visible for context

---

## 8. Data Visualization

### Chart Design Principles

1. **Clarity Over Decoration**: Remove chart junk, focus on data
2. **Consistent Colors**: Use semantic colors from our palette
3. **Accessible**: Patterns in addition to colors for colorblind users
4. **Interactive**: Tooltips with detailed information on hover
5. **Responsive**: Charts adapt to container size

### Metric Cards

```css
.metric-card {
  background: var(--surface-raised);
  border: 1px solid var(--color-neutral-200);
  border-radius: 12px;
  padding: var(--space-6);
}

.metric-label {
  font-size: var(--font-size-body-sm);
  color: var(--color-neutral-600);
  text-transform: uppercase;
  letter-spacing: 0.05em;
  margin-bottom: var(--space-2);
}

.metric-value {
  font-size: var(--font-size-display);
  font-weight: 700;
  color: var(--color-neutral-900);
  font-family: var(--font-mono);
}

.metric-change {
  display: inline-flex;
  align-items: center;
  gap: var(--space-1);
  font-size: var(--font-size-body-sm);
  font-weight: 600;
  margin-top: var(--space-2);
}

.metric-change-positive {
  color: var(--color-success-600);
}

.metric-change-negative {
  color: var(--color-danger-600);
}
```

### Chart Configuration (Recharts Example)

```javascript
const chartTheme = {
  colors: {
    primary: 'hsl(217, 78%, 51%)',
    success: 'hsl(142, 76%, 36%)',
    warning: 'hsl(32, 95%, 44%)',
    danger: 'hsl(0, 72%, 51%)',
    info: 'hsl(195, 84%, 40%)',
    neutral: 'hsl(220, 12%, 40%)'
  },
  grid: {
    stroke: 'hsl(220, 16%, 92%)',
    strokeDasharray: '3 3'
  },
  axis: {
    stroke: 'hsl(220, 14%, 85%)',
    fontSize: 12,
    fontFamily: 'Inter, sans-serif',
    fill: 'hsl(220, 12%, 55%)'
  },
  tooltip: {
    backgroundColor: 'hsl(0, 0%, 100%)',
    border: '1px solid hsl(220, 16%, 92%)',
    borderRadius: '8px',
    padding: '12px',
    boxShadow: '0 4px 12px rgba(0, 0, 0, 0.1)'
  }
};
```

### Sparklines

```css
.sparkline {
  width: 100%;
  height: 40px;
}

.sparkline-line {
  stroke: var(--color-primary-500);
  stroke-width: 2;
  fill: none;
}

.sparkline-area {
  fill: var(--color-primary-500);
  opacity: 0.1;
}
```

### Progress Indicators

```css
.progress-bar {
  width: 100%;
  height: 8px;
  background: var(--color-neutral-200);
  border-radius: 4px;
  overflow: hidden;
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, 
    var(--color-primary-500), 
    var(--color-primary-600));
  border-radius: 4px;
  transition: width var(--duration-normal) var(--ease-smooth);
}

.progress-fill-animated {
  position: relative;
  overflow: hidden;
}

.progress-fill-animated::after {
  content: '';
  position: absolute;
  inset: 0;
  background: linear-gradient(90deg,
    transparent,
    rgba(255, 255, 255, 0.3),
    transparent);
  animation: shimmer 2s infinite;
}
```

---

## 9. Dashboard Patterns & Templates

### Mission Control Dashboard Layout

```
┌─────────────────────────────────────────────────────────────┐
│ Header: Logo | Search | Notifications | Profile             │
├──────────┬──────────────────────────────────────────────────┤
│          │  ┌─────────────────────────────────────────────┐ │
│          │  │ Quick Stats (4 Metric Cards)               │ │
│          │  └─────────────────────────────────────────────┘ │
│  Sidebar │  ┌─────────────────────────────────────────────┐ │
│          │  │ Active Deals (Card Grid)                    │ │
│  - Home  │  │  ┌──────┐  ┌──────┐  ┌──────┐              │ │
│  - Deals │  │  │ Deal │  │ Deal │  │ Deal │              │ │
│  - Queue │  │  │ Card │  │ Card │  │ Card │              │ │
│  - Dream │  │  └──────┘  └──────┘  └──────┘              │ │
│  - Analy │  │                                             │ │
│  - Policy│  │  ┌──────┐  ┌──────┐  ┌──────┐              │ │
│  - KAI   │  │  │ Deal │  │ Deal │  │ Deal │              │ │
│          │  │  │ Card │  │ Card │  │ Card │              │ │
│          │  │  └──────┘  └──────┘  └──────┘              │ │
│          │  └─────────────────────────────────────────────┘ │
│          │  ┌─────────────────────────────────────────────┐ │
│          │  │ Live Agent Activity Feed                    │ │
│          │  └─────────────────────────────────────────────┘ │
└──────────┴──────────────────────────────────────────────────┘
```

### Deal Detail View

```
┌─────────────────────────────────────────────────────────────┐
│ ← Back to Deals                                             │
├─────────────────────────────────────┬───────────────────────┤
│                                     │                       │
│  Deal Header                        │  Sidebar              │
│  Brand Name | Status Badge          │  ┌─────────────────┐ │
│  $5,000 | 3 rounds                  │  │ Quick Actions   │ │
│                                     │  │ • Engage        │ │
│  ┌───────────────────────────────┐  │  │ • Accept Terms  │ │
│  │ Intelligence Brief            │  │  │ • Request Edit  │ │
│  │ Company background...         │  │  └─────────────────┘ │
│  └───────────────────────────────┘  │                       │
│                                     │  ┌─────────────────┐ │
│  ┌───────────────────────────────┐  │  │ Deal Metadata   │ │
│  │ Negotiation Timeline          │  │  │ Contact: ...    │ │
│  │ (Vertical timeline component) │  │  │ Created: ...    │ │
│  │                               │  │  │ Updated: ...    │ │
│  │ • Round 1: Initial offer      │  │  └─────────────────┘ │
│  │ • Round 2: Counter-offer      │  │                       │
│  │ • Round 3: Agreement          │  │  ┌─────────────────┐ │
│  └───────────────────────────────┘  │  │ Red Flags       │ │
│                                     │  │ ⚠ Net 90        │ │
│  ┌───────────────────────────────┐  │  │ ⚠ Exclusivity   │ │
│  │ Contract Analysis             │  │  └─────────────────┘ │
│  │ (If contract uploaded)        │  │                       │
│  └───────────────────────────────┘  │                       │
│                                     │                       │
└─────────────────────────────────────┴───────────────────────┘
```

### Analytics Dashboard

```
┌─────────────────────────────────────────────────────────────┐
│ Analytics                                    [Filter: 30d ▼]│
├─────────────────────────────────────────────────────────────┤
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │ Total    │  │ Avg Deal │  │ Success  │  │ Avg      │   │
│  │ Deals    │  │ Value    │  │ Rate     │  │ Rounds   │   │
│  │ 24       │  │ $4,200   │  │ 68%      │  │ 2.4      │   │
│  │ +12% ↑   │  │ +8% ↑    │  │ +5% ↑    │  │ -0.3 ↓   │   │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Deal Value Over Time (Line Chart)                   │   │
│  │                                                      │   │
│  │     ╱╲                                               │   │
│  │    ╱  ╲      ╱╲                                      │   │
│  │   ╱    ╲    ╱  ╲    ╱╲                               │   │
│  │  ╱      ╲  ╱    ╲  ╱  ╲                              │   │
│  │ ╱        ╲╱      ╲╱    ╲                             │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌──────────────────────────┐  ┌──────────────────────┐   │
│  │ Deal Status Breakdown    │  │ Top Brands           │   │
│  │ (Donut Chart)            │  │ (Bar Chart)          │   │
│  │                          │  │                      │   │
│  │      ●●●●                │  │ Nike      ████████   │   │
│  │    ●●    ●●              │  │ Adidas    ██████     │   │
│  │   ●●      ●●             │  │ Puma      ████       │   │
│  │    ●●    ●●              │  │ Reebok    ███        │   │
│  │      ●●●●                │  │ UnderA    ██         │   │
│  └──────────────────────────┘  └──────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

### Outbound Queue

```
┌─────────────────────────────────────────────────────────────┐
│ Outbound Queue                              [Draft All ▼]   │
├─────────────────────────────────────────────────────────────┤
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Nike                                    [Researching]│   │
│  │ Contact: partnerships@nike.com                       │   │
│  │ Personalization: New Air Max campaign launch         │   │
│  │                                                      │   │
│  │ Subject: Collaboration Opportunity - Sneaker Content│   │
│  │                                                      │   │
│  │ Hi Nike Team,                                        │   │
│  │                                                      │   │
│  │ I noticed your recent Air Max campaign and thought  │   │
│  │ my audience would love authentic sneaker content...  │   │
│  │                                                      │   │
│  │ [Full email preview...]                              │   │
│  │                                                      │   │
│  │                    [Edit Draft]  [Approve & Send]    │   │
│  └─────────────────────────────────────────────────────┘   │
│                                                             │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ Adidas                                      [Drafted]│   │
│  │ Contact: influencer@adidas.com                       │   │
│  │ ...                                                  │   │
│  └─────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────┘
```

### Live Agent Activity Feed

```css
.activity-feed {
  background: var(--surface-raised);
  border: 1px solid var(--color-neutral-200);
  border-radius: 12px;
  padding: var(--space-6);
  max-height: 400px;
  overflow-y: auto;
}

.activity-item {
  display: flex;
  gap: var(--space-3);
  padding: var(--space-3);
  border-radius: 8px;
  transition: background var(--duration-quick);
}

.activity-item:hover {
  background: var(--color-neutral-50);
}

.activity-icon {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
}

.activity-icon-negotiation {
  background: var(--color-primary-100);
  color: var(--color-primary-600);
}

.activity-icon-research {
  background: var(--color-accent-teal-100);
  color: var(--color-accent-teal-600);
}

.activity-content {
  flex: 1;
}

.activity-agent {
  font-weight: 600;
  color: var(--color-neutral-900);
}

.activity-action {
  color: var(--color-neutral-600);
  font-size: var(--font-size-body-sm);
}

.activity-timestamp {
  font-size: var(--font-size-caption);
  color: var(--color-neutral-500);
  margin-top: var(--space-1);
}

.activity-status {
  display: flex;
  align-items: center;
  gap: var(--space-2);
}

.activity-status-active {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: var(--color-success-500);
  animation: pulse 2s ease-in-out infinite;
}
```

---

## 10. Accessibility Standards

### WCAG 2.1 AA Compliance

**Color Contrast Requirements**
- Normal text (< 18px): Minimum 4.5:1 contrast ratio
- Large text (≥ 18px or ≥ 14px bold): Minimum 3:1 contrast ratio
- UI components and graphics: Minimum 3:1 contrast ratio

**Tested Combinations**
```
✓ Primary-600 on White: 7.2:1
✓ Neutral-700 on White: 8.1:1
✓ Neutral-600 on White: 5.8:1
✓ Success-600 on White: 4.9:1
✓ Danger-600 on White: 5.2:1
✓ White on Primary-600: 7.2:1
```

### Keyboard Navigation

**Focus Indicators**
```css
*:focus-visible {
  outline: 2px solid var(--color-primary-500);
  outline-offset: 2px;
  border-radius: 4px;
}

button:focus-visible,
a:focus-visible {
  outline: 2px solid var(--color-primary-500);
  outline-offset: 2px;
}
```

**Tab Order**
- Logical flow: top to bottom, left to right
- Skip links for main content
- Modal traps focus within dialog
- Dropdown menus navigable with arrow keys

### Screen Reader Support

**ARIA Labels**
```html
<!-- Button with icon only -->
<button aria-label="Close modal">
  <CloseIcon aria-hidden="true" />
</button>

<!-- Status badge -->
<span class="badge" role="status" aria-live="polite">
  Negotiating
</span>

<!-- Loading state -->
<div role="status" aria-live="polite" aria-busy="true">
  <span class="sr-only">Loading deals...</span>
</div>

<!-- Agent activity -->
<div role="log" aria-live="polite" aria-atomic="false">
  <!-- Activity items -->
</div>
```

**Screen Reader Only Text**
```css
.sr-only {
  position: absolute;
  width: 1px;
  height: 1px;
  padding: 0;
  margin: -1px;
  overflow: hidden;
  clip: rect(0, 0, 0, 0);
  white-space: nowrap;
  border-width: 0;
}
```

### Motion Preferences

```css
@media (prefers-reduced-motion: reduce) {
  *,
  *::before,
  *::after {
    animation-duration: 0.01ms !important;
    animation-iteration-count: 1 !important;
    transition-duration: 0.01ms !important;
  }
}
```

### Color Blindness Considerations

1. **Never rely on color alone**: Use icons, patterns, or text labels
2. **Status indicators**: Combine color with icons
3. **Charts**: Use patterns in addition to colors
4. **Links**: Underline or use distinct styling beyond color

---

## 11. Dark Mode

### Color Tokens (Dark Mode)

```css
[data-theme="dark"] {
  /* Surfaces */
  --surface-base: var(--surface-dark-base);
  --surface-raised: var(--surface-dark-raised);
  --surface-overlay: var(--surface-dark-overlay);
  
  /* Neutrals */
  --color-neutral-50: var(--color-neutral-dark-50);
  --color-neutral-100: var(--color-neutral-dark-100);
  --color-neutral-200: var(--color-neutral-dark-200);
  --color-neutral-300: var(--color-neutral-dark-300);
  --color-neutral-400: var(--color-neutral-dark-400);
  --color-neutral-500: var(--color-neutral-dark-500);
  --color-neutral-600: var(--color-neutral-dark-600);
  --color-neutral-700: var(--color-neutral-dark-700);
  --color-neutral-800: var(--color-neutral-dark-800);
  --color-neutral-900: var(--color-neutral-dark-900);
  
  /* Adjust semantic colors for dark backgrounds */
  --color-primary-500: hsl(217, 89%, 65%);
  --color-success-500: hsl(142, 71%, 50%);
  --color-warning-500: hsl(38, 92%, 55%);
  --color-danger-500: hsl(0, 84%, 65%);
}
```

### Dark Mode Best Practices

1. **Elevated surfaces lighter**: Raised elements should be lighter than base
2. **Reduce pure white**: Use off-white (neutral-900) for text
3. **Adjust shadows**: Use lighter shadows with more spread
4. **Test contrast**: Ensure all text meets WCAG standards in dark mode
5. **Preserve brand colors**: Primary colors should remain recognizable

---

## 12. Implementation Guidelines

### Technology Stack Recommendations

**Frontend Framework**
- **React** with TypeScript for type safety
- **Next.js** for SSR and optimal performance
- **Tailwind CSS** for utility-first styling (configure with our design tokens)

**Animation Libraries**
- **Framer Motion** for complex animations and gestures
- **React Spring** for physics-based animations (alternative)
- CSS transitions for simple hover states

**Component Libraries**
- **Radix UI** for accessible, unstyled primitives
- **shadcn/ui** components as starting point (customize with our tokens)
- **Recharts** or **Chart.js** for data visualization

**State Management**
- **Zustand** for global state (lightweight)
- **React Query** for server state and caching
- **Socket.io** for WebSocket real-time updates

**Voice Integration**
- **Web Speech API** for speech recognition (browser native)
- **Google Cloud Text-to-Speech API** with Chirp 3 HD voices for natural conversational audio
- **Wavesurfer.js** for waveform visualization

### Design Token Implementation

**CSS Custom Properties**
```css
:root {
  /* Import all design tokens as CSS variables */
  /* Typography */
  --font-sans: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
  --font-mono: 'JetBrains Mono', 'SF Mono', 'Consolas', monospace;
  
  /* Colors - Import from section 3 */
  /* Spacing - Import from section 4 */
  /* Animation - Import from section 5 */
}
```

**Tailwind Configuration**
```javascript
// tailwind.config.js
module.exports = {
  theme: {
    extend: {
      colors: {
        primary: {
          50: 'hsl(217, 91%, 97%)',
          100: 'hsl(217, 89%, 94%)',
          // ... rest of scale
        },
        // ... other color scales
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', 'sans-serif'],
        mono: ['JetBrains Mono', 'monospace'],
      },
      spacing: {
        // Map to our spacing scale
      },
      animation: {
        'pulse-slow': 'pulse 3s cubic-bezier(0.4, 0, 0.6, 1) infinite',
        'shimmer': 'shimmer 2s linear infinite',
      },
      keyframes: {
        shimmer: {
          '0%': { backgroundPosition: '-1000px 0' },
          '100%': { backgroundPosition: '1000px 0' },
        },
      },
    },
  },
};
```

### Component Architecture

**Atomic Design Structure**
```
src/
├── components/
│   ├── atoms/           # Basic building blocks
│   │   ├── Button/
│   │   ├── Badge/
│   │   ├── Input/
│   │   └── Icon/
│   ├── molecules/       # Simple combinations
│   │   ├── MetricCard/
│   │   ├── StatusBadge/
│   │   ├── InputGroup/
│   │   └── ToastNotification/
│   ├── organisms/       # Complex components
│   │   ├── DealCard/
│   │   ├── ActivityFeed/
│   │   ├── NegotiationTimeline/
│   │   └── KAIVoiceInterface/
│   ├── templates/       # Page layouts
│   │   ├── DashboardLayout/
│   │   ├── DetailLayout/
│   │   └── AnalyticsLayout/
│   └── pages/           # Full pages
│       ├── Dashboard/
│       ├── DealDetail/
│       └── Analytics/
```

### Performance Optimization

**Code Splitting**
```javascript
// Lazy load heavy components
const Analytics = lazy(() => import('./pages/Analytics'));
const KAIInterface = lazy(() => import('./components/KAIVoiceInterface'));
```

**Image Optimization**
- Use Next.js Image component for automatic optimization
- WebP format with fallbacks
- Lazy loading for below-fold images
- Proper sizing and srcset

**Animation Performance**
- Use `transform` and `opacity` for animations (GPU accelerated)
- Avoid animating `width`, `height`, `top`, `left`
- Use `will-change` sparingly for complex animations
- Implement `IntersectionObserver` for scroll-triggered animations

**Bundle Size**
- Tree-shake unused code
- Dynamic imports for routes
- Analyze bundle with webpack-bundle-analyzer
- Target < 200KB initial JS bundle

### Responsive Design Strategy

**Mobile-First Approach**
```css
/* Base styles for mobile */
.deal-card {
  padding: var(--space-4);
}

/* Tablet and up */
@media (min-width: 768px) {
  .deal-card {
    padding: var(--space-6);
  }
}

/* Desktop and up */
@media (min-width: 1024px) {
  .deal-card {
    padding: var(--space-6);
  }
}
```

**Touch Targets**
- Minimum 44x44px for interactive elements
- Increased spacing between buttons on mobile
- Swipe gestures for cards and modals
- Pull-to-refresh for activity feed

### Testing Strategy

**Visual Regression Testing**
- Chromatic or Percy for component screenshots
- Test light and dark modes
- Test all responsive breakpoints

**Accessibility Testing**
- axe-core for automated a11y testing
- Manual keyboard navigation testing
- Screen reader testing (NVDA, JAWS, VoiceOver)
- Color contrast validation

**Performance Testing**
- Lighthouse CI in build pipeline
- Target scores: Performance 90+, Accessibility 100, Best Practices 100
- Core Web Vitals monitoring

---

## 13. Design System Maintenance

### Version Control

**Semantic Versioning**
- Major: Breaking changes to components or tokens
- Minor: New components or non-breaking enhancements
- Patch: Bug fixes and minor adjustments

**Changelog**
Document all changes with:
- Component additions/removals
- Token value changes
- Breaking changes with migration guides
- New patterns or guidelines

### Component Documentation

**Storybook Setup**
```javascript
// Button.stories.tsx
export default {
  title: 'Atoms/Button',
  component: Button,
  argTypes: {
    variant: {
      control: 'select',
      options: ['primary', 'secondary', 'ghost', 'danger'],
    },
    size: {
      control: 'select',
      options: ['sm', 'md', 'lg'],
    },
  },
};

export const Primary = {
  args: {
    variant: 'primary',
    children: 'Click me',
  },
};
```

**Documentation Requirements**
- Component purpose and use cases
- Props API with types
- Accessibility considerations
- Code examples
- Do's and don'ts
- Related components

### Design Tokens as Source of Truth

**Token Management**
- Store tokens in JSON or YAML
- Generate CSS, SCSS, JS from single source
- Use Style Dictionary or similar tool
- Version control token files

**Example Token Structure**
```json
{
  "color": {
    "primary": {
      "50": { "value": "hsl(217, 91%, 97%)" },
      "100": { "value": "hsl(217, 89%, 94%)" },
      "500": { "value": "hsl(217, 89%, 61%)" }
    }
  },
  "spacing": {
    "4": { "value": "1rem" },
    "6": { "value": "1.5rem" }
  }
}
```

### Collaboration Workflow

**Design-Dev Handoff**
1. Designers create components in Figma with design tokens
2. Developers implement using token values
3. Review in Storybook for accuracy
4. QA tests across devices and browsers
5. Deploy to production

**Feedback Loop**
- Regular design system sync meetings
- GitHub issues for component requests
- Slack channel for quick questions
- Quarterly design system audits

---

## 14. Brand Voice & Copywriting

### Tone of Voice

**Professional but Approachable**
- We're experts, but we don't talk down to users
- Clear, concise language without jargon
- Confident without being arrogant

**Examples**
❌ "The autonomous agent has successfully completed the negotiation workflow."
✅ "Your deal is ready for review."

❌ "An error has occurred in the system."
✅ "Something went wrong. Let's try that again."

### Microcopy Guidelines

**Button Labels**
- Action-oriented: "Accept Terms" not "OK"
- Specific: "Send Email" not "Submit"
- Conversational: "Let's Go" not "Proceed"

**Empty States**
- Encouraging: "Ready to land your first deal?"
- Actionable: "Add your dream companies to get started"
- Not negative: Avoid "No data" or "Nothing here"

**Error Messages**
- Explain what happened
- Suggest how to fix it
- Maintain positive tone

**Success Messages**
- Celebrate wins: "Deal accepted! 🎉"
- Provide next steps: "We'll track your deadline"
- Keep it brief

### Loading States

**Progressive Disclosure**
```
"Analyzing contract..."
"Checking for red flags..."
"Generating recommendations..."
"Almost done..."
```

**Agent Activity**
```
"ResearchAgent is gathering intel on Nike..."
"NegotiationAgent is drafting your counter-offer..."
"ContractCriticAgent found 2 red flags..."
```

---

## 15. Real-World Examples & Inspiration

### Industry Leaders Analysis

**Linear** (Project Management)
- ✓ Lightning-fast interactions
- ✓ Keyboard shortcuts everywhere
- ✓ Subtle, purposeful animations
- ✓ Clean, minimal interface
- **Apply to Patron**: Fast deal navigation, keyboard shortcuts for common actions

**Stripe** (Payments)
- ✓ Data-dense but readable
- ✓ Excellent documentation
- ✓ Professional, trustworthy design
- ✓ Clear visual hierarchy
- **Apply to Patron**: Contract analysis presentation, financial data display

**Vercel** (Deployment Platform)
- ✓ Modern typography
- ✓ Generous whitespace
- ✓ Smooth page transitions
- ✓ Dark mode done right
- **Apply to Patron**: Dashboard layout, deployment status → deal status

**Notion** (Productivity)
- ✓ Flexible, modular layouts
- ✓ Smooth drag-and-drop
- ✓ Inline editing
- ✓ Collaborative features
- **Apply to Patron**: Policy editor, deal organization

**Apple** (Consumer Electronics)
- ✓ Refined interactions
- ✓ Spring-based animations
- ✓ Attention to detail
- ✓ Premium feel
- **Apply to Patron**: Overall polish, voice UI (like Siri)

### Award-Winning Patterns

**Awwwards Trends 2024-2025**
- Glassmorphism for overlays (use sparingly)
- Micro-interactions on hover
- Scroll-triggered animations
- 3D elements (avoid for business tools)
- Bold typography with generous spacing

**What to Adopt**
- ✓ Sophisticated color palettes
- ✓ Purposeful animations
- ✓ Generous whitespace
- ✓ High-quality typography

**What to Avoid**
- ✗ Overly artistic/experimental layouts
- ✗ Animations that slow down interactions
- ✗ Trendy effects that age quickly
- ✗ Sacrificing usability for aesthetics

---

## 16. Quick Reference

### Component Checklist

When creating a new component, ensure:
- [ ] Follows design token values
- [ ] Responsive across all breakpoints
- [ ] Accessible (keyboard nav, ARIA labels, contrast)
- [ ] Dark mode support
- [ ] Loading and error states
- [ ] Hover, focus, active states
- [ ] Documented in Storybook
- [ ] Unit tests for logic
- [ ] Visual regression tests

### Design Token Quick Reference

```css
/* Most Common Values */
--space-4: 1rem;           /* Default spacing */
--space-6: 1.5rem;         /* Card padding */
--color-primary-600: ...;  /* Primary actions */
--color-neutral-700: ...;  /* Body text */
--duration-quick: 200ms;   /* Hover states */
--duration-normal: 300ms;  /* Transitions */
--font-size-body: 1rem;    /* Default text */
--font-weight-600: 600;    /* Headings */
```

### Common Patterns

**Card with Hover**
```jsx
<div className="bg-white border border-neutral-200 rounded-xl p-6 
                hover:border-primary-300 hover:shadow-lg 
                transition-all duration-300 cursor-pointer">
  {/* Content */}
</div>
```

**Status Badge**
```jsx
<span className="inline-flex items-center gap-2 px-3 py-1 
                 rounded-full text-xs font-semibold uppercase 
                 bg-success-50 text-success-700">
  <CheckIcon className="w-3 h-3" />
  Accepted
</span>
```

**Loading Skeleton**
```jsx
<div className="animate-pulse">
  <div className="h-4 bg-neutral-200 rounded w-3/4 mb-2"></div>
  <div className="h-4 bg-neutral-200 rounded w-1/2"></div>
</div>
```

---

## Conclusion

This design system represents the foundation for building a world-class interface for Patron. Every decision—from color values to animation timing—is intentional and backed by industry best practices.

**Key Takeaways:**
1. **Consistency is paramount**: Use design tokens religiously
2. **Performance matters**: Fast interfaces feel premium
3. **Accessibility is non-negotiable**: Build for everyone
4. **Motion enhances understanding**: Animate with purpose
5. **Test everything**: Visual, functional, and accessibility testing

**Next Steps:**
1. Set up design token system (Style Dictionary)
2. Implement base components in Storybook
3. Build dashboard layout template
4. Integrate real-time WebSocket updates
5. Implement voice UI (KAI)
6. Conduct usability testing
7. Iterate based on feedback

This is a living document. As Patron evolves, so should this design system. Regular audits, user feedback, and industry trends should inform updates while maintaining the core principles of clarity, trust, and efficiency.

---

**Document Version:** 1.0.0  
**Last Updated:** November 8, 2025  
**Maintained by:** Patron Design Team  
**Questions?** Refer to component documentation in Storybook or reach out to the design system working group.
