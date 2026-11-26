@include('website.header')
@include('website.nav')

<style>
.navigation {
    display: none;
}
.highlated-sale.top-highlated.d-lg-block.d-none{
   display:none!important; 
}
.main--wrapper {
    margin-top: 120px !important;
}
#home-none {
    display: none !important;
}
</style>

<div class="whole_container container">
    @include('website.partials.orders_content')
</div>

@include('website.footer')
