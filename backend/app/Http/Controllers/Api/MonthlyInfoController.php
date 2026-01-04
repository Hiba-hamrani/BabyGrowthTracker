<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\MonthlyInfo;
use Illuminate\Http\Request;

class MonthlyInfoController extends Controller
{
    public function index()
    {
        return MonthlyInfo::orderBy('month_age')->get();
    }
}
