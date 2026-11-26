<?php

namespace App\Filament\Resources\SiteNotifications\Schemas;

use Filament\Schemas\Schema;

class SiteNotificationForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                \Filament\Forms\Components\FileUpload::make('image')
                    ->image()
                    ->disk('public')
                    ->columnSpanFull(),
                \Filament\Forms\Components\Textarea::make('text')
                    ->label('Notification / Sale Description')
                    ->maxLength(65535)
                    ->columnSpanFull(),
                \Filament\Forms\Components\Select::make('category_id')
                    ->label('Category for Sale')
                    ->options(fn () => \App\Models\Category::getTreeOptions())
                    ->optionsLimit(500)
                    ->searchable()
                    ->preload()
                    ->nullable()
                    ->helperText('Select which category has this sale/discount (All, Men, Woman, Kids, Plus Size, Mobile Covers).'),
                \Filament\Forms\Components\TextInput::make('discount_percentage')
                    ->label('Discount Percentage (%)')
                    ->numeric()
                    ->minValue(0)
                    ->maxValue(100)
                    ->suffix('%')
                    ->datalist([5, 10, 15, 20, 25, 30, 40, 50, 60, 70, 75])
                    ->nullable()
                    ->helperText('Select a preset or type any discount percentage.'),
                \Filament\Forms\Components\DatePicker::make('starts_at')
                    ->label('Sale Start Date')
                    ->nullable(),
                \Filament\Forms\Components\DatePicker::make('ends_at')
                    ->label('Sale End Date')
                    ->nullable()
                    ->afterOrEqual('starts_at')
                    ->dehydrateStateUsing(fn ($state) => $state ? \Carbon\Carbon::parse($state)->endOfDay() : null),
                \Filament\Forms\Components\Toggle::make('is_active')
                    ->label('Active')
                    ->default(true)
                    ->required(),
            ]);
    }
}
