@include('website.header')
@include('website.nav')

<style>
    .notify-container {
        max-width: 1200px;
        margin: 0 auto 60px auto;
        padding: 20px 15px 0 15px !important;
        min-height: 70vh;
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
    }
    .notify-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 16px;
    }
    .notify-header h2 {
        font-weight: 800;
        color: #111827;
        margin-bottom: 4px;
        font-size: 28px;
        letter-spacing: -0.3px;
    }
    .notify-header p {
        color: #6b7280;
        margin: 0;
        font-size: 14.5px;
    }

    .notify-banner-card {
        position: relative;
        width: 100%;
        min-height: 420px;
        border-radius: 16px;
        overflow: hidden;
        margin-bottom: 24px;
        background: linear-gradient(135deg, #1f2937 0%, #991b1b 100%);
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.12);
        display: flex;
        align-items: flex-end;
    }
    .notify-banner-img {
        position: absolute;
        inset: 0;
        width: 100%;
        height: 100%;
        object-fit: cover;
        object-position: center;
        z-index: 1;
        transition: transform 0.45s ease;
    }
    .notify-banner-card:hover .notify-banner-img {
        transform: scale(1.03);
    }
    .notify-banner-overlay {
        position: absolute;
        inset: 0;
        background: linear-gradient(to top, rgba(0, 0, 0, 0.9) 0%, rgba(0, 0, 0, 0.48) 52%, rgba(0, 0, 0, 0.12) 100%);
        z-index: 2;
    }
    .notify-banner-content {
        position: relative;
        z-index: 3;
        width: 100%;
        padding: 30px 32px;
        color: #fff;
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        align-items: flex-end;
        gap: 20px;
    }
    .notify-badges-row {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 8px;
        margin-bottom: 12px;
    }
    .notify-badge {
        background: linear-gradient(135deg, #ef4444, #dc2626);
        color: #fff;
        font-size: 12px;
        padding: 5px 12px;
        border-radius: 999px;
        font-weight: 800;
        letter-spacing: 0.6px;
        text-transform: uppercase;
        box-shadow: 0 2px 8px rgba(220, 38, 38, 0.4);
    }
    .notify-badge-new {
        background: rgba(17, 24, 39, 0.85);
        border: 1px solid rgba(255, 255, 255, 0.3);
        box-shadow: none;
    }
    .notify-badge-cat {
        background-color: rgba(255, 255, 255, 0.95);
        color: #0f7c6b;
        text-decoration: none;
        font-size: 12px;
        padding: 5px 14px;
        border-radius: 999px;
        font-weight: 700;
        letter-spacing: 0.3px;
    }
    .notify-badge-cat:hover {
        background-color: #fff;
        color: #0b5e51;
    }
    .notify-title {
        font-weight: 800;
        font-size: 30px;
        color: #ffffff;
        margin-bottom: 8px;
        line-height: 1.2;
        text-transform: capitalize;
        letter-spacing: -0.3px;
        text-shadow: 0 2px 12px rgba(0, 0, 0, 0.5);
    }
    .notify-text {
        font-size: 14.5px;
        color: rgba(255, 255, 255, 0.9);
        margin: 0 0 12px 0;
        line-height: 1.5;
        max-width: 620px;
    }
    .notify-meta-row {
        display: flex;
        flex-wrap: wrap;
        align-items: center;
        gap: 14px;
        font-size: 12.5px;
        color: rgba(255, 255, 255, 0.82);
        font-weight: 500;
    }
    .notify-meta-pill {
        background: rgba(255, 255, 255, 0.12);
        backdrop-filter: blur(6px);
        padding: 4px 10px;
        border-radius: 6px;
        border: 1px solid rgba(255, 255, 255, 0.15);
    }
    .notify-right-actions {
        display: flex;
        flex-direction: column;
        align-items: flex-end;
        gap: 12px;
    }
    .notify-timer-box {
        background: rgba(15, 23, 42, 0.72);
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.22);
        border-radius: 12px;
        padding: 10px 14px;
        display: flex;
        align-items: center;
        gap: 12px;
    }
    .notify-timer-label {
        font-size: 11px;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.8px;
        color: #fca5a5;
        line-height: 1.2;
    }
    .notify-timer-digits {
        display: flex;
        align-items: center;
        gap: 6px;
    }
    .notify-timer-unit {
        background: rgba(255, 255, 255, 0.12);
        border-radius: 6px;
        padding: 5px 8px;
        min-width: 40px;
        text-align: center;
    }
    .notify-timer-unit .num {
        display: block;
        font-size: 16px;
        font-weight: 800;
        color: #fff;
        font-variant-numeric: tabular-nums;
        line-height: 1.1;
    }
    .notify-timer-unit .lbl {
        display: block;
        font-size: 9px;
        text-transform: uppercase;
        color: rgba(255, 255, 255, 0.7);
        letter-spacing: 0.4px;
        margin-top: 2px;
    }
    .notify-timer-sep {
        font-weight: 700;
        color: rgba(255, 255, 255, 0.55);
        font-size: 14px;
    }
    .notify-cta-btn {
        background-color: #ffffff;
        color: #111827;
        font-size: 13px;
        font-weight: 800;
        text-transform: uppercase;
        letter-spacing: 0.6px;
        padding: 11px 24px;
        border-radius: 8px;
        text-decoration: none;
        white-space: nowrap;
        box-shadow: 0 4px 14px rgba(0, 0, 0, 0.25);
        transition: background-color 0.2s ease, color 0.2s ease, transform 0.2s ease;
    }
    .notify-cta-btn:hover {
        background-color: #e02b2b;
        color: #ffffff;
        transform: translateY(-1px);
    }
    .empty-state {
        text-align: center;
        padding: 60px 0;
        color: #888;
        background: #f9f9f9;
        border-radius: 12px;
    }
    @media (max-width: 768px) {
        .notify-container {
            padding-top: 20px !important;
        }
        .notify-banner-card {
            min-height: 300px;
        }
        .notify-banner-content {
            padding: 20px;
        }
        .notify-title {
            font-size: 22px;
        }
        .notify-right-actions {
            align-items: flex-start;
            width: 100%;
        }
    }
