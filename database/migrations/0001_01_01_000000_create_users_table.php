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
        Schema::create('users', function (Blueprint $table) {
        $table->id();

        // Employee Basic Info
        $table->string('employee_name')->nullable();
        $table->unsignedBigInteger('positions_id')->nullable();
        $table->unsignedBigInteger('departments_id')->nullable();
        $table->date('join_date')->nullable();
        $table->date('date_of_birth')->nullable();

        // Email (Laravel default + employee email)
        $table->string('email')->unique();
        $table->timestamp('email_verified_at')->nullable();

        // Address + Contact
        $table->string('employee_address')->nullable();
        $table->string('employee_contact')->nullable();

        // Extra Info
        $table->string('blood_group')->nullable();
        $table->unsignedBigInteger('employee_status_id')->nullable();
        $table->decimal('current_salary', 10, 2)->nullable();
        $table->string('employee_gender')->nullable();
        $table->unsignedBigInteger('employee_role_id')->nullable();

        // Auth
        $table->string('password');
        $table->string('photo')->nullable();

        // Tokens
        $table->rememberToken();
        $table->timestamps();
    });


        Schema::create('password_reset_tokens', function (Blueprint $table) {
            $table->string('email')->primary();
            $table->string('token');
            $table->timestamp('created_at')->nullable();
        });

        Schema::create('sessions', function (Blueprint $table) {
            $table->string('id')->primary();
            $table->foreignId('user_id')->nullable()->index();
            $table->string('ip_address', 45)->nullable();
            $table->text('user_agent')->nullable();
            $table->longText('payload');
            $table->integer('last_activity')->index();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('users');
        Schema::dropIfExists('password_reset_tokens');
        Schema::dropIfExists('sessions');
    }
};
