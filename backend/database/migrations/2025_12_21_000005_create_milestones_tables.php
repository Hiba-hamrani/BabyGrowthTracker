<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('quarterly_infos', function (Blueprint $table) { // Changed to quarterly/monthly infos general name
            $table->id();
            $table->integer('month_age');
            $table->text('description')->nullable();
            $table->text('food_advice')->nullable();
            $table->timestamps();
        });

        Schema::create('milestones', function (Blueprint $table) {
            $table->id();
            $table->integer('month_age_expected');
            $table->string('title');
            $table->string('category')->nullable(); // Motor, Cognitive...
            $table->timestamps();
        });

        Schema::create('baby_milestones', function (Blueprint $table) {
            $table->id();
            $table->foreignId('baby_id')->constrained()->onDelete('cascade');
            $table->foreignId('milestone_id')->constrained()->onDelete('cascade');
            $table->date('date_achieved')->nullable();
            $table->boolean('is_achieved')->default(false);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('baby_milestones');
        Schema::dropIfExists('milestones');
        Schema::dropIfExists('quarterly_infos');
    }
};
