@include('website.header')
@include('website.nav')
<style>
body {
    overflow-x: hidden !important;
    background-color: #ffffff;
}
.navigation {
    display: none;
}
.highlated-sale.top-highlated.d-lg-block.d-none {
    display: none !important;
}
#home-none {
    display: none !important;
}
.main--wrapper {
    margin-top: 97px !important;
}
@media screen and (max-width: 992px) {
    .main--wrapper {
        margin-top: 49px !important;
    }
}
.profile-banner {
    width: 100%;
    max-height: 350px;
    overflow: hidden;
    position: relative;
}
.profile-banner img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}
.profile-dashboard-container {
    max-width: 1200px;
    margin: 35px auto 60px;
    padding: 0 15px;
    min-height: 60vh;
}
.profile-user-card {
    background: linear-gradient(125deg, #e0f2fe 0%, #ede9fe 48%, #f5d0fe 100%);
    padding: 20px 18px;
    border-radius: 3px;
    cursor: pointer;
    margin-bottom: 14px;
    transition: opacity 0.2s ease;
}
.profile-user-card:hover {
    opacity: 0.94;
}
.profile-user-card h5 {
    font-size: 15px;
    font-weight: 700;
    color: #1f2937;
    margin-bottom: 4px;
    display: flex;
    align-items: center;
    gap: 6px;
}
.profile-user-card .user-email {
    font-size: 12.5px;
    color: #374151;
    margin-bottom: 4px;
    word-break: break-all;
}
.profile-user-card .user-tier {
    font-size: 11.5px;
    color: #e11d48;
    font-weight: 500;
    margin: 0;
}
.profile-orders-box {
    border: 1px solid #e5e7eb;
    background: #fff;
    padding: 15px 18px;
    margin-bottom: 14px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    cursor: pointer;
    transition: background-color 0.2s ease, color 0.2s ease;
}
.profile-orders-box:hover,
.profile-orders-box.active {
    background-color: #fafafa;
}
.profile-orders-box .orders-label {
    font-size: 14px;
    font-weight: 500;
    color: #374151;
}
.profile-orders-box.active .orders-label {
    color: #0f7c6b;
    font-weight: 600;
}
.profile-orders-box .orders-sub {
    font-size: 12px;
    color: #9ca3af;
}
.profile-sidebar-menu {
    list-style: none;
    padding: 0;
    margin: 0 0 18px 0;
    border: 1px solid #e5e7eb;
    background: #fff;
}
.profile-sidebar-menu li {
    border-bottom: 1px solid #f0f0f0;
}
.profile-sidebar-menu li:last-child {
    border-bottom: none;
}
.profile-sidebar-menu li a {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 18px;
    font-size: 14px;
    font-weight: 500;
    color: #4b5563;
    text-decoration: none;
    cursor: pointer;
    transition: background-color 0.2s ease, color 0.2s ease;
}
.profile-sidebar-menu li a:hover {
    background-color: #fafafa;
    color: #111827;
}
.profile-sidebar-menu li a.active {
    color: #0f7c6b;
    font-weight: 600;
}
.profile-action-btn {
    display: block;
    width: 100%;
    padding: 11px 15px;
    background: #fff;
    border: 1px solid #e02b2b;
    color: #e02b2b;
    font-size: 12px;
    font-weight: 700;
    text-align: center;
    text-transform: uppercase;
    letter-spacing: 0.4px;
    border-radius: 3px;
    cursor: pointer;
    text-decoration: none;
    margin-bottom: 12px;
    transition: background-color 0.2s ease, color 0.2s ease;
}
.profile-action-btn:hover {
    background-color: #e02b2b;
    color: #fff;
}
.profile-right-panel {
    display: none;
}
.profile-right-panel.active {
    display: block;
}
.panel-box {
    border: 1px solid #e5e7eb;
    background: #fff;
    padding: 24px;
}
</style>

<!-- Profile Banner -->
<div class="profile-banner">
    <img src="{{ asset('images/bannerprofile.png') }}" alt="Profile Banner">
    @auth
    <div style="position: absolute; top: 75%; left: 50%; transform: translate(-50%, -50%); color: white; font-size: 32px; font-weight: bold; text-shadow: 2px 2px 4px rgba(0,0,0,0.5);">
        Hi, {{ auth()->user()->first_name ?? auth()->user()->name }}!
    </div>
    @endauth
</div>

<!-- Profile Two-Column Section -->
<div class="profile-dashboard-container">
    <div class="row g-4">
        <!-- Left Sidebar -->
        <div class="col-md-4 col-lg-3">
            <!-- Top User Card -->
            <div class="profile-user-card" data-panel="account" onclick="switchProfilePanel('account', this)">
                @if(auth()->check())
                    <h5>{{ auth()->user()->name }} <i class="fa-solid fa-chevron-right" style="font-size: 11px; color: #4b5563;"></i></h5>
                    <p class="user-email">{{ auth()->user()->email }}</p>
                    <p class="user-tier">(Member)</p>
                @else
                    <h5>Guest User <i class="fa-solid fa-chevron-right" style="font-size: 11px; color: #4b5563;"></i></h5>
                    <p class="user-email">Sign in to manage your account</p>
                    <p class="user-tier">(Guest)</p>
                @endif
            </div>

            <!-- Orders Box -->
            <div class="profile-orders-box" data-panel="orders" onclick="switchProfilePanel('orders', this)">
                <span class="orders-label">Orders</span>
                <span class="orders-sub">(Track your order here)</span>
            </div>

            <!-- Main Menu List -->
            <ul class="profile-sidebar-menu">
                <li>
                    <a href="javascript:void(0)" class="active" data-panel="saved-address" onclick="switchProfilePanel('saved-address', this)">
                        <span>Saved Address</span>
                    </a>
                </li>
                <li>
                    <a href="javascript:void(0)" data-panel="gift-vouchers" onclick="switchProfilePanel('gift-vouchers', this)">
                        <span>Gift Vouchers</span>
                    </a>
                </li>
                <li>
                    <a href="javascript:void(0)" data-panel="faqs" onclick="switchProfilePanel('faqs', this)">
                        <span>FAQs</span>
                    </a>
                </li>
                <li>
                    <a href="javascript:void(0)" data-panel="contact-us" onclick="switchProfilePanel('contact-us', this)">
                        <span>Contact Us</span>
                    </a>
                </li>
                <li>
                    <a href="javascript:void(0)" data-panel="about-us" onclick="switchProfilePanel('about-us', this)">
                        <span>About Us</span>
                    </a>
                </li>
            </ul>

            <!-- Action Buttons -->
            @auth
                <button type="button" class="profile-action-btn" onclick="if(confirm('Please contact support to permanently delete your account.')) { switchProfilePanel('contact-us', document.querySelector('[data-panel=contact-us]')); }">
                    DELETE MY ACCOUNT
                </button>
                <form action="{{ route('logout') }}" method="POST" class="m-0">
                    @csrf
                    <button type="submit" class="profile-action-btn">LOGOUT</button>
                </form>
            @else
                <a href="{{ route('login') }}" class="profile-action-btn">LOGIN</a>
            @endauth
        </div>

        <!-- Right Content Area (Exact Full Content from Respective Pages) -->
        <div class="col-md-8 col-lg-9">

            <!-- Saved Address Panel (Default Active) -->
            <div id="panel-saved-address" class="profile-right-panel active">
                @include('website.partials.saved_address_content')
            </div>

            <!-- Orders Panel -->
            <div id="panel-orders" class="profile-right-panel">
                @include('website.partials.orders_content')
            </div>

            <!-- Gift Vouchers Panel -->
            <div id="panel-gift-vouchers" class="profile-right-panel">
                @include('website.partials.gift_vouchers_content')
            </div>

            <!-- FAQs Panel -->
            <div id="panel-faqs" class="profile-right-panel">
                @include('website.partials.faq_content')
            </div>

            <!-- Contact Us Panel -->
            <div id="panel-contact-us" class="profile-right-panel">
                @include('website.partials.contact_content')
            </div>

            <!-- Account Info Panel -->
            <div id="panel-account" class="profile-right-panel">
                <div class="panel-box">
                    <h5 class="fw-bold mb-3" style="font-size: 18px;">My Profile</h5>
                    @auth
                        <div class="row g-3" style="font-size: 14px;">
                            <div class="col-sm-6">
                                <div class="text-muted" style="font-size: 12px;">Full Name</div>
                                <div class="fw-semibold">{{ auth()->user()->name }}</div>
                            </div>
                            <div class="col-sm-6">
                                <div class="text-muted" style="font-size: 12px;">Email Address</div>
                                <div class="fw-semibold">{{ auth()->user()->email }}</div>
                            </div>
                            <div class="col-sm-6">
                                <div class="text-muted" style="font-size: 12px;">Phone Number</div>
                                <div class="fw-semibold">{{ auth()->user()->phone_number ?? auth()->user()->address_mobile_number ?? 'Not added' }}</div>
                            </div>
                            <div class="col-sm-6">
                                <div class="text-muted" style="font-size: 12px;">Membership</div>
                                <div class="fw-semibold text-danger">Member</div>
                            </div>
                        </div>
                    @else
                        <p class="text-muted mb-3">You are currently browsing as a guest.</p>
                        <a href="{{ route('login') }}" class="btn text-white rounded-0 px-4 py-2 fw-bold" style="background-color: #e02b2b;">LOGIN</a>
                    @endauth
                </div>
            </div>

            <!-- About Us Panel -->
            <div id="panel-about-us" class="profile-right-panel">
                <div class="panel-box">
                    <h5 class="fw-bold mb-3" style="font-size: 18px;">About DeLuneh</h5>
                    <p class="text-muted mb-2" style="font-size: 14px;">
                        DeLuneh is a homegrown fashion and lifestyle brand bringing thoughtfully crafted apparel, footwear, and accessories designed for everyday comfort and bold self-expression.
                    </p>
                    <p class="text-muted mb-0" style="font-size: 14px;">
                        Need help with an order or product? Reach out anytime via the <strong>Contact Us</strong> tab on the left.
                    </p>
                </div>
            </div>

        </div>
    </div>
</div>

<script>
    function switchProfilePanel(panelId, triggerEl) {
        document.querySelectorAll('.profile-right-panel').forEach(panel => {
            panel.classList.remove('active');
        });
        const target = document.getElementById('panel-' + panelId);
        if (target) {
            target.classList.add('active');
        }

        document.querySelectorAll('.profile-orders-box, .profile-sidebar-menu li a, .profile-user-card').forEach(el => {
            el.classList.remove('active');
        });
        if (triggerEl) {
            triggerEl.classList.add('active');
        }
    }
</script>

@include('website.footer')
