<?php

namespace App\Filament\Resources\Faqs\Schemas;

use Filament\Schemas\Schema;

class FaqForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                \Filament\Forms\Components\Select::make('faq_category_id')
                    ->label('Main FAQ Category')
                    ->relationship('category', 'name')
                    ->searchable()
                    ->preload()
                    ->required(),
                \Filament\Forms\Components\TextInput::make('sort_order')
                    ->numeric()
                    ->default(0),
                \Filament\Forms\Components\TextInput::make('question')
                    ->label('Sub FAQ Question')
                    ->required()
                    ->columnSpanFull(),
                \Filament\Forms\Components\RichEditor::make('answer')
                    ->label('Answer')
                    ->required()
                    ->columnSpanFull(),
                \Filament\Forms\Components\Toggle::make('is_active')
                    ->label('Active')
                    ->default(true),
            ]);
    }
}
