# Vendo — Feature Breakdown & User Stories

> **Scope:** MVP + Should-Have features only. Nice-to-have deferred to a later phase.  
> **Stack:** Flutter · Bloc · Kiwi · Dio · Firebase (Auth, Firestore, Storage, FCM)

**Related docs**
- **Architecture & code rules** → [ARCHITECTURE.md](./ARCHITECTURE.md)
- **UI layouts & AI prompts** → [UI_SPECS.md](./UI_SPECS.md)
- **Build phases & screens** → [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md)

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
16. [Shared UI Components](#16-shared-ui-components) → [UI_SPECS.md](./UI_SPECS.md#16-shared-ui-components)
17. [Navigation Shell](#17-navigation-shell) → [UI_SPECS.md](./UI_SPECS.md#17-navigation-shell)

---

## 1. Authentication

### 1.1 Email/Password Sign-Up

**User Story**  
As a new customer, I want to create an account with my email and password so that I can save my cart, place orders, and track deliveries.

**Acceptance Criteria**
- Email format and password strength validated before submit
- Firestore user document created on successful registration
- Error shown for duplicate email or weak password
- Navigate to home on success


**UI Spec** → [1.1 Email/Password Sign-Up](./UI_SPECS.md#1-1-email-password-sign-up)

---

### 1.2 Email/Password Sign-In

**User Story**  
As a returning customer, I want to sign in with my email and password so that I can access my account and continue shopping.

**Acceptance Criteria**
- Invalid credentials show clear error message
- Session persists after app restart
- Loading state on submit button


**UI Spec** → [1.2 Email/Password Sign-In](./UI_SPECS.md#1-2-email-password-sign-in)

---

### 1.3 Google Sign-In

**User Story**  
As a customer, I want to sign in with my Google account so that I can register or log in quickly without remembering another password.

**Acceptance Criteria**
- Google OAuth flow completes on iOS and Android
- New users get a Firestore user doc created automatically
- Existing users land on home


**UI Spec** → [1.3 Google Sign-In](./UI_SPECS.md#1-3-google-sign-in)

---

### 1.4 Password Reset

**User Story**  
As a customer who forgot my password, I want to receive a reset email so that I can regain access to my account.

**Acceptance Criteria**
- Email field validated before send
- Success message after email sent
- Link back to login screen


**UI Spec** → [1.4 Password Reset](./UI_SPECS.md#1-4-password-reset)

---

### 1.5 Session Management & Auth Guard

**User Story**  
As a customer, I want the app to remember that I'm logged in so that I don't have to sign in every time I open the app.

**Acceptance Criteria**
- Splash checks auth state on launch
- Unauthenticated users redirected to login for protected routes
- Deep links respect auth state


**UI Spec** → [1.5 Session Management & Auth Guard](./UI_SPECS.md#1-5-session-management-auth-guard)

---

### 1.6 Sign Out

**User Story**  
As a logged-in customer, I want to sign out of my account so that my data is protected on shared devices.

**Acceptance Criteria**
- Session cleared on sign out
- Redirect to login screen
- Cart badge resets for new session


**UI Spec** → [1.6 Sign Out](./UI_SPECS.md#1-6-sign-out)

---

## 2. Home

### 2.1 Featured Products

**User Story**  
As a shopper, I want to see featured products on the home screen so that I can discover popular or promoted items quickly.

**Acceptance Criteria**
- Horizontal scrollable list of featured products
- Each card shows image, name, price
- Tap opens product detail


**UI Spec** → [2.1 Featured Products](./UI_SPECS.md#2-1-featured-products)

---

### 2.2 Category Shortcuts

**User Story**  
As a shopper, I want to browse products by category so that I can find items relevant to what I'm looking for.

**Acceptance Criteria**
- Grid of categories with image and name
- Tap navigates to category product list


**UI Spec** → [2.2 Category Shortcuts](./UI_SPECS.md#2-2-category-shortcuts)

---

### 2.3 Promotional Banners

**User Story**  
As a shopper, I want to see current promotions on the home screen so that I don't miss sales or special offers.

**Acceptance Criteria**
- Auto-scrolling or swipeable banner carousel
- Optional tap navigates to category or product


**UI Spec** → [2.3 Promotional Banners](./UI_SPECS.md#2-3-promotional-banners)

---

### 2.4 Pull-to-Refresh

**User Story**  
As a shopper, I want to pull down to refresh the home screen so that I see the latest products and promotions.

**Acceptance Criteria**
- Pull gesture triggers content reload
- Loading indicator shown during refresh


**UI Spec** → [2.4 Pull-to-Refresh](./UI_SPECS.md#2-4-pull-to-refresh)

---

## 3. Product Browsing

### 3.1 Category List

**User Story**  
As a shopper, I want to view all product categories so that I can explore the full catalog.

**Acceptance Criteria**
- All active categories displayed
- Sorted consistently
- Each shows name and thumbnail


**UI Spec** → [3.1 Category List](./UI_SPECS.md#3-1-category-list)

---

### 3.2 Product Grid by Category

**User Story**  
As a shopper, I want to see all products in a category so that I can compare options before choosing one.

**Acceptance Criteria**
- 2-column product grid
- Paginated (20 per page)
- Shows thumbnail, name, price, rating


**UI Spec** → [3.2 Product Grid by Category](./UI_SPECS.md#3-2-product-grid-by-category)

---

### 3.3 Product Card (Reusable)

**User Story**  
As a shopper, I want consistent product cards across the app so that I can quickly scan product information.

**Acceptance Criteria**
- Same card component used on home, category, search
- Tap anywhere on card opens detail


**UI Spec** → [3.3 Product Card (Reusable)](./UI_SPECS.md#3-3-product-card-reusable)

---

### 3.4 Pagination / Infinite Scroll

**User Story**  
As a shopper browsing a large category, I want more products to load as I scroll so that I don't have to tap "load more" repeatedly.

**Acceptance Criteria**
- Next page loads near bottom of list
- No duplicate products
- Loading indicator at list bottom


**UI Spec** → [3.4 Pagination / Infinite Scroll](./UI_SPECS.md#3-4-pagination-infinite-scroll)

---

### 3.5 Empty State — No Products

**User Story**  
As a shopper, I want a helpful message when a category has no products so that I know to try another category.

**Acceptance Criteria**
- Illustration + message shown
- CTA to browse other categories or home


**UI Spec** → [3.5 Empty State — No Products](./UI_SPECS.md#3-5-empty-state-no-products)

---

### 3.6 Basic Sort

**User Story**  
As a shopper, I want to sort products by price or date so that I can find the cheapest or newest items first.

**Acceptance Criteria**
- Sort options: price low-high, price high-low, newest
- Sort persists during session on that screen


**UI Spec** → [3.6 Basic Sort](./UI_SPECS.md#3-6-basic-sort)

---

## 4. Product Detail

### 4.1 Image Carousel

**User Story**  
As a shopper, I want to swipe through product images so that I can inspect the item from multiple angles.

**Acceptance Criteria**
- Swipeable full-width images
- Dot or thumbnail indicators
- Images cached for performance


**UI Spec** → [4.1 Image Carousel](./UI_SPECS.md#4-1-image-carousel)

---

### 4.2 Product Info

**User Story**  
As a shopper, I want to read the product name, description, and price so that I can decide if it meets my needs.

**Acceptance Criteria**
- Name, description, price, compare-at price displayed
- Discount badge if compare-at price exists


**UI Spec** → [4.2 Product Info](./UI_SPECS.md#4-2-product-info)

---

### 4.3 Variant Selection

**User Story**  
As a shopper, I want to choose size and color so that I order the correct product variant.

**Acceptance Criteria**
- Variant chips for size and color
- Selected variant updates price and stock
- Out-of-stock variants disabled


**UI Spec** → [4.3 Variant Selection](./UI_SPECS.md#4-3-variant-selection)

---

### 4.4 Stock Indicator

**User Story**  
As a shopper, I want to know if a product is in stock so that I don't try to buy something unavailable.

**Acceptance Criteria**
- Shows In Stock, Low Stock (≤5), or Out of Stock
- Out of stock disables add-to-cart


**UI Spec** → [4.4 Stock Indicator](./UI_SPECS.md#4-4-stock-indicator)

---

### 4.5 Add to Cart

**User Story**  
As a shopper, I want to add a product to my cart so that I can purchase it later with other items.

**Acceptance Criteria**
- Adds selected variant and quantity
- SnackBar confirmation
- Cart badge updates


**UI Spec** → [4.5 Add to Cart](./UI_SPECS.md#4-5-add-to-cart)

---

### 4.6 Quantity Selector

**User Story**  
As a shopper, I want to choose how many units to buy so that I can order the right quantity.

**Acceptance Criteria**
- Min quantity 1, max = available stock
- +/- buttons with numeric display


**UI Spec** → [4.6 Quantity Selector](./UI_SPECS.md#4-6-quantity-selector)

---

## 5. Search & Basic Filters

### 5.1 Text Search

**User Story**  
As a shopper, I want to search for products by name so that I can find specific items quickly.

**Acceptance Criteria**
- Debounced search (300ms)
- Results shown in product grid
- Recent searches optional


**UI Spec** → [5.1 Text Search](./UI_SPECS.md#5-1-text-search)

---

### 5.2 Filter by Category

**User Story**  
As a shopper, I want to filter search results by category so that I narrow results to what I need.

**Acceptance Criteria**
- Category dropdown or chip filter
- Works on search and product list screens


**UI Spec** → [5.2 Filter by Category](./UI_SPECS.md#5-2-filter-by-category)

---

### 5.3 Filter by Price Range

**User Story**  
As a shopper, I want to filter by price range so that I only see products within my budget.

**Acceptance Criteria**
- Min/max price inputs or range slider
- Results update on apply


**UI Spec** → [5.3 Filter by Price Range](./UI_SPECS.md#5-3-filter-by-price-range)

---

### 5.4 Clear Filters

**User Story**  
As a shopper, I want to clear all filters with one action so that I can start a fresh search.

**Acceptance Criteria**
- "Clear all" resets category, price, tags
- Product list returns to unfiltered state


**UI Spec** → [5.4 Clear Filters](./UI_SPECS.md#5-4-clear-filters)

---

### 5.5 No Results State

**User Story**  
As a shopper, I want guidance when search returns nothing so that I can adjust my query.

**Acceptance Criteria**
- Message shown for zero results
- Suggestion to broaden search or clear filters


**UI Spec** → [5.5 No Results State](./UI_SPECS.md#5-5-no-results-state)

---

## 6. Cart

### 6.1 View Cart Items

**User Story**  
As a shopper, I want to see all items in my cart so that I can review before checkout.

**Acceptance Criteria**
- List shows image, name, variant, qty, line total
- Data synced from Firestore `carts/{uid}`


**UI Spec** → [6.1 View Cart Items](./UI_SPECS.md#6-1-view-cart-items)

---

### 6.2 Update Quantity

**User Story**  
As a shopper, I want to change item quantities in my cart so that I can adjust my order.

**Acceptance Criteria**
- +/- updates Firestore
- Stock re-validated on increase
- Line total and subtotal recalculate


**UI Spec** → [6.2 Update Quantity](./UI_SPECS.md#6-2-update-quantity)

---

### 6.3 Remove Item

**User Story**  
As a shopper, I want to remove items from my cart so that I don't purchase things I no longer want.

**Acceptance Criteria**
- Swipe-to-delete or trash icon removes item
- Firestore updated immediately


**UI Spec** → [6.3 Remove Item](./UI_SPECS.md#6-3-remove-item)

---

### 6.4 Cart Summary

**User Story**  
As a shopper, I want to see my cart subtotal so that I know how much I'm spending.

**Acceptance Criteria**
- Subtotal and item count shown
- Updates in real time on changes


**UI Spec** → [6.4 Cart Summary](./UI_SPECS.md#6-4-cart-summary)

---

### 6.5 Empty Cart State

**User Story**  
As a shopper with an empty cart, I want a prompt to start shopping so that I know what to do next.

**Acceptance Criteria**
- Illustration and message when cart is empty
- CTA navigates to home or categories


**UI Spec** → [6.5 Empty Cart State](./UI_SPECS.md#6-5-empty-cart-state)

---

### 6.6 Cart Badge

**User Story**  
As a shopper, I want to see how many items are in my cart so that I know at a glance without opening the cart.

**Acceptance Criteria**
- Badge on cart tab icon in bottom nav
- Updates when items added/removed


**UI Spec** → [6.6 Cart Badge](./UI_SPECS.md#6-6-cart-badge)

---

### 6.7 Proceed to Checkout

**User Story**  
As a shopper, I want to go to checkout from my cart so that I can complete my purchase.

**Acceptance Criteria**
- Button disabled when cart empty
- Navigates to checkout flow


**UI Spec** → [6.7 Proceed to Checkout](./UI_SPECS.md#6-7-proceed-to-checkout)

---

## 7. Checkout

### 7.1 Address Selection

**User Story**  
As a shopper, I want to choose a delivery address at checkout so that my order ships to the right place.

**Acceptance Criteria**
- List of saved addresses with radio selection
- Default address pre-selected
- Option to add new address


**UI Spec** → [7.1 Address Selection](./UI_SPECS.md#7-1-address-selection)

---

### 7.2 Add / Edit Address

**User Story**  
As a shopper, I want to save delivery addresses so that I don't re-enter them on every order.

**Acceptance Criteria**
- Form fields: label, line1, line2, city, state, postal, country
- Validation on required fields
- Saved to Firestore subcollection


**UI Spec** → [7.2 Add / Edit Address](./UI_SPECS.md#7-2-add-edit-address)

---

### 7.3 Order Review

**User Story**  
As a shopper, I want to review my order before paying so that I can confirm everything is correct.

**Acceptance Criteria**
- Line items, shipping address, cost breakdown shown
- Read-only summary before payment


**UI Spec** → [7.3 Order Review](./UI_SPECS.md#7-3-order-review)

---

### 7.4 Mock Payment

**User Story**  
As a shopper, I want to complete payment so that my order is confirmed. (Mock — no real gateway in v1.)

**Acceptance Criteria**
- Dio call to Cloud Function simulates payment
- Success/failure handled with user feedback
- No real card entry required


**UI Spec** → [7.4 Mock Payment](./UI_SPECS.md#7-4-mock-payment)

---

### 7.5 Create Order

**User Story**  
As a shopper, I want my order saved when I pay so that I have a record and the seller can fulfill it.

**Acceptance Criteria**
- Order doc written with snapshotted line items
- Cart cleared on success
- Unique order number generated


**UI Spec** → [7.5 Create Order](./UI_SPECS.md#7-5-create-order)

---

### 7.6 Order Confirmation

**User Story**  
As a shopper, I want a confirmation screen after purchase so that I know my order was placed successfully.

**Acceptance Criteria**
- Shows order number and summary
- CTAs: view order, continue shopping


**UI Spec** → [7.6 Order Confirmation](./UI_SPECS.md#7-6-order-confirmation)

---

### 7.7 Checkout Error Handling

**User Story**  
As a shopper, I want clear feedback if checkout fails so that I can retry without losing my cart.

**Acceptance Criteria**
- Payment or order write failure shows error
- Cart preserved on failure
- Retry available


**UI Spec** → [7.7 Checkout Error Handling](./UI_SPECS.md#7-7-checkout-error-handling)

---

### 7.8 Online-Only Guard

**User Story**  
As a shopper, I want to be told if I'm offline at checkout so that I don't think my order went through when it didn't.

**Acceptance Criteria**
- Pay button disabled when offline
- Connectivity message shown


**UI Spec** → [7.8 Online-Only Guard](./UI_SPECS.md#7-8-online-only-guard)

---

## 8. Orders

### 8.1 Order History

**User Story**  
As a customer, I want to see my past orders so that I can track purchases and re-order items.

**Acceptance Criteria**
- Paginated list sorted by date desc
- Shows order number, date, status, total


**UI Spec** → [8.1 Order History](./UI_SPECS.md#8-1-order-history)

---

### 8.2 Order Detail

**User Story**  
As a customer, I want to view full order details so that I know what I bought and where it's shipping.

**Acceptance Criteria**
- Items, address, payment summary, status shown
- Fetched by order ID


**UI Spec** → [8.2 Order Detail](./UI_SPECS.md#8-2-order-detail)

---

### 8.3 Real-Time Order Status

**User Story**  
As a customer, I want to see my order status update live so that I know when it ships without refreshing.

**Acceptance Criteria**
- Firestore stream on order doc
- UI updates when status changes
- Works on order detail screen


**UI Spec** → [8.3 Real-Time Order Status](./UI_SPECS.md#8-3-real-time-order-status)

---

### 8.4 Status Timeline UI

**User Story**  
As a customer, I want a visual timeline of my order progress so that I understand where my package is in the fulfillment process.

**Acceptance Criteria**
- Steps: Placed → Confirmed → Shipped → Delivered
- Completed steps checked, current step highlighted
- Future steps grayed


**UI Spec** → [8.4 Status Timeline UI](./UI_SPECS.md#8-4-status-timeline-ui)

---

### 8.5 Empty Orders State

**User Story**  
As a new customer, I want a helpful screen when I have no orders so that I know how to place my first one.

**Acceptance Criteria**
- Shown when order list is empty
- CTA to shop


**UI Spec** → [8.5 Empty Orders State](./UI_SPECS.md#8-5-empty-orders-state)

---

### 8.6 Pull-to-Refresh — Orders

**User Story**  
As a customer, I want to refresh my order list so that I see the latest status updates.

**Acceptance Criteria**
- Pull gesture reloads first page


**UI Spec** → [8.6 Pull-to-Refresh — Orders](./UI_SPECS.md#8-6-pull-to-refresh-orders)

---

## 9. Profile

### 9.1 View Profile

**User Story**  
As a customer, I want to see my profile information so that I can confirm my account details.

**Acceptance Criteria**
- Shows name, email, avatar from Firestore


**UI Spec** → [9.1 View Profile](./UI_SPECS.md#9-1-view-profile)

---

### 9.2 Edit Profile

**User Story**  
As a customer, I want to update my display name so that my account reflects my preferred name.

**Acceptance Criteria**
- Name field editable and saved to Firestore
- Success feedback on save


**UI Spec** → [9.2 Edit Profile](./UI_SPECS.md#9-2-edit-profile)

---

### 9.3 Avatar Upload

**User Story**  
As a customer, I want to set a profile photo so that my account feels personal.

**Acceptance Criteria**
- Image picker → Firebase Storage upload
- Progress indicator during upload
- Fallback to initials if no photo


**UI Spec** → [9.3 Avatar Upload](./UI_SPECS.md#9-3-avatar-upload)

---

### 9.4 Manage Addresses

**User Story**  
As a customer, I want to manage my saved addresses so that checkout is faster.

**Acceptance Criteria**
- List, add, edit, delete addresses
- Set one as default


**UI Spec** → [9.4 Manage Addresses](./UI_SPECS.md#9-4-manage-addresses)

---

### 9.5 Profile Navigation Hub

**User Story**  
As a customer, I want quick links from my profile to orders, wishlist, and settings so that I can navigate the app easily.

**Acceptance Criteria**
- List tiles navigate to respective screens


**UI Spec** → [9.5 Profile Navigation Hub](./UI_SPECS.md#9-5-profile-navigation-hub)

---

## 10. Wishlist

### 10.1 Add to Wishlist

**User Story**  
As a shopper, I want to save products to my wishlist so that I can buy them later.

**Acceptance Criteria**
- Heart icon on product detail toggles wishlist
- Writes to Firestore `users/{uid}/wishlist/{productId}`


**UI Spec** → [10.1 Add to Wishlist](./UI_SPECS.md#10-1-add-to-wishlist)

---

### 10.2 Remove from Wishlist

**User Story**  
As a shopper, I want to remove items from my wishlist so that it stays relevant.

**Acceptance Criteria**
- Toggle off or delete from wishlist screen
- Firestore doc removed


**UI Spec** → [10.2 Remove from Wishlist](./UI_SPECS.md#10-2-remove-from-wishlist)

---

### 10.3 Wishlist Screen

**User Story**  
As a shopper, I want to view all my saved products in one place so that I can decide what to buy.

**Acceptance Criteria**
- Grid of wishlisted products
- Product data hydrated by ID


**UI Spec** → [10.3 Wishlist Screen](./UI_SPECS.md#10-3-wishlist-screen)

---

### 10.4 Wishlist Indicator

**User Story**  
As a shopper, I want to see if a product is already in my wishlist so that I don't duplicate saves.

**Acceptance Criteria**
- Heart state reflects Firestore on product detail load


**UI Spec** → [10.4 Wishlist Indicator](./UI_SPECS.md#10-4-wishlist-indicator)

---

### 10.5 Move to Cart

**User Story**  
As a shopper, I want to add a wishlist item to my cart directly so that I can purchase it quickly.

**Acceptance Criteria**
- Button on wishlist item adds to cart
- Same validation as product detail (variant if needed)


**UI Spec** → [10.5 Move to Cart](./UI_SPECS.md#10-5-move-to-cart)

---

### 10.6 Empty Wishlist State

**User Story**  
As a shopper, I want guidance when my wishlist is empty so that I know how to save products.

**Acceptance Criteria**
- Message and CTA to browse


**UI Spec** → [10.6 Empty Wishlist State](./UI_SPECS.md#10-6-empty-wishlist-state)

---

## 11. Advanced Filters

### 11.1 Multi-Select Tags

**User Story**  
As a shopper, I want to filter by tags like "Sale" or "New" so that I find relevant promotions.

**Acceptance Criteria**
- Multiple tags selectable
- Results filtered accordingly


**UI Spec** → [11.1 Multi-Select Tags](./UI_SPECS.md#11-1-multi-select-tags)

---

### 11.2 In-Stock Only

**User Story**  
As a shopper, I want to hide out-of-stock products so that I only see items I can actually buy.

**Acceptance Criteria**
- Toggle filters out zero-stock products


**UI Spec** → [11.2 In-Stock Only](./UI_SPECS.md#11-2-in-stock-only)

---

### 11.3 Combined Filters

**User Story**  
As a shopper, I want to apply multiple filters at once so that I can narrow results precisely.

**Acceptance Criteria**
- Category + price + tags + stock work together
- Filters persist during session


**UI Spec** → [11.3 Combined Filters](./UI_SPECS.md#11-3-combined-filters)

---

### 11.4 Active Filter Chips

**User Story**  
As a shopper, I want to see which filters are active so that I can remove them individually.

**Acceptance Criteria**
- Chips shown above product grid
- Tap X removes single filter


**UI Spec** → [11.4 Active Filter Chips](./UI_SPECS.md#11-4-active-filter-chips)

---

## 12. Notifications (FCM)

### 12.1 FCM Token Registration

**User Story**  
As a customer, I want the app to register for notifications so that I receive order updates on my device.

**Acceptance Criteria**
- Token saved to Firestore on login
- Token associated with user ID


**UI Spec** → [12.1 FCM Token Registration](./UI_SPECS.md#12-1-fcm-token-registration)

---

### 12.2 Token Refresh Handling

**User Story**  
As a customer, I want notifications to keep working after app updates so that I don't miss order updates.

**Acceptance Criteria**
- Token refresh listener updates Firestore silently
- No user action required


**UI Spec** → [12.2 Token Refresh Handling](./UI_SPECS.md#12-2-token-refresh-handling)

---

### 12.3 Order Status Push

**User Story**  
As a customer, I want a push notification when my order ships so that I know it's on the way without opening the app.

**Acceptance Criteria**
- FCM sent on order status change
- Payload includes orderId for deep link


**UI Spec** → [12.3 Order Status Push](./UI_SPECS.md#12-3-order-status-push)

---

### 12.4 Foreground Notification

**User Story**  
As a customer using the app, I want to see order updates even when the app is open so that I'm informed in real time.

**Acceptance Criteria**
- In-app banner or local notification when foreground


**UI Spec** → [12.4 Foreground Notification](./UI_SPECS.md#12-4-foreground-notification)

---

### 12.5 Tap to Navigate

**User Story**  
As a customer, I want to tap a notification and land on my order so that I can see details immediately.

**Acceptance Criteria**
- Deep link opens `/orders/:id`


**UI Spec** → [12.5 Tap to Navigate](./UI_SPECS.md#12-5-tap-to-navigate)

---

### 12.6 Permission Request

**User Story**  
As a customer, I want to be asked for notification permission clearly so that I can choose whether to receive alerts.

**Acceptance Criteria**
- iOS/Android permission dialog triggered at appropriate time
- Graceful handling if denied


**UI Spec** → [12.6 Permission Request](./UI_SPECS.md#12-6-permission-request)

---

## 13. Offline Cart

### 13.1 Firestore Offline Persistence

**User Story**  
As a shopper, I want the app to work with cached data when offline so that I can still view my cart.

**Acceptance Criteria**
- Firestore persistence enabled
- Cart readable after prior online session


**UI Spec** → [13.1 Firestore Offline Persistence](./UI_SPECS.md#13-1-firestore-offline-persistence)

---

### 13.2 Offline Cart Read

**User Story**  
As a shopper without internet, I want to view my cart so that I can plan my purchase for when I'm back online.

**Acceptance Criteria**
- Cached cart data displayed
- Stale indicator optional


**UI Spec** → [13.2 Offline Cart Read](./UI_SPECS.md#13-2-offline-cart-read)

---

### 13.3 Offline Cart Writes

**User Story**  
As a shopper, I want to modify my cart while offline so that changes sync when I reconnect.

**Acceptance Criteria**
- Add/update/remove queued by Firestore SDK
- Syncs automatically on reconnect


**UI Spec** → [13.3 Offline Cart Writes](./UI_SPECS.md#13-3-offline-cart-writes)

---

### 13.4 Optimistic UI

**User Story**  
As a shopper, I want instant feedback when I change my cart so that the app feels responsive.

**Acceptance Criteria**
- UI updates before server confirmation
- Reverts on sync failure with error


**UI Spec** → [13.4 Optimistic UI](./UI_SPECS.md#13-4-optimistic-ui)

---

### 13.5 Offline Indicator

**User Story**  
As a user, I want to know when I'm offline so that I understand why some actions are unavailable.

**Acceptance Criteria**
- Banner shown when connectivity lost
- Dismisses when back online


**UI Spec** → [13.5 Offline Indicator](./UI_SPECS.md#13-5-offline-indicator)

---

### 13.6 Sync Status Feedback

**User Story**  
As a shopper, I want to know when my cart is syncing so that I trust my changes are saved.

**Acceptance Criteria**
- Subtle syncing state on CartBloc
- Clears on sync complete


**UI Spec** → [13.6 Sync Status Feedback](./UI_SPECS.md#13-6-sync-status-feedback)

---

## 14. Product Reviews (Read-Only)

### 14.1 Average Rating on Detail

**User Story**  
As a shopper, I want to see product ratings so that I can judge quality before buying.

**Acceptance Criteria**
- Stars + numeric average + count on detail
- Data from product doc (`ratingAvg`, `ratingCount`)


**UI Spec** → [14.1 Average Rating on Detail](./UI_SPECS.md#14-1-average-rating-on-detail)

---

### 14.2 Rating on Product Card

**User Story**  
As a shopper browsing lists, I want to see ratings on cards so that I can compare products quickly.

**Acceptance Criteria**
- Small star row on product cards in grid/list


**UI Spec** → [14.2 Rating on Product Card](./UI_SPECS.md#14-2-rating-on-product-card)

---

### 14.3 Review Count Label

**User Story**  
As a shopper, I want to know how many people reviewed a product so that I trust the rating.

**Acceptance Criteria**
- Formatted as "4.5 (120 reviews)" on detail


**UI Spec** → [14.3 Review Count Label](./UI_SPECS.md#14-3-review-count-label)

---

## 15. Settings

### 15.1 Dark / Light Theme

**User Story**  
As a user, I want to switch between light and dark mode so that the app is comfortable in different lighting.

**Acceptance Criteria**
- Toggle or system default option
- Preference persisted locally
- App-wide theme update


**UI Spec** → [15.1 Dark / Light Theme](./UI_SPECS.md#15-1-dark-light-theme)

---

### 15.2 Notification Toggle

**User Story**  
As a user, I want to enable or disable push notifications so that I control how the app contacts me.

**Acceptance Criteria**
- Toggle updates `users/{uid}.notificationsEnabled`
- Respects OS permission state


**UI Spec** → [15.2 Notification Toggle](./UI_SPECS.md#15-2-notification-toggle)

---

### 15.3 Sign Out (Settings)

**User Story**  
As a user, I want to sign out from settings so that I can secure my account.

**Acceptance Criteria**
- Same as 1.6, accessible from settings


**UI Spec** → [15.3 Sign Out (Settings)](./UI_SPECS.md#15-3-sign-out-settings)

---

### 15.4 App Version Display

**User Story**  
As a user, I want to see the app version so that I can report issues accurately.

**Acceptance Criteria**
- Version from package_info displayed read-only


**UI Spec** → [15.4 App Version Display](./UI_SPECS.md#15-4-app-version-display)

---

### 15.5 Account Info (Read-Only)

**User Story**  
As a user, I want to see my email in settings so that I know which account I'm logged into.

**Acceptance Criteria**
- Email displayed read-only
- Link to edit profile


**UI Spec** → [15.5 Account Info (Read-Only)](./UI_SPECS.md#15-5-account-info-read-only)

---

## 16. Shared UI Components

Reusable components used across multiple features. Full AI mockup prompts in [UI_SPECS.md §16](./UI_SPECS.md#16-shared-ui-components).

| ID | Component | Used by (examples) | UI Spec |
|---|---|---|---|
| 16.1 | Loading Skeleton | Product grid, orders list | [→](./UI_SPECS.md#16-1-loading-skeleton) |
| 16.2 | Error View | Any failed data load | [→](./UI_SPECS.md#16-2-error-view) |
| 16.3 | SnackBar / Toast | Add to cart, remove item, wishlist | [→](./UI_SPECS.md#16-3-snackbar-toast) |
| 16.4 | Primary / Secondary Buttons | All forms and CTAs | [→](./UI_SPECS.md#16-4-primary-secondary-buttons) |

---

## 17. Navigation Shell

### 17.1 Bottom Navigation Shell

**User Story**  
As a user, I want bottom navigation so that I can switch between main sections quickly.

**Acceptance Criteria**
- 5 tabs: Home, Categories, Cart, Orders, Profile
- Cart badge shows item count
- Active tab highlighted


**UI Spec** → [17.1 Bottom Navigation Shell](./UI_SPECS.md#17-1-bottom-navigation-shell)

---

## Out of Scope (Later Phase)

| Feature | Notes |
|---|---|
| Promo / discount codes | Deferred |
| Recently viewed products | Deferred |
| Order cancellation | Deferred |
| Write product reviews | Deferred |
| Share product / image zoom | Deferred |
| Firebase Analytics | Deferred |
| Admin product seed UI | Deferred |
| Real payment (Stripe) | Deferred |

---

## Document Info

| Field | Value |
|---|---|
| Version | 1.1 |
| Last updated | 2026-07-02 |
| Total feature items | 83 (numbered 1.1–17.1) |
| Modules | 17 (15 product + shared UI + navigation) |
| UI specs | [UI_SPECS.md](./UI_SPECS.md) |
| Architecture | [ARCHITECTURE.md](./ARCHITECTURE.md) |
| Implementation order | [IMPLEMENTATION_ORDER.md](./IMPLEMENTATION_ORDER.md) |
