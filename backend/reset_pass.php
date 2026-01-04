<?php
require __DIR__ . '/vendor/autoload.php';
$app = require_once __DIR__ . '/bootstrap/app.php';
$kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
$kernel->bootstrap();

$user = \App\Models\User::where('email', 'maman123@gmail.com')->first();
if ($user) {
    $user->password = \Illuminate\Support\Facades\Hash::make('12345678');
    $user->save();
    echo "SUCCESS: Password for maman123@gmail.com reset to 12345678\n";
} else {
    echo "ERROR: User maman123@gmail.com not found\n";
}
