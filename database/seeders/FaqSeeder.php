<?php

namespace Database\Seeders;

use App\Models\Faq;
use App\Models\FaqCategory;
use Illuminate\Database\Seeder;

class FaqSeeder extends Seeder
{
    public function run(): void
    {
        $path = database_path('seeders/faq_data.json');
        if (!file_exists($path)) {
            return;
        }

        $categories = json_decode(file_get_contents($path), true);
        if (!is_array($categories)) {
            return;
        }

        foreach ($categories as $catIndex => $catData) {
            $category = FaqCategory::firstOrCreate(
                ['name' => $catData['name']],
                [
                    'sort_order' => $catIndex + 1,
                    'is_highlighted' => (bool) ($catData['is_highlighted'] ?? false),
                    'is_active' => true,
                ]
            );

            if ($category->faqs()->count() === 0 && !empty($catData['items'])) {
                foreach ($catData['items'] as $itemIndex => $item) {
                    Faq::create([
                        'faq_category_id' => $category->id,
                        'question' => $item['question'],
                        'answer' => $item['answer'],
                        'sort_order' => $itemIndex + 1,
                        'is_active' => true,
                    ]);
                }
            }
        }
    }
}
