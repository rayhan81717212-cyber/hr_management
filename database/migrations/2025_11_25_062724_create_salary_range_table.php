<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('salary_range', function (Blueprint $table) {
            $table->id();
            $table->integer('department_id');
            $table->integer('position_id');
            $table->decimal('starting_salary', 10, 2);
            $table->decimal('ending_salary', 10, 2);
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('salary_range');
    }
};
