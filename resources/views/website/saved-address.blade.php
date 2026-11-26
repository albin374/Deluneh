@include('website.header')
@include('website.nav')

<style>
.navigation {
    display: none;
}
.highlated-sale.top-highlated.d-lg-block.d-none{
   display:none!important; 
}
</style>

<div class="container mt-5 mb-5 profile-content">
    <div class="row">
        <!-- Sidebar (User Info Only) -->
        <div class="col-md-4 col-lg-3">
            <div class="profile-user-info mb-4 p-4 bg-light rounded shadow-sm" style="background-color: #f6f6f6 !important;">
                @if(auth()->check())
                    <h5 class="mb-1" style="font-weight: 700; color: #1a2b49;">{{ auth()->user()->name }} <i class="fa-solid fa-chevron-right fs-6 ms-2 text-muted"></i></h5>
                    <p class="mb-3" style="font-size: 13px; color: #0077b6;">{{ auth()->user()->email }}</p>
                    <a href="#" class="text-danger mt-3 d-block" style="font-size: 11px; font-weight: 600; text-decoration: none;">Get Membership Now</a>
                @else
                    <h5 class="mb-1" style="font-weight: 700; color: #1a2b49;">Guest <i class="fa-solid fa-chevron-right fs-6 ms-2 text-muted"></i></h5>
                    <p class="mb-3" style="font-size: 13px; color: #0077b6;">guest@example.com</p>
                @endif
            </div>
        </div>
        
        <!-- Main Content -->
        <div class="col-md-8 col-lg-9">
            @include('website.partials.saved_address_content')
        </div>
    </div>
</div>

@include('website.footer')
