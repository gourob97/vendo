# Vendo — UI Specs

> **Purpose:** Screen layouts, components, and AI mockup prompts.  
> **Companion docs:** [FEATURE_BREAKDOWN.md](./FEATURE_BREAKDOWN.md) (user stories & AC) · [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) (build phases)

---

## Global AI Prompt Prefix

Use this when generating any screen mockup:

> Mobile e-commerce app **Vendo**. Flutter / Material 3 style. Brand color: **indigo/teal**. Light mode unless noted. iPhone 14 frame. Production-quality, clean, modern — not cartoon. Generous whitespace, 12px rounded inputs, 48px primary buttons.

---

## Table of Contents

1. [Authentication](#1-authentication)
2. [Home](#2-home)
3. [Product Browsing](#3-product-browsing)
4. [Product Detail](#4-product-detail)
5. [Search & Basic Filters](#5-search--basic-filters)
6. [Cart](#6-cart)
7. [Checkout](#7-checkout)
8. [Orders](#8-orders)
9. [Profile](#9-profile)
10. [Wishlist](#10-wishlist)
11. [Advanced Filters](#11-advanced-filters)
12. [Notifications (FCM)](#12-notifications-fcm)
13. [Offline Cart](#13-offline-cart)
14. [Product Reviews (Read-Only)](#14-product-reviews-read-only)
15. [Settings](#15-settings)
16. [Shared UI Components](#16-shared-ui-components)
17. [Navigation Shell](#17-navigation-shell)
18. [Screen & Route Index](#screen--route-index)

---


## 1. Authentication

<a id="1-1-email-password-sign-up"></a>
### 1.1 Email/Password Sign-Up


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Mobile sign-up screen, iOS/Android style. Clean white background with subtle brand accent color (teal or indigo). Top: app logo centered, app name "Vendo" below in bold sans-serif. Form fields stacked vertically with rounded corners (12px radius): Full Name, Email, Password (with show/hide toggle icon), Confirm Password. Primary CTA button full-width at bottom: "Create Account" in brand color. Below button: text link "Already have an account? Sign In". Minimal flat design, generous padding, no clutter. Status bar visible. Soft shadow on input fields when focused.

---

<a id="1-2-email-password-sign-in"></a>
### 1.2 Email/Password Sign-In


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Mobile login screen. Logo at top third of screen. Headline: "Welcome back". Two input fields: Email, Password with eye icon toggle. "Forgot password?" right-aligned link below password field. Full-width primary button: "Sign In". Divider line with "or" text in center. Outlined button below: "Continue with Google" with Google G icon. Bottom text link: "Don't have an account? Sign Up". Modern e-commerce aesthetic, light mode, professional and trustworthy feel.

---

<a id="1-3-google-sign-in"></a>
### 1.3 Google Sign-In


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Same login screen as 1.2, highlighting the Google sign-in button. White outlined button, centered Google multicolor G logo on left, text "Continue with Google". Button height 48px, subtle border #E0E0E0. Show finger tap state or hover. Clean spacing between email form and social login section.

---

<a id="1-4-password-reset"></a>
### 1.4 Password Reset


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Mobile forgot-password screen. Back arrow top-left. Illustration or icon: envelope with lock, soft pastel accent. Headline: "Reset your password". Subtext: "Enter your email and we'll send you a reset link." Single email input field. Primary button: "Send Reset Link". Secondary text link: "Back to Sign In". Calm, reassuring tone. Plenty of whitespace. Success state variant: green checkmark icon, "Check your inbox" headline, subtext showing masked email.

---

<a id="1-5-session-management-auth-guard"></a>
### 1.5 Session Management & Auth Guard


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Splash screen. Full-screen brand color gradient (deep indigo to teal). Centered white app logo mark and "Vendo" wordmark. Small loading spinner below logo. No buttons. Minimal, premium startup feel. Duration ~1–2 seconds before transition.

---

<a id="1-6-sign-out"></a>
### 1.6 Sign Out


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Shown as action on Profile and Settings screens. Red text button or list tile: icon (logout arrow) + label "Sign Out". Confirmation dialog overlay: white card, rounded corners, title "Sign out?", message "You'll need to sign in again to access your orders.", two buttons — "Cancel" (text) and "Sign Out" (red filled). Dimmed background behind dialog.

---

## 2. Home

<a id="2-1-featured-products"></a>
### 2.1 Featured Products


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

E-commerce home screen, top section below search bar. Section header row: "Featured" bold left, "See all" link right. Horizontal carousel of product cards (3 partially visible). Each card: square product image, product name 2 lines max, price bold, optional small star rating. Cards have 8px rounded corners, light shadow. White background. Modern minimal style like Shopify mobile app.

---

<a id="2-2-category-shortcuts"></a>
### 2.2 Category Shortcuts


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Home screen section titled "Shop by Category". 2-column or 3-column grid of circular or rounded-square category tiles. Each tile: category photo (electronics, fashion, home), label below in small caps. Consistent tile size. Light gray page background, white cards. Clean spacing 12px gutter.

---

<a id="2-3-promotional-banners"></a>
### 2.3 Promotional Banners


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Full-width banner carousel below app header on home screen. Rounded rectangle banners (16px radius), height ~160px. Example banners: "Summer Sale 30% Off" with lifestyle product photo, bold white text overlay on gradient. Pagination dots centered below carousel (3 dots, active dot wider). High-quality photography, promotional e-commerce style.

---

<a id="2-4-pull-to-refresh"></a>
### 2.4 Pull-to-Refresh


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Home screen mid-pull state: content slightly pulled down, circular refresh indicator at top below status bar. Native iOS/Android pull-to-refresh style. Same home layout as 2.1–2.3 but with refresh spinner visible.

---

## 3. Product Browsing

<a id="3-1-category-list"></a>
### 3.1 Category List


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Dedicated categories screen. App bar: back arrow, title "Categories". Vertical list of category rows. Each row: 56px thumbnail left, category name bold, item count subtitle gray, chevron right. Dividers between rows. White background, clean list UI like Apple Store categories.

---

<a id="3-2-product-grid-by-category"></a>
### 3.2 Product Grid by Category


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product listing screen. App bar: back arrow, category name "Electronics", filter/sort icon right. 2-column grid of product cards below. Each card: image top (1:1 aspect), product name, price bold, small star rating + review count. Cards white, 8px radius, subtle shadow. Bottom of screen: loading skeleton or spinner for pagination.

---

<a id="3-3-product-card-reusable"></a>
### 3.3 Product Card (Reusable)


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Isolated product card component on neutral background. Square product image, rounded top corners. Below: product title "Wireless Headphones" two lines, price "$79.99" bold, struck-through compare price "$99.99" gray, 4.5 star row with "(120)". Optional "NEW" badge top-left on image. E-commerce card, Shopee/Amazon-inspired but cleaner.

---

<a id="3-4-pagination-infinite-scroll"></a>
### 3.4 Pagination / Infinite Scroll


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product grid screen scrolled to bottom. Last row of product cards visible. Below grid: centered small circular progress indicator and text "Loading more..." in gray. Partial next row faded in skeleton shimmer placeholders.

---

<a id="3-5-empty-state-no-products"></a>
### 3.5 Empty State — No Products


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Centered empty state on white screen. Simple line illustration: empty box or shopping bag. Headline: "No products here yet". Subtext: "Check back soon or explore other categories." Outlined button: "Browse Categories". Soft gray illustration, friendly tone.

---

<a id="3-6-basic-sort"></a>
### 3.6 Basic Sort


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Bottom sheet overlay on product list. White rounded-top sheet, drag handle at top. Title "Sort by". Radio list options: "Newest", "Price: Low to High", "Price: High to Low". Selected option has filled radio + brand color accent. Dimmed product grid visible behind sheet.

---

## 4. Product Detail

<a id="4-1-image-carousel"></a>
### 4.1 Image Carousel


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product detail screen top half. Full-width image carousel, white background. Large product photo (sneakers on white). Dot indicators centered below image (4 dots). App bar transparent over image: back arrow left, share icon and heart/wishlist icon right. Pinch-to-zoom hint optional. High-res product photography style.

---

<a id="4-2-product-info"></a>
### 4.2 Product Info


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product detail lower section. Product name large bold "Classic Leather Sneakers". Price row: "$89.99" large bold, "$120.00" strikethrough gray, red badge "-25%". Star rating 4.7 (89 reviews) as tappable row. Description section collapsible: gray paragraph text, "Read more" link. Clean typography, 16px body text, generous line height.

---

<a id="4-3-variant-selection"></a>
### 4.3 Variant Selection


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Variant picker section on product detail. Label "Color" with chips: Black (selected, filled brand color), White (outlined), Navy (outlined, crossed out if OOS). Label "Size" with chips: 7, 8, 9, 10, 11 — selected chip filled. Disabled chip gray with diagonal line. Spacing 8px between chips. Pill-shaped buttons.

---

<a id="4-4-stock-indicator"></a>
### 4.4 Stock Indicator


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Small status row below variants. Green dot + "In Stock" text, or orange "Only 3 left", or red "Out of Stock". Text 13px, semibold. Muted colors, not alarming unless OOS.

---

<a id="4-5-add-to-cart"></a>
### 4.5 Add to Cart


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Sticky bottom bar on product detail. White bar with top shadow. Left: quantity stepper (− 1 +). Right: full-width primary button "Add to Cart" with cart icon. Button brand color, 48px height. Success SnackBar variant: brand indigo bar, check icon, "Added to cart" with "View Cart" action.

---

<a id="4-6-quantity-selector"></a>
### 4.6 Quantity Selector


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Horizontal quantity stepper component. Rounded rectangle border. Minus button left, number center "2", plus button right. Icons 20px. Disabled minus when qty=1. Compact, 40px height, neutral border #E0E0E0.

---

## 5. Search & Basic Filters

<a id="5-1-text-search"></a>
### 5.1 Text Search


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Search screen. Top: search bar full-width, magnifying glass icon left, "Search products..." placeholder, clear X when typing. Below: results grid identical to product listing OR empty state. Keyboard visible. iOS-style rounded search field in gray #F5F5F5 background.

---

<a id="5-2-filter-by-category"></a>
### 5.2 Filter by Category


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Filter bar below search on results screen. Horizontal scroll chips: "All" (selected), "Electronics", "Fashion", "Home", "Sports". Selected chip filled brand color white text; unselected outlined gray. Compact 32px height chips.

---

<a id="5-3-filter-by-price-range"></a>
### 5.3 Filter by Price Range


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Filter bottom sheet section. Label "Price Range". Dual-handle range slider on track $0 to $500. Below slider: two input boxes "Min $25" and "Max $200". Brand color on active slider range. Clean form layout.

---

<a id="5-4-clear-filters"></a>
### 5.4 Clear Filters


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Filter sheet top-right text button "Clear all" in brand color. Active filter chips on results screen each with X icon to remove individually. "Clear all" link when 2+ chips active.

---

<a id="5-5-no-results-state"></a>
### 5.5 No Results State


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Search results empty state. Centered magnifying glass illustration with question mark. Headline: "No results found". Subtext: "Try different keywords or remove filters." Button: "Clear Filters". Light gray tones.

---

## 6. Cart

<a id="6-1-view-cart-items"></a>
### 6.1 View Cart Items


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Cart screen. App bar: "My Cart (3)". Scrollable list of cart line items. Each row: 72px product thumbnail left, name + variant "Size M · Black" center, price right, quantity stepper below. Divider between items. White cards on light gray #FAFAFA background.

---

<a id="6-2-update-quantity"></a>
### 6.2 Update Quantity


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Cart line item with quantity stepper inline. Show updated line price animating or bold. Error toast if max stock reached: "Only 5 available".

---

<a id="6-3-remove-item"></a>
### 6.3 Remove Item


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Cart item swiped left revealing red "Delete" button (iOS style). Alternative: trash icon top-right of line item. Undo SnackBar optional: "Item removed · Undo".

---

<a id="6-4-cart-summary"></a>
### 6.4 Cart Summary


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Sticky bottom summary card on cart screen. Row "Subtotal (3 items)" left, "$249.97" bold right. Below: full-width primary button "Proceed to Checkout". White card, top shadow, safe area padding.

---

<a id="6-5-empty-cart-state"></a>
### 6.5 Empty Cart State


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Empty cart screen. Centered shopping cart illustration, empty. Headline: "Your cart is empty". Subtext: "Looks like you haven't added anything yet." Primary button: "Start Shopping". Minimal, friendly.

---

<a id="6-6-cart-badge"></a>
### 6.6 Cart Badge


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Bottom navigation bar, cart tab icon (shopping bag) with red circular badge "3" top-right of icon. Badge 18px, white text, bold. Bottom nav 5 tabs: Home, Categories, Cart (badge), Orders, Profile. Active tab brand color, inactive gray.

---

<a id="6-7-proceed-to-checkout"></a>
### 6.7 Proceed to Checkout


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Same as 6.4 sticky bottom. Primary CTA "Proceed to Checkout" enabled state — brand color filled, white text, 48px height. Disabled state: gray background, reduced opacity.

---

## 7. Checkout

<a id="7-1-address-selection"></a>
### 7.1 Address Selection


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Checkout step 1 screen. Progress stepper top: "Address → Review → Payment" (step 1 active). List of address cards with radio button. Selected card: brand color border. Card shows name, full address, phone. "Default" badge on default address. Text button "+ Add new address" at bottom. Continue button fixed bottom.

---

<a id="7-2-add-edit-address"></a>
### 7.2 Add / Edit Address


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Address form screen. App bar: "Add Address" or "Edit Address". Form fields stacked: Label (Home/Work chips), Street Address, Apt/Suite optional, City, State dropdown, Postal Code, Country dropdown. Toggle "Set as default". Save button bottom full-width. Clean form design, labels above fields.

---

<a id="7-3-order-review"></a>
### 7.3 Order Review


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Checkout step 2. Section "Delivery Address" with edit link. Section "Order Items" — compact list: thumbnail, name, qty × price. Section "Payment Summary": Subtotal, Shipping $5.00, Tax, divider, Total bold large. Continue button "Continue to Payment".

---

<a id="7-4-mock-payment"></a>
### 7.4 Mock Payment


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Checkout step 3 payment screen. Mock payment UI: card illustration grayed out, text "Demo Payment — no real charges". Single primary button "Pay $254.97". Optional fake card fields disabled with overlay "Demo mode". Loading state: button shows spinner "Processing...". Professional checkout feel like Stripe but simplified.

---

<a id="7-5-create-order"></a>
### 7.5 Create Order


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Transient loading overlay during order creation. Full-screen semi-transparent white, centered card with spinner and "Placing your order...". No user interaction. Followed by success screen (7.6).

---

<a id="7-6-order-confirmation"></a>
### 7.6 Order Confirmation


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Success screen. Large green checkmark circle animation. Headline: "Order Confirmed!" Subtext: "Order #ORD-20260702-0042". Small order summary card. Two buttons: primary "View Order", secondary outlined "Continue Shopping". Celebratory but clean, confetti subtle optional.

---

<a id="7-7-checkout-error-handling"></a>
### 7.7 Checkout Error Handling


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Error dialog on checkout. Red alert icon. Title: "Payment failed". Message: "Something went wrong. Your cart is saved — please try again." Buttons: "Try Again" primary, "Back to Cart" text. Alternative: inline error banner above pay button in red #D32F2F.

---

<a id="7-8-online-only-guard"></a>
### 7.8 Online-Only Guard


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Checkout payment screen with offline banner top: orange bar, wifi-off icon, "You're offline. Connect to complete your order." Pay button grayed disabled. Consistent with offline indicator (section 13).

---

## 8. Orders

<a id="8-1-order-history"></a>
### 8.1 Order History


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Orders tab screen. App bar "My Orders". List of order cards. Each card: order # left, date gray, status badge right (color-coded: blue Placed, purple Shipped, green Delivered), product thumbnails row (max 3 + "+2"), total "$254.97" bold bottom. Tap opens detail. Pull-to-refresh.

---

<a id="8-2-order-detail"></a>
### 8.2 Order Detail


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Order detail screen. App bar: "Order Details". Status timeline at top (see 8.4). Sections: Items list, Shipping Address, Payment Summary (subtotal, shipping, tax, total). Order date and order number in header. Scrollable white background.

---

<a id="8-3-real-time-order-status"></a>
### 8.3 Real-Time Order Status


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Order detail with live status. Status badge pulsing subtly on update optional. Small text "Updated just now" below timeline in gray italic. Same screen as 8.2 with active step highlighted in brand color.

---

<a id="8-4-status-timeline-ui"></a>
### 8.4 Status Timeline UI


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Vertical or horizontal stepper component. Four steps with icons: clipboard (Placed), checkmark (Confirmed), truck (Shipped), package (Delivered). Completed steps: green check, solid line connector. Current step: brand color ring pulse. Upcoming: gray outline. Labels under each icon. Clean logistics tracker style like FedEx app.

---

<a id="8-5-empty-orders-state"></a>
### 8.5 Empty Orders State


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Empty orders screen. Package box illustration. "No orders yet". "When you place an order, it will appear here." Button "Start Shopping".

---

<a id="8-6-pull-to-refresh-orders"></a>
### 8.6 Pull-to-Refresh — Orders


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Orders list mid-pull with refresh spinner. Same card layout as 8.1.

---

## 9. Profile

<a id="9-1-view-profile"></a>
### 9.1 View Profile


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Profile tab screen. Top section: large circular avatar 80px, display name bold, email gray below. Below: grouped list tiles with icons — My Orders, Wishlist, Addresses, Settings. Chevron right each row. iOS Settings-style grouped cards on gray background.

---

<a id="9-2-edit-profile"></a>
### 9.2 Edit Profile


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Edit profile screen. Avatar with camera overlay icon to change photo. Single text field "Display Name" pre-filled. Save button top-right or bottom full-width. Minimal form, white background.

---

<a id="9-3-avatar-upload"></a>
### 9.3 Avatar Upload


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Avatar picker flow. Circular avatar with + badge. Bottom sheet: "Take Photo", "Choose from Gallery", "Cancel". Upload state: circular progress ring around avatar. Default avatar: colored circle with initials "JD".

---

<a id="9-4-manage-addresses"></a>
### 9.4 Manage Addresses


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Addresses screen. List of address cards similar to checkout. Swipe delete. Default badge. FAB or top button "+ Add Address". Empty state if none saved.

---

<a id="9-5-profile-navigation-hub"></a>
### 9.5 Profile Navigation Hub


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Same as 9.1 profile list. Icons: receipt (Orders), heart (Wishlist), location pin (Addresses), gear (Settings). Consistent list tile height 56px.

---

## 10. Wishlist

<a id="10-1-add-to-wishlist"></a>
### 10.1 Add to Wishlist


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product detail app bar heart icon. Outline heart unselected, filled red heart selected. Tap animation scale. SnackBar "Added to wishlist" brief.

---

<a id="10-2-remove-from-wishlist"></a>
### 10.2 Remove from Wishlist


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Wishlist screen item with filled heart or swipe delete. Undo SnackBar optional.

---

<a id="10-3-wishlist-screen"></a>
### 10.3 Wishlist Screen


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Wishlist screen. App bar "Wishlist". 2-column product grid same as catalog. Heart icon filled on each card. Empty state if no items.

---

<a id="10-4-wishlist-indicator"></a>
### 10.4 Wishlist Indicator


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product detail with filled red heart in app bar indicating saved state. Consistent with 10.1.

---

<a id="10-5-move-to-cart"></a>
### 10.5 Move to Cart


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Wishlist card with small "Add to Cart" button below price. Or bag icon button overlay on card bottom-right. Compact secondary button style.

---

<a id="10-6-empty-wishlist-state"></a>
### 10.6 Empty Wishlist State


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Empty wishlist. Heart outline illustration. "Your wishlist is empty". "Tap the heart on products you love." Button "Explore Products".

---

## 11. Advanced Filters

<a id="11-1-multi-select-tags"></a>
### 11.1 Multi-Select Tags


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Filter sheet section "Tags". Checkbox chips: Sale, New, Trending, Eco-friendly. Multi-select, checked chips filled. Below price range section in same sheet.

---

<a id="11-2-in-stock-only"></a>
### 11.2 In-Stock Only


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Filter sheet toggle row: "In stock only" label left, iOS-style switch right. Switch on = brand color.

---

<a id="11-3-combined-filters"></a>
### 11.3 Combined Filters


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Full filter bottom sheet combining all sections: Category dropdown, Price slider, Tags chips, In-stock toggle. Bottom bar: "Reset" text left, "Apply Filters" primary button right. Shows "24 products" count on apply button.

---

<a id="11-4-active-filter-chips"></a>
### 11.4 Active Filter Chips


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Horizontal scroll row above product grid. Chips: "Electronics ×", "$25–$200 ×", "Sale ×". Gray filled chips, X icon right. "Clear all" link at end.

---

## 12. Notifications (FCM)

<a id="12-1-fcm-token-registration"></a>
### 12.1 FCM Token Registration


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

No dedicated screen — system permission dialog (see 12.6). Optional onboarding card on home first visit: bell icon, "Stay updated on your orders", "Enable Notifications" button, "Not now" link. Card white, subtle shadow.

---

<a id="12-2-token-refresh-handling"></a>
### 12.2 Token Refresh Handling


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

No UI — background behavior. No screen needed.

---

<a id="12-3-order-status-push"></a>
### 12.3 Order Status Push


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

System push notification mockup. Banner top of phone: app icon Vendo, title "Order Shipped", body "Your order #ORD-0042 is on its way!", timestamp "now". iOS notification style on lock screen and banner.

---

<a id="12-4-foreground-notification"></a>
### 12.4 Foreground Notification


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

In-app notification banner top of screen below status bar. White card, app icon, "Order Confirmed" title, message truncated, swipe to dismiss. Slides down over content. Material 3 style snackbar variant.

---

<a id="12-5-tap-to-navigate"></a>
### 12.5 Tap to Navigate


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Transition: notification banner → order detail screen. Show order detail (8.2) as destination after tap. Optional highlight flash on status timeline.

---

<a id="12-6-permission-request"></a>
### 12.6 Permission Request


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

iOS system alert: "Vendo Would Like to Send You Notifications" with Don't Allow / Allow buttons. Preceded by in-app explainer sheet (12.1 onboarding card) explaining benefit before system prompt.

---

## 13. Offline Cart

<a id="13-1-firestore-offline-persistence"></a>
### 13.1 Firestore Offline Persistence


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

No dedicated screen — enables other offline UI states below.

---

<a id="13-2-offline-cart-read"></a>
### 13.2 Offline Cart Read


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Cart screen with offline banner (13.5). Cart items visible normally. Subtle gray badge on items "Cached" optional.

---

<a id="13-3-offline-cart-writes"></a>
### 13.3 Offline Cart Writes


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Cart with pending sync indicator. Small cloud-with-arrow icon next to subtotal "Will sync when online". Item changes appear immediately (optimistic).

---

<a id="13-4-optimistic-ui"></a>
### 13.4 Optimistic UI


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Cart quantity change with immediate price update. Brief shimmer on line item during sync. Error revert: qty snaps back + red toast "Couldn't update — try again".

---

<a id="13-5-offline-indicator"></a>
### 13.5 Offline Indicator


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Persistent slim banner below app bar. Orange/amber background #FFF3E0, wifi-off icon, text "You're offline". Full-width, 36px height. Appears across all main screens when offline.

---

<a id="13-6-sync-status-feedback"></a>
### 13.6 Sync Status Feedback


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Cart app bar subtitle small gray "Syncing..." with tiny spinner. Or dot indicator on cart tab badge. Brief, non-intrusive.

---

## 14. Product Reviews (Read-Only)

<a id="14-1-average-rating-on-detail"></a>
### 14.1 Average Rating on Detail


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product detail rating row. 5 gold stars (4.5 filled partial), "4.7" bold, "(128 reviews)" gray tappable. Below product name, above price.

---

<a id="14-2-rating-on-product-card"></a>
### 14.2 Rating on Product Card


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product card bottom: small 5-star row compact, "4.5" next to stars, 12px size. Fits below price without clutter.

---

<a id="14-3-review-count-label"></a>
### 14.3 Review Count Label


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Same as 14.1 — combined rating display. Tapping could show placeholder "Reviews coming soon" sheet (read-only scope, no review list in v1).

---

## 15. Settings

<a id="15-1-dark-light-theme"></a>
### 15.1 Dark / Light Theme


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Settings screen in dark mode variant. Section "Appearance". Options: Light, Dark, System Default — radio list. Show split preview: half screen light, half dark mockup optional. Dark mode: #121212 background, white text, cards #1E1E1E.

---

<a id="15-2-notification-toggle"></a>
### 15.2 Notification Toggle


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Settings list row: bell icon, "Push Notifications", switch right. Switch off gray, on brand color. Subtitle "Order updates and promotions" gray small.

---

<a id="15-3-sign-out-settings"></a>
### 15.3 Sign Out (Settings)


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Settings bottom section. Red "Sign Out" list tile centered or left-aligned. Separated by divider from other settings.

---

<a id="15-4-app-version-display"></a>
### 15.4 App Version Display


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Settings footer centered gray text "Vendo v1.0.0 (42)". Small 12px, bottom of screen below all groups.

---

<a id="15-5-account-info-read-only"></a>
### 15.5 Account Info (Read-Only)


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Settings top group. Row: person icon, "Account", email "user@email.com" subtitle, chevron → navigates to edit profile.

---

<a id="16-shared-ui-components"></a>
## 16. Shared UI Components

<a id="16-1-loading-skeleton"></a>
### 16.1 Loading Skeleton


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Product grid skeleton screen. Gray shimmer placeholders matching card layout — rectangle image, two text lines, price bar. Pulsing animation implied. No real content. Light gray #EEEEEE shapes on white.

---

<a id="16-2-error-view"></a>
### 16.2 Error View


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Full-screen error state. Red or orange warning triangle icon. "Something went wrong". "We couldn't load this page." Primary button "Try Again". Used across features on load failure.

---

<a id="16-3-snackbar-toast"></a>
### 16.3 SnackBar / Toast


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Floating bar, 16px margin (plus tab nav height when the shell nav is present), rounded 8px. Leading 24px icon. Title-case actions (`Undo`, `View Cart`). Three variants: success (brand indigo, check icon, 3s), undo (inverse gray, undo icon, 5s), error (error red, error icon, 4s). Light haptic on success only.

---

<a id="16-4-primary-secondary-buttons"></a>
### 16.4 Primary / Secondary Buttons


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Button sheet on white. Primary: filled brand indigo, white text, 48px, 12px radius.full-width example. Secondary: outlined same color border, transparent fill. Disabled: #BDBDBD gray. Text button: no border, brand color text only.

---

<a id="17-navigation-shell"></a>
## 17. Navigation Shell

<a id="17-1-bottom-navigation-shell"></a>
### 17.1 Bottom Navigation Shell


**Screen / component** *(see [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) for phase)*

Full mobile app frame with bottom nav. Five icons with labels: Home (house), Categories (grid), Cart (bag + badge), Orders (receipt), Profile (person). Active tab indigo, inactive #9E9E9E. Content area above shows home screen. iPhone 14 Pro frame optional. Safe area respected. Material 3 or Cupertino hybrid, modern e-commerce app.

---


## Screen & Route Index

| Screen | Route | Feature IDs | UI sections |
|---|---|---|---|
| Splash | `/` | 1.5 | [1.5](#15-session-management--auth-guard) |
| Login | `/login` | 1.2, 1.3 | [1.2](#12-emailpassword-sign-in) |
| Register | `/register` | 1.1 | [1.1](#11-emailpassword-sign-up) |
| Forgot Password | `/forgot-password` | 1.4 | [1.4](#14-password-reset) |
| Main Shell | shell | 17.1, 6.6 | [17.1](#171-bottom-navigation-shell) |
| Home | `/home` | 2.1–2.4, 12.1 | [2.x](#2-home) |
| Categories | `/categories` | 3.1 | [3.1](#31-category-list) |
| Product List | `/categories/:categoryId` | 3.2–3.6, 5.2–5.4, 11.x | [3.2](#32-product-grid-by-category) |
| Product Detail | `/products/:id` | 4.x, 10.x, 14.x | [4.1](#41-image-carousel) |
| Search | `/search` | 5.1, 5.5 | [5.1](#51-text-search) |
| Cart | `/cart` | 6.x, 13.x | [6.1](#61-view-cart-items) |
| Checkout | `/checkout` | 7.1–7.5, 7.8 | [7.1](#71-address-selection) |
| Address Form | `/checkout/address` · `/profile/addresses/...` | 7.2, 9.4 | [7.2](#72-add--edit-address) |
| Order Confirmation | `/checkout/success/:orderId` | 7.6 | [7.6](#76-order-confirmation) |
| Orders | `/orders` | 8.1, 8.5, 8.6 | [8.1](#81-order-history) |
| Order Detail | `/orders/:orderId` | 8.2–8.4 | [8.2](#82-order-detail) |
| Profile | `/profile` | 9.1, 9.5, 1.6 | [9.1](#91-view-profile) |
| Edit Profile | `/profile/edit` | 9.2, 9.3 | [9.2](#92-edit-profile) |
| Addresses | `/profile/addresses` | 9.4, 7.1 | [9.4](#94-manage-addresses) |
| Wishlist | `/wishlist` | 10.3, 10.6 | [10.3](#103-wishlist-screen) |
| Settings | `/settings` | 15.x | [15.1](#151-dark--light-theme) |

**Modals / overlays:** Sort sheet (3.6), Filter sheet (5.2–5.3, 11.x), Sign-out dialog (1.6), Checkout error (7.7), Offline banner (13.5), Notification permission (12.6), In-app notification (12.4).

**Shared components:** [16.1](#161-loading-skeleton) Loading skeleton · [16.2](#162-error-view) Error view · [16.3](#163-snackbar--toast) SnackBar · [16.4](#164-primary--secondary-buttons) Buttons

---

## Document Info

| Field | Value |
|---|---|
| Version | 1.1 |
| Last updated | 2026-07-02 |
| Total UI entries | 83 |
| Related | `FEATURE_BREAKDOWN.md`, `IMPLEMENTATION_ORDER.md`, `ARCHITECTURE.md` |
