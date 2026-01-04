<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\MonthlyInfo;

class MonthlyInfoSeeder extends Seeder
{
    public function run(): void
    {
        $data = [
            [
                'month_age' => 1,
                'description' => "Le premier mois est marqué par l'adaptation à la vie extra-utérine. Votre bébé dort beaucoup (16 à 20h par jour).",
                'food_advice' => "Allaitement exclusif ou lait 1er âge (environ 6-7 biberons de 90-120ml).",
            ],
            [
                'month_age' => 2,
                'description' => "Bébé commence à sourire en réponse à vos sourires ! Il suit des yeux les objets en mouvement.",
                'food_advice' => "Toujours lait exclusif. Les quantités augmentent progressivement.",
            ],
            [
                'month_age' => 3,
                'description' => "Il tient mieux sa tête. Il commence à gazouiller et à jouer avec ses mains.",
                'food_advice' => "Lait exclusif (environ 5 biberons de 150ml).",
            ],
            [
                'month_age' => 4,
                'description' => "Début possible de la diversification sur avis médical. Il rit aux éclats !",
                'food_advice' => "Lait majoritaire. Possibilité d'introduire quelques cuillères de légumes lisses.",
            ],
            [
                'month_age' => 6,
                'description' => "Il tient assis avec soutien. Il attrape volontairement les objets.",
                'food_advice' => "Diversification alimentaire : légumes, fruits, début des protéines (10g/jour).",
            ],
            [
                'month_age' => 9,
                'description' => "Il s'assoit seul, commence à ramper ou faire du quatre pattes. Angoisse de la séparation possible.",
                'food_advice' => "Morceaux fondants, lait 2ème âge. 4 repas par jour.",
            ],
            [
                'month_age' => 12,
                'description' => "Premiers pas pour certains ! Il dit quelques mots (papa, maman).",
                'food_advice' => "Passage au lait de croissance. Il mange presque comme un grand (en petits morceaux).",
            ],
        ];

        foreach ($data as $item) {
            MonthlyInfo::create($item);
        }
    }
}
