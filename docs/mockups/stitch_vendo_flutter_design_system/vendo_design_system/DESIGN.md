---
name: Vendo Design System
colors:
  surface: '#faf9f9'
  surface-dim: '#dadada'
  surface-bright: '#faf9f9'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#f4f3f3'
  surface-container: '#efeeed'
  surface-container-high: '#e9e8e8'
  surface-container-highest: '#e3e2e2'
  on-surface: '#1a1c1c'
  on-surface-variant: '#454652'
  inverse-surface: '#2f3131'
  inverse-on-surface: '#f1f0f0'
  outline: '#757684'
  outline-variant: '#c5c5d4'
  surface-tint: '#4355b9'
  primary: '#24389c'
  on-primary: '#ffffff'
  primary-container: '#3f51b5'
  on-primary-container: '#cacfff'
  inverse-primary: '#bac3ff'
  secondary: '#006a60'
  on-secondary: '#ffffff'
  secondary-container: '#85f6e5'
  on-secondary-container: '#007166'
  tertiary: '#574000'
  on-tertiary: '#ffffff'
  tertiary-container: '#745600'
  on-tertiary-container: '#ffcc55'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#dee0ff'
  primary-fixed-dim: '#bac3ff'
  on-primary-fixed: '#00105c'
  on-primary-fixed-variant: '#293ca0'
  secondary-fixed: '#85f6e5'
  secondary-fixed-dim: '#67d9c9'
  on-secondary-fixed: '#00201c'
  on-secondary-fixed-variant: '#005048'
  tertiary-fixed: '#ffdf9e'
  tertiary-fixed-dim: '#fabd00'
  on-tertiary-fixed: '#261a00'
  on-tertiary-fixed-variant: '#5b4300'
  background: '#faf9f9'
  on-background: '#1a1c1c'
  surface-variant: '#e3e2e2'
typography:
  display-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 40px
  headline-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: '700'
    lineHeight: 32px
  headline-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  title-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 18px
    fontWeight: '600'
    lineHeight: 24px
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '500'
    lineHeight: 16px
    letterSpacing: 0.5px
  caption:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '400'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  margin-mobile: 16px
  gutter-mobile: 12px
  stack-sm: 8px
  stack-md: 16px
  stack-lg: 24px
---

## Brand & Style
The design system is a modern, mobile-first e-commerce framework heavily influenced by Material 3 principles. It targets a broad consumer demographic seeking a reliable, structured, and efficient shopping experience. 

The aesthetic is **Corporate / Modern**, emphasizing clarity and trust through a disciplined grid, logical information hierarchy, and high-quality iconography. The emotional response is one of organized abundance—where the interface recedes to let product imagery lead, while maintaining a firm sense of reliability through consistent elevation and tactile feedback.

## Colors
The palette utilizes a core Indigo primary for brand actions and a Teal secondary for accents and positive reinforcement. 

- **Primary Indigo:** Used for the most critical actions, active states, and brand-identifying elements.
- **Secondary Teal:** Applied to highlights, success states, and secondary interactive elements like filter chips.
- **Neutral System:** A comprehensive grayscale ensures depth and legibility. In dark mode, surfaces are elevated with subtle lighter greys to maintain Material 3's depth logic without relying solely on shadows.
- **Contextual Colors:** Use Amber (#FFF3E0) for system-level warnings like offline connectivity banners to ensure high visibility without signaling a critical error.

## Typography
This design system uses **Plus Jakarta Sans** for its approachable yet professional geometric structure. 

- **Headlines:** Set in Bold or SemiBold to create a clear "scan-line" for users browsing products.
- **Body:** Standardized at 16px for primary descriptions to ensure high legibility on mobile devices.
- **Captions:** Rendered in a neutral gray to differentiate metadata (like SKU or timestamps) from primary content.
- **Letter Spacing:** Small uppercase labels use slight tracking (0.5px) to improve readability at small scales.

## Layout & Spacing
The layout follows a fluid 4-column grid for mobile, transitioning to 8 columns for tablets. 

- **Safe Areas:** A minimum 16px horizontal margin is maintained globally.
- **Vertical Rhythm:** Elements are stacked using an 8px base unit. 
- **Product Grids:** Typically use a 2-column layout with 12px gutters to maximize image visibility while showing multiple options per viewport.
- **Touch Targets:** All interactive elements maintain a minimum 48x48px hit area, even if the visual representation is smaller.

## Elevation & Depth
Depth is communicated through Tonal Layers and subtle shadows, following the Material 3 "Surface Container" model.

- **Level 0 (Background):** #FAFAFA. Used for the main canvas.
- **Level 1 (Cards/Surfaces):** White with a 1px soft border or a 2dp shadow (Blur 4px, Y 2px, 5% opacity).
- **Sticky Elements:** App Bars and Bottom Navigation bars use a slight tonal tint or backdrop blur to indicate they sit above the scrollable content.
- **Modal Sheets:** High elevation (16dp shadow) with a dimming backdrop overlay to focus user attention.

## Shapes
The design system employs a varied corner radius strategy to distinguish between different component types:

- **Interactive Components:** Buttons and Input fields use a **12px** radius, providing a friendly but structured feel.
- **Containers:** Product cards use a tighter **8px** radius to maximize the internal area for product photography.
- **Promotional Elements:** Large banners and top-level containers use a **16px** radius to draw the eye and feel more "organic."

## Components

### Buttons
- **Primary:** 48px height, solid Indigo fill, 12px radius. Text is Bold 16px white, centered.
- **Secondary:** 48px height, 1.5px Indigo border, transparent fill.
- **Quantity Stepper:** A compact horizontal arrangement with a central number and Indigo +/- icons on either side.

### Product Cards
- **Structure:** 1:1 Aspect ratio for images. 
- **Details:** 2-line title limit (truncate with ellipsis), Bold price in primary color, and a small rating row (Star icon + value).
- **Wishlist:** Floating heart icon in the top right corner with a white circular background blur.

### Inputs & Selection
- **Input Fields:** 12px-16px radius, #E0E0E0 border in light mode. Active state uses a 2px Indigo border.
- **Filter Chips:** 32px height, Teal background for active states, light gray for inactive.
- **Status Badges:** Rounded pills with low-saturation backgrounds (e.g., light green for "Delivered", light blue for "Shipped").

### Navigation & Shells
- **Bottom Navigation:** 5-tab fixed bar. Icons use Indigo for the active state. The "Cart" icon includes a red #F44336 badge with white text.
- **App Bar:** Centered or left-aligned title, minimal icons. 
- **Offline Banner:** Slim, full-width Amber banner (#FFF3E0) appearing directly below the App Bar when connectivity is lost.
- **Snackbars:** Dark background with Indigo action text, appearing at the bottom of the screen but above the Bottom Navigation.