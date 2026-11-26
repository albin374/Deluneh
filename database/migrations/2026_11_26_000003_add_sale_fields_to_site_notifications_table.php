<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('site_notifications', function (Blueprint $table) {
            $table->foreignId('category_id')->nullable()->after('text')->constrained('categories')->nullOnDelete();
            $table->unsignedTinyInteger('discount_percentage')->nullable()->after('category_id');
            $table->dateTime('starts_at')->nullable()->after('discount_percentage');
            $table->dateTime('ends_at')->nullable()->after('starts_at');
        });
    }

    public function down(): void
    {
        Schema::table('site_notifications', function (Blueprint $table) {
            $table->dropConstrainedForeignId('category_id');
            $table->dropColumn(['discount_percentage', 'starts_at', 'ends_at']);
        });
    }
};
