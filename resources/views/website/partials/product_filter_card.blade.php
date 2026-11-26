@php
    $salePricing = $product->getSaleDisplayPricing();
    $displayPrice = round($salePricing['price']);
    $displayOldPrice = $salePricing['old_price'] ? round($salePricing['old_price']) : null;
    $displayPct = $salePricing['discount_pct'];
    $saleNotif = $salePricing['sale_notification'];
@endphp
<div class="relative ">
    <a href="{{ route(\App\Constants\RouteNames::SINGLE_PRODUCT_INDEX, ['slug' => $product->slug]) }}">
        <div class="relative w-full overflow-hidden filter-container">
            <div class="h-full w-full relative">
                @if($saleNotif)
                    <span style="position: absolute; top: 8px; left: 8px; z-index: 5; background: #e02b2b; color: #fff; font-size: 10px; font-weight: 700; padding: 3px 8px; border-radius: 4px; letter-spacing: 0.4px; text-transform: uppercase; box-shadow: 0 2px 6px rgba(0,0,0,0.18);">
                        {{ $displayPct }}% OFF SALE
                    </span>
                @endif
                @if($product->images && count($product->images) > 0)
                    <img alt="{{ $product->name }}" class="filter-img w-full rounded-lg" loading="lazy" decoding="async" src="{{ asset('storage/' . $product->images[0]) }}" style="{{ $section->zoom_out_image ? 'object-fit: contain;' : 'aspect-ratio: 3/4; object-fit: cover;' }}">
                @else
                    <img alt="{{ $product->name }}" class="filter-img w-full rounded-lg" loading="lazy" decoding="async" src="/images/f3.webp" style="{{ $section->zoom_out_image ? 'object-fit: contain;' : 'aspect-ratio: 3/4; object-fit: cover;' }}">
                @endif
            </div>
        </div>
    </a>
    <div class="p-2">
        <div class="product-detail p-0">
            <div class="d-flex justify-content-between">
                <div style="max-width: 80%; overflow: hidden;">
                    <h5 class="text-left product-title" style="font-size: 14px; white-space: nowrap; text-overflow: ellipsis; overflow: hidden;">{{ $product->name }}</h5>
                    <span style="font-size: 11px;">{{ $product->category ? $product->category->name : 'Uncategorized' }}</span>
                </div>
                <div class="wishlist-icon" style="cursor: pointer;" data-product-id="{{ $product->id }}">
                    @php
                        $inWishlist = isset(session('wishlist')[$product->id]);
                    @endphp
                    <svg width="24" height="24" fill="{{ $inWishlist ? '#e02b2b' : 'none' }}">
                        <path stroke="{{ $inWishlist ? '#e02b2b' : '#000' }}" stroke-linecap="round" stroke-linejoin="round" d="M16.543 3.75c-3.043 0-4.543 3-4.543 3s-1.5-3-4.543-3C4.984 3.75 3.025 5.82 3 8.288c-.052 5.125 4.065 8.77 8.578 11.832a.75.75 0 0 0 .844 0c4.512-3.063 8.63-6.707 8.578-11.832-.025-2.469-1.984-4.538-4.457-4.538Z"></path>
                    </svg>
                </div>
            </div>
            <p class="item-price">
                <span class="offer_price_number">₹{{ $displayPrice }}</span>
                @if($displayOldPrice)
                    <span class="price_number">₹{{ $displayOldPrice }}</span>
                @endif
                @if($displayPct)
                    <span class="offer">{{ $displayPct }}% OFF</span>
                @endif
            </p>
        </div>
    </div>
</div>
