# Sample output (illustrative)

This is what a run on `sample-listing.md` should look like. Wording will vary by assistant. The structure and the "never guess" behaviour should not.

## Snapshot
Platform: Shopify | Product: Coffee mug | Score: 0/12 (2 unknown, 2 partial)
Band: start with 1, 7, 8, 9

## The 12 points
| # | Point | Result | Evidence |
|---|---|---|---|
| 1 | Title says what it is | ✗ | "Mug!! Best Gift Ever Cute Coffee Mug": hype words, no material, size or colour |
| 2 | Brand is the seller's brand | ✗ | Vendor "MugSupply Wholesale" looks like a supplier |
| 3 | Category attributes filled | ✗ | "Color = (empty), Material = (empty)" |
| 4 | Specs written as text | ✗ | "Size is in the picture" |
| 5 | Real variants | ✗ | "Pick blue or green in the order notes" |
| 6 | Real identifiers only | ~ | Barcode empty. Fine for a handmade item, but nothing says "handmade, no identifier" and brand is a supplier |
| 7 | No prices in text | ✗ | "Now only $19.99 (was $29.99). Limited stock" |
| 8 | Shipping facts stated | ? | Shipping text not pasted. Description only says "Fast shipping!" |
| 9 | Return policy stated | ~ | "Return within 30 days" vs refund page "14 days" (contradiction) |
| 10 | Contact page published | ? | Not pasted |
| 11 | Alt text on images | ✗ | Empty on all 3 images |
| 12 | FAQ answers real questions | ✗ | No FAQ visible |

Score counts ✓ only: here 0 ✓, 2 partial (~), 2 unknown (?), 8 fail (✗). Only 2 points are unknown, so the score is not provisional.

## Fix first (max 3)
1. Point 7: delete "$19.99 (was $29.99)" and "Limited stock" from the description. Prices go in the price and compare-at fields only.
2. Point 5: turn blue and green into two real variants with their own SKU, stock and image, in the product's Variants section.
3. Point 9: make the return window the same everywhere. The listing says 30 days and the refund policy page says 14. [CONFIRM: which number is correct]

## Needs your confirmation
- [CONFIRM: material of the mug, e.g. stoneware, porcelain]
- [CONFIRM: capacity in ml or oz]
- [CONFIRM: is the item really handmade by you, and who is the brand?]
- [CONFIRM: correct return window, 30 or 14 days]

## What to paste next
- Your shipping policy text and the Contact page link, to resolve points 8 and 10.
