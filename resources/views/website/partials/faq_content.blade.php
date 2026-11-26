<style>
    .tss-faq-wrapper {
        max-width: 1120px;
        margin: 30px auto 60px;
        padding: 0 15px;
    }
    .profile-right-panel .tss-faq-wrapper {
        max-width: 100%;
        margin: 0;
        padding: 10px 0 30px;
    }
    .tss-faq-heading {
        font-size: 26px;
        font-weight: 700;
        color: #4a4a4a;
        text-align: center;
        margin-bottom: 35px;
    }
    .tss-faq-sidebar {
        list-style: none;
        padding: 0;
        margin: 0;
    }
    .tss-faq-cat-btn {
        display: flex;
        justify-content: space-between;
        align-items: center;
        width: 100%;
        background: transparent;
        border: none;
        padding: 12px 10px 12px 0;
        text-align: left;
        font-size: 13px;
        font-weight: 500;
        color: #4b5563;
        text-transform: uppercase;
        letter-spacing: 0.3px;
        cursor: pointer;
        transition: color 0.2s ease;
    }
    .tss-faq-cat-btn:hover {
        color: #0f7c6b;
    }
    .tss-faq-cat-btn.is-exclusive {
        color: #e02b2b;
    }
    .tss-faq-cat-btn.active {
        color: #0f7c6b;
        font-weight: 600;
    }
    .tss-faq-cat-btn .cat-arrow {
        display: none;
        font-size: 11px;
        color: #0f7c6b;
    }
    .tss-faq-cat-btn.active .cat-arrow {
        display: inline-block;
    }
    .tss-faq-pane {
        display: none;
    }
    .tss-faq-pane.active {
        display: block;
    }
    .tss-faq-item {
        border-bottom: 1px solid #ececec;
    }
    .tss-faq-question {
        width: 100%;
        background: transparent;
        border: none;
        padding: 18px 8px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        text-align: left;
        font-size: 14px;
        font-weight: 400;
        color: #4a4a4a;
        cursor: pointer;
        gap: 15px;
    }
    .tss-faq-question:hover {
        color: #111827;
    }
    .tss-faq-question .q-chevron {
        font-size: 12px;
        color: #6b7280;
        transition: transform 0.2s ease;
        flex-shrink: 0;
    }
    .tss-faq-item.open .tss-faq-question {
        font-weight: 600;
        color: #111827;
    }
    .tss-faq-item.open .tss-faq-question .q-chevron {
        transform: rotate(180deg);
    }
    .tss-faq-answer {
        display: none;
        padding: 0 8px 18px;
        font-size: 13.5px;
        line-height: 1.7;
        color: #555;
    }
    .tss-faq-item.open .tss-faq-answer {
        display: block;
    }
    .tss-faq-answer p {
        margin-bottom: 8px;
    }
    .tss-faq-answer p:last-child {
        margin-bottom: 0;
    }
    .tss-faq-answer ul, .tss-faq-answer ol {
        padding-left: 20px;
        margin-bottom: 8px;
    }
    .tss-faq-answer a {
        color: #0f7c6b;
        text-decoration: underline;
    }
</style>

@php
    $faqCategories = \App\Models\FaqCategory::with(['faqs' => function ($q) {
        $q->where('is_active', true)->orderBy('sort_order')->orderBy('id');
    }])
    ->where('is_active', true)
    ->orderBy('sort_order')
    ->orderBy('id')
    ->get();
@endphp

<div class="tss-faq-wrapper">
    <h2 class="tss-faq-heading">Frequently Asked Questions</h2>
    <div class="row g-4">
        <div class="col-md-4 col-lg-3">
            <ul class="tss-faq-sidebar">
                @foreach($faqCategories as $idx => $cat)
                <li>
                    <button type="button" class="tss-faq-cat-btn{{ $cat->is_highlighted ? ' is-exclusive' : '' }}{{ $idx === 0 ? ' active' : '' }}" onclick="switchTssFaqTab({{ $idx }}, this)">
                        <span>{{ $cat->name }}</span>
                        <i class="fa-solid fa-chevron-right cat-arrow"></i>
                    </button>
                </li>
                @endforeach
            </ul>
        </div>
        <div class="col-md-8 col-lg-9">
            @foreach($faqCategories as $idx => $cat)
            <div id="tss-faq-pane-{{ $idx }}" class="tss-faq-pane{{ $idx === 0 ? ' active' : '' }}">
                @foreach($cat->faqs as $faq)
                <div class="tss-faq-item">
                    <button type="button" class="tss-faq-question" onclick="toggleTssFaqItem(this)">
                        <span>{{ $faq->question }}</span>
                        <i class="fa-solid fa-chevron-down q-chevron"></i>
                    </button>
                    <div class="tss-faq-answer">
                        {!! $faq->answer !!}
                    </div>
                </div>
                @endforeach
            </div>
            @endforeach
        </div>
    </div>
</div>

<script>
    function switchTssFaqTab(tabIdx, btnEl) {
        document.querySelectorAll('.tss-faq-pane').forEach(p => p.classList.remove('active'));
        const target = document.getElementById('tss-faq-pane-' + tabIdx);
        if (target) target.classList.add('active');

        document.querySelectorAll('.tss-faq-cat-btn').forEach(b => b.classList.remove('active'));
        if (btnEl) btnEl.classList.add('active');
    }

    function toggleTssFaqItem(btnEl) {
        const item = btnEl.closest('.tss-faq-item');
        if (!item) return;
        const pane = item.closest('.tss-faq-pane');
        const wasOpen = item.classList.contains('open');
        if (pane) {
            pane.querySelectorAll('.tss-faq-item.open').forEach(openItem => openItem.classList.remove('open'));
        }
        if (!wasOpen) {
            item.classList.add('open');
        }
    }
</script>
