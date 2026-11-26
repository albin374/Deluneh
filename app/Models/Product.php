<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Product extends Model
{
    use HasFactory;

    protected $fillable = ['name', 'slug', 'description', 'price', 'discount_price', 'category_id', 'is_active', 'images', 'sizes', 'material_care', 'country_of_origin', 'color'];

    protected $casts = [
        'images' => 'array',
        'sizes' => 'array',
    ];

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    /**
     * Resolve the best active category/storewide discount notification for this product.
     */
    public function getActiveSaleNotification(): ?SiteNotification
    {
        static $activeSales = null;
        static $parentMap = null;

        if ($activeSales === null) {
            $activeSales = SiteNotification::visibleNotifications()
                ->whereNotNull('discount_percentage')
                ->where('discount_percentage', '>', 0)
                ->orderByDesc('discount_percentage')
                ->orderByDesc('id')
                ->get();
        }

        if ($activeSales->isEmpty()) {
            return null;
        }

        if ($parentMap === null) {
            $parentMap = Category::pluck('parent_id', 'id')->all();
        }

        $ancestorIds = [];
        $currentId = $this->category_id ? (int) $this->category_id : null;
        while ($currentId && !in_array($currentId, $ancestorIds, true)) {
            $ancestorIds[] = $currentId;
            $parentId = $parentMap[$currentId] ?? null;
            $currentId = $parentId ? (int) $parentId : null;
        }

        foreach ($activeSales as $sale) {
            if ($sale->category_id === null || in_array((int) $sale->category_id, $ancestorIds, true)) {
                return $sale;
            }
        }

        return null;
    }

    /**
     * Compute display pricing including any active category/storewide sale discount.
     *
     * @return array{price: float|int, old_price: float|int|null, discount_pct: int|null, sale_notification: ?SiteNotification}
     */
    public function getSaleDisplayPricing(): array
    {
        $basePrice = $this->discount_price ?? $this->price;
        $oldPrice = $this->discount_price ? $this->price : ($this->old_price ?? null);
        $sale = $this->getActiveSaleNotification();

        if ($sale && (int) $sale->discount_percentage > 0) {
            $pct = (int) $sale->discount_percentage;
            $reducedPrice = round((float) $basePrice * (1 - ($pct / 100)), 2);

            return [
                'price' => $reducedPrice,
                'old_price' => $this->price,
                'discount_pct' => $pct,
                'sale_notification' => $sale,
            ];
        }

        $discountPct = null;
        if ($oldPrice && (float) $oldPrice > (float) $basePrice) {
            $discountPct = (int) round((((float) $oldPrice - (float) $basePrice) / (float) $oldPrice) * 100);
        }

        return [
            'price' => $basePrice,
            'old_price' => $oldPrice,
            'discount_pct' => $discountPct,
            'sale_notification' => null,
        ];
    }
}
