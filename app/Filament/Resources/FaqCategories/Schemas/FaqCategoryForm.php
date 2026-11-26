<?php

namespace App\Filament\Resources\FaqCategories\Schemas;

use Filament\Schemas\Schema;

class FaqCategoryForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                \Filament\Forms\Components\TextInput::make('name')
                    ->label('Main FAQ Title')
                    ->required()
                    ->maxLength(255),
                \Filament\Forms\Components\TextInput::make('sort_order')
                    ->numeric()
                    ->default(0),
                \Filament\Forms\Components\Toggle::make('is_highlighted')
                    ->label('Highlight in Red')
                    ->default(false),
                \Filament\Forms\Components\Toggle::make('is_active')
                    ->label('Active')
                    ->default(true),
                \Filament\Forms\Components\Repeater::make('faqs')
                    ->label('Sub FAQs & Answers')
                    ->relationship()
                    ->schema([
                        \Filament\Forms\Components\TextInput::make('question')
                            ->label('Sub FAQ Question')
                            ->required()
                            ->columnSpanFull(),
                        \Filament\Forms\Components\RichEditor::make('answer')
                            ->label('Answer')
                            ->required()
                            ->columnSpanFull(),
                        \Filament\Forms\Components\TextInput::make('sort_order')
                            ->numeric()
                            ->default(0),
                        \Filament\Forms\Components\Toggle::make('is_active')
                            ->label('Active')
                            ->default(true),
                    ])
                    ->orderColumn('sort_order')
                    ->defaultItems(1)
                    ->collapsible()
                    ->itemLabel(fn (array $state): ?string => $state['question'] ?? null)
                    ->columnSpanFull(),
            ]);
    }
}