</style>

<div class="notify-container">
    <div class="notify-header">
        <div>
            <h2>Notifications</h2>
            <p>Stay updated with the latest news, offers and updates.</p>
        </div>
    </div>

    @if(isset($notifications) && $notifications->count() > 0)
        @foreach($notifications as $index => $notification)
            @php
                $parts = explode("\n", $notification->text ?? '', 2);
                $title = trim($parts[0]);
                $subtext = isset($parts[1]) ? trim($parts[1]) : '';
                $isUnread = $index === 0;
                $targetUrl = $notification->category
                    ? route(\App\Constants\RouteNames::PRODUCT_INDEX, ['category' => $notification->category->slug])
                    : route(\App\Constants\RouteNames::PRODUCT_INDEX);
            @endphp

            <div class="notify-banner-card">
                @if($notification->image)
                    <img src="{{ asset('storage/' . $notification->image) }}" class="notify-banner-img" alt="{{ $title }}">
                @endif
                <div class="notify-banner-overlay"></div>

                <div class="notify-banner-content">
                    <div>
                        <div class="notify-badges-row">
                            @if($notification->discount_percentage)
                                <span class="notify-badge">{{ $notification->discount_percentage }}% OFF</span>
                            @endif
                            @if($isUnread)
                                <span class="notify-badge notify-badge-new">New</span>
                            @endif
                            @if($notification->category)
                                <a href="{{ $targetUrl }}" class="notify-badge-cat">
                                    {{ $notification->category->name }}
                                </a>
                            @endif
                        </div>

                        <div class="notify-title">{{ $title }}</div>
                        @if($subtext)
                            <p class="notify-text">{{ $subtext }}</p>
                        @endif

                        <div class="notify-meta-row">
                            @if($notification->starts_at || $notification->ends_at)
                                <span class="notify-meta-pill">
                                    <i class="fa-regular fa-calendar me-1"></i>
                                    @if($notification->starts_at && $notification->ends_at)
                                        {{ $notification->starts_at->format('M d, Y') }} – {{ $notification->ends_at->format('M d, Y') }}
                                    @elseif($notification->starts_at)
                                        Starts {{ $notification->starts_at->format('M d, Y') }}
                                    @elseif($notification->ends_at)
                                        Ends {{ $notification->ends_at->format('M d, Y') }}
                                    @endif
                                </span>
                            @endif
                            <span class="notify-meta-pill">
                                <i class="fa-regular fa-clock me-1"></i>
                                {{ $notification->created_at->format('M d, Y · h:i A') }}
                            </span>
                        </div>
                    </div>

                    <div class="notify-right-actions">
                        @if($notification->ends_at)
                            <div class="notify-timer-box" data-ends-at="{{ $notification->ends_at->toIso8601String() }}">
                                <div class="notify-timer-label">
                                    <i class="fa-solid fa-fire me-1"></i>Ends In
                                </div>
                                <div class="notify-timer-digits">
                                    <div class="notify-timer-unit"><span class="num t-days">00</span><span class="lbl">Days</span></div>
                                    <span class="notify-timer-sep">:</span>
                                    <div class="notify-timer-unit"><span class="num t-hours">00</span><span class="lbl">Hrs</span></div>
                                    <span class="notify-timer-sep">:</span>
                                    <div class="notify-timer-unit"><span class="num t-mins">00</span><span class="lbl">Mins</span></div>
                                    <span class="notify-timer-sep">:</span>
                                    <div class="notify-timer-unit"><span class="num t-secs">00</span><span class="lbl">Secs</span></div>
                                </div>
                            </div>
                        @endif

                        <a href="{{ $targetUrl }}" class="notify-cta-btn">
                            Shop Now <i class="fa-solid fa-arrow-right ms-1"></i>
                        </a>
                    </div>
                </div>
            </div>
        @endforeach
    @else
        <div class="empty-state">
            <h4>No new notifications at the moment! 📭</h4>
        </div>
    @endif
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const timers = document.querySelectorAll('.notify-timer-box[data-ends-at]');
    timers.forEach(function(box) {
        const endTime = new Date(box.getAttribute('data-ends-at')).getTime();
        const daysEl = box.querySelector('.t-days');
        const hoursEl = box.querySelector('.t-hours');
        const minsEl = box.querySelector('.t-mins');
        const secsEl = box.querySelector('.t-secs');

        function updateTimer() {
            const diff = endTime - Date.now();
            if (diff <= 0) {
                daysEl.textContent = '00';
                hoursEl.textContent = '00';
                minsEl.textContent = '00';
                secsEl.textContent = '00';
                return;
            }
            const d = Math.floor(diff / (1000 * 60 * 60 * 24));
            const h = Math.floor((diff % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
            const m = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
            const s = Math.floor((diff % (1000 * 60)) / 1000);

            daysEl.textContent = String(d).padStart(2, '0');
            hoursEl.textContent = String(h).padStart(2, '0');
            minsEl.textContent = String(m).padStart(2, '0');
            secsEl.textContent = String(s).padStart(2, '0');
        }

        updateTimer();
        setInterval(updateTimer, 1000);
    });
});
</script>

@include('website.footer')
